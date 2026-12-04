import 'package:book_search/features/books_search/data/models/book_model.dart';
import 'package:book_search/features/books_search/domain/entities/book.dart';
import 'package:dio/dio.dart';

class OpenLibraryService {
  final dio = Dio();

  Future<List<Book>> fetchBooks({
    String? category = 'horror',
    int? page = 1,
  }) async {
    final response = await dio.get<Map<String, dynamic>>(
      'https://openlibrary.org/search.json?subject=$category&sort=editions&limit=20&page=$page&fields=key,title,author_name,cover_i,first_publish_year,ratings_average',
      options: Options(
        headers: {'User-Agent': 'BookSearch/1.0 (jerebelt@gmail.com)'},
      ),
    );

    final docs = response.data?['docs'] as List<dynamic>? ?? [];

    return docs
        .map((e) => BookModel.fromJson(e as Map<String, dynamic>).toEntity())
        .toList();
  }
}

// List<Book> mockBooks = [
//   Book(
//     // id: 1,
//     // image: 'assets/images/book_1.png',
//     title: 'Cien años de soledad',
//     key: '',
//     type: '',
//     // description: 'La historia de la familia Buendía a lo largo de siete generaciones en el pueblo ficticio de Macondo.',
//     // price: 25,
//   ),
//   Book(
//     // id: 2,
//     // image: 'assets/images/book_2.png',
//     title: '1984',
//     key: '',
//     type: '',
//     // description: 'Una novela distópica sobre un régimen totalitario que vigila y controla cada aspecto de la vida.',
//     // price: 18,
//   ),
// ];
