import 'package:equatable/equatable.dart';

enum CategoriesEnum {
  fiction,
  fantasy,
  scifi,
  horror,
  thriller,
  romance,
  biography,
  history;

  String get displayName {
    switch (this) {
      case CategoriesEnum.fiction:
        return 'Ficción';
      case CategoriesEnum.fantasy:
        return 'Fantasía';
      case CategoriesEnum.scifi:
        return 'Ciencia Ficción';
      case CategoriesEnum.horror:
        return 'Terror';
      case CategoriesEnum.thriller:
        return 'Suspenso';
      case CategoriesEnum.romance:
        return 'Romance';
      case CategoriesEnum.biography:
        return 'Biografías';
      case CategoriesEnum.history:
        return 'Historia';
    }
  }

  String get apiSubject {
    switch (this) {
      case CategoriesEnum.fiction:
        return 'fiction';
      case CategoriesEnum.fantasy:
        return 'fantasy';
      case CategoriesEnum.scifi:
        return '"science fiction"';
      case CategoriesEnum.horror:
        return 'horror';
      case CategoriesEnum.thriller:
        return 'thrillers';
      case CategoriesEnum.romance:
        return 'romance';
      case CategoriesEnum.biography:
        return '"biography & autobiography"';
      case CategoriesEnum.history:
        return 'history';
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

  String get primaryAuthor =>
      authors.isNotEmpty ? authors.first : 'Autor desconocido';

  String? get highResCoverUrl {
    if (coverUrl == null) return null;
    return coverUrl!
        .replaceAll('zoom=1', 'zoom=2')
        .replaceAll('&edge=curl', '');
  }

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
