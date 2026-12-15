import 'package:book_search/core/data/failures/data_failure.dart';
import 'package:book_search/core/data/models/category_query_mapper.dart';
import 'package:book_search/core/domain/entities/book.dart';
import 'package:book_search/network/dio_client.dart';
import 'package:book_search/network/network_exceptions.dart';
import 'package:book_search/features/books_search/data/models/book_model.dart';
import 'package:dartz/dartz.dart';

class GoogleBooksRemoteService {
  const GoogleBooksRemoteService(this._dioClient);

  final DioClient _dioClient;

  Future<Either<DataFailure, List<BookModel>>> fetchBooks({
    String query = '',
    List<CategoriesEnum> categories = const [],
    int page = 1,
    int limit = 20,
  }) async {
    try {
      final cleanQuery = query.trim();
      final cleanCategories = categories
          .map((category) => category.toGoogleBooksSubject)
          .where((category) => category.trim().isNotEmpty)
          .toList();
      final queryParts = <String>[];

      if (cleanQuery.isNotEmpty) {
        queryParts.add(cleanQuery);
      }

      if (cleanCategories.isNotEmpty) {
        final formattedSubjects = cleanCategories
            .map((c) => c.contains(' ') ? 'subject:"$c"' : 'subject:$c')
            .join(' OR ');

        queryParts.add(
          cleanCategories.length > 1
              ? '($formattedSubjects)'
              : formattedSubjects,
        );
      }

      if (queryParts.isEmpty) {
        queryParts.add("subject:fiction");
      }

      final startIndex = (page - 1) * limit;

      final response = await _dioClient.get<Map<String, dynamic>>(
        '/books/v1/volumes',
        queryParameters: {
          'q': queryParts.join(' '),
          'printType': 'books',
          'startIndex': startIndex,
          'maxResults': limit,
          'orderBy': 'relevance',
        },
      );

      final items = response['items'] as List<dynamic>? ?? [];
      final models = <BookModel>[];

      for (final item in items) {
        try {
          models.add(BookModel.fromJson(item as Map<String, dynamic>));
        } on Exception {
          // Ignore malformed individual items while preserving valid results.
        } on TypeError {
          // Ignore malformed individual items while preserving valid results.
        }
      }

      return Right(models);
    } on NetworkException catch (exception) {
      return Left(RemoteDataFailure(exception.message));
    } on Exception {
      return const Left(
        UnexpectedDataFailure('No se pudieron procesar los libros recibidos.'),
      );
    } on TypeError {
      return const Left(
        UnexpectedDataFailure('La respuesta de libros tiene un formato inválido.'),
      );
    }
  }
}
