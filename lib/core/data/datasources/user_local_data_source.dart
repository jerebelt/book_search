import 'dart:convert';

import 'package:book_search/core/data/failures/data_failure.dart';
import 'package:book_search/core/domain/entities/book.dart';
import 'package:dartz/dartz.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

class UserLocalDataSource {
  UserLocalDataSource(this._storage);

  static const _savedBooksKey = 'user_saved_books';

  final FlutterSecureStorage _storage;

  Future<Either<DataFailure, List<Book>>> getSavedBooks() async {
    try {
      final jsonString = await _storage.read(key: _savedBooksKey);
      if (jsonString == null || jsonString.isEmpty) {
        return const Right([]);
      }

      final decoded = jsonDecode(jsonString) as List<dynamic>;
      final books = decoded
          .map((item) => _bookFromJson(Map<String, dynamic>.from(item as Map)))
          .toList();
      return Right(books);
    } on Exception {
      return const Left(
        LocalDataFailure('No se pudieron leer los favoritos almacenados.'),
      );
    } on TypeError {
      return const Left(
        LocalDataFailure('Los favoritos almacenados tienen un formato inválido.'),
      );
    }
  }

  Future<Either<DataFailure, Unit>> saveBooks(List<Book> books) async {
    try {
      final encoded = jsonEncode(books.map(_bookToJson).toList());
      await _storage.write(key: _savedBooksKey, value: encoded);
      return const Right(unit);
    } on Exception {
      return const Left(
        LocalDataFailure('No se pudieron guardar los favoritos.'),
      );
    } on TypeError {
      return const Left(
        LocalDataFailure('No se pudieron serializar los favoritos.'),
      );
    }
  }

  Map<String, dynamic> _bookToJson(Book book) => {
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

  Book _bookFromJson(Map<String, dynamic> json) => Book(
    id: json['id'] as String,
    title: json['title'] as String,
    subtitle: json['subtitle'] as String?,
    authors: List<String>.from(json['authors'] as List? ?? const []),
    description: json['description'] as String?,
    publishYear: json['publishYear'] as int?,
    pageCount: json['pageCount'] as int?,
    coverUrl: json['coverUrl'] as String?,
    categories: List<String>.from(json['categories'] as List? ?? const []),
    rating: (json['rating'] as num?)?.toDouble() ?? 0,
    ratingsCount: json['ratingsCount'] as int? ?? 0,
  );
}
