import 'package:equatable/equatable.dart';

enum CategoriesEnum {
  terror,
  romance,
  scifi,
  bio,
  fantasy,
  novels;

  String get displayName {
    switch (this) {
      case CategoriesEnum.terror:
        return 'Terror';
      case CategoriesEnum.romance:
        return 'Romance';
      case CategoriesEnum.scifi:
        return 'Sci-Fi';
      case CategoriesEnum.bio:
        return 'Biografía';
      case CategoriesEnum.fantasy:
        return 'Fantasía';
      case CategoriesEnum.novels:
        return 'Novelas';
    }
  }
}

class Book extends Equatable {
  final String id;
  final String title;
  final String? subtitle;
  final List<String> authors;
  final String? description;
  final int? publishYear;
  final int? pageCount;
  final String? coverUrl;
  final List<String> categories;
  final double rating;
  final int ratingsCount;

  const Book({
    required this.id,
    required this.title,
    this.subtitle,
    this.authors = const [],
    this.description,
    this.publishYear,
    this.pageCount,
    this.coverUrl,
    this.categories = const [],
    this.rating = 0.0,
    this.ratingsCount = 0,
  });

  // Helper limpio para la UI
  String get primaryAuthor =>
      authors.isNotEmpty ? authors.first : 'Autor desconocido';

  @override
  List<Object?> get props => [
    id,
    title,
    subtitle,
    authors,
    description,
    publishYear,
    pageCount,
    coverUrl,
    categories,
    rating,
    ratingsCount,
  ];
}
