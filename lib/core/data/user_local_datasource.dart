import 'dart:convert';

import 'package:book_search/core/domain/entities/book.dart';
import 'package:book_search/injection/injector.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

class UserLocalDataSource {
  static const _savedBooksKey = 'user_saved_books';
  // TODO inject this
  final FlutterSecureStorage storage = getIt.get<FlutterSecureStorage>();

  UserLocalDataSource();

  Future<List<Book>> getSavedBooks() async {
    final jsonString = await storage.read(key: _savedBooksKey);
    if (jsonString == null || jsonString.isEmpty) return [];

    final List<dynamic> decoded = jsonDecode(jsonString);
    return decoded
        .map((item) => _bookFromMap(item as Map<String, dynamic>))
        .toList();
  }

  Future<void> saveBooks(List<Book> books) async {
    final encoded = jsonEncode(books.map(_bookToMap).toList());
    await storage.write(key: _savedBooksKey, value: encoded);
  }

  Map<String, dynamic> _bookToMap(Book book) => {
    'id': book.id,
    'title': book.title,
    'subtitle': book.subtitle,
    'authors': book.authors,
    'description': book.description,
    'publishYear': book.publishYear,
    'pageCount': book.pageCount,
    'coverUrl': book.coverUrl,
    'categories': book.categories,
    'rating': book.rating,
    'ratingsCount': book.ratingsCount,
  };

  Book _bookFromMap(Map<String, dynamic> map) => Book(
    id: map['id'] as String,
    title: map['title'] as String,
    subtitle: map['subtitle'] as String?,
    authors: List<String>.from(map['authors'] ?? []),
    description: map['description'] as String?,
    publishYear: map['publishYear'] as int?,
    pageCount: map['pageCount'] as int?,
    coverUrl: map['coverUrl'] as String?,
    categories: List<String>.from(map['categories'] ?? []),
    rating: (map['rating'] as num?)?.toDouble() ?? 0.0,
    ratingsCount: map['ratingsCount'] as int? ?? 0,
  );
}
