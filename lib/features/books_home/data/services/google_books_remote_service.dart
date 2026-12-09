import 'package:book_search/core/injection/injector.dart';
import 'package:book_search/core/network/dio_client.dart';
import 'package:book_search/features/books_home/data/models/book_model.dart';

class GoogleBooksRemoteService {
  final _dioClient = getIt<DioClient>();

  Future<List<BookModel>> fetchBooks({
    required String query,
    required List<String> categories,
    required int page,
    int limit = 20,
  }) async {
    final cleanQuery = query.trim();
    final queryParts = <String>[];

    // 1. Texto libre de la barra de búsqueda
    if (cleanQuery.isNotEmpty) {
      queryParts.add(cleanQuery);
    }

    // 2. Múltiples categorías combinadas con OR
    if (categories.isNotEmpty) {
      final formattedSubjects = categories
          .map((c) => c.contains(' ') ? 'subject:"$c"' : 'subject:$c')
          .join(' OR ');

      queryParts.add(
        categories.length > 1 ? '($formattedSubjects)' : formattedSubjects,
      );
    }

    // 3. Fallback si no hay ni texto ni categorías seleccionadas
    if (queryParts.isEmpty) {
      queryParts.add('subject:fiction');
    }

    // Google Books pagina por índice (0, 20, 40...), no por página (1, 2, 3...)
    final startIndex = (page - 1) * limit;

    final response = await _dioClient.get<Map<String, dynamic>>(
      '/books/v1/volumes',
      queryParameters: {
        'q': queryParts.join(' '),
        'langRestrict': 'es',
        'printType': 'books',
        'startIndex': startIndex,
        'maxResults': limit,
        if (cleanQuery.isEmpty) 'orderBy': 'relevance',
      },
    );

    final items = response['items'] as List<dynamic>? ?? [];

    return items
        .map((e) => BookModel.fromJson(e as Map<String, dynamic>))
        .toList();
  }
}
