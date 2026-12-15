import 'package:equatable/equatable.dart';

enum CategoriesEnum {
  fiction,
  fantasy,
  scienceFiction,
  mystery,
  thriller,
  romance,
  horror,
  biography,
  history,
  philosophy,
  psychology,
  selfHelp,
  business,
  art,
  poetry;

  String get displayName {
    switch (this) {
      case CategoriesEnum.fiction:
        return 'Ficción';
      case CategoriesEnum.fantasy:
        return 'Fantasía';
      case CategoriesEnum.scienceFiction:
        return 'Ciencia Ficción';
      case CategoriesEnum.mystery:
        return 'Misterio';
      case CategoriesEnum.thriller:
        return 'Suspenso';
      case CategoriesEnum.romance:
        return 'Romance';
      case CategoriesEnum.horror:
        return 'Terror';
      case CategoriesEnum.biography:
        return 'Biografía';
      case CategoriesEnum.history:
        return 'Historia';
      case CategoriesEnum.philosophy:
        return 'Filosofía';
      case CategoriesEnum.psychology:
        return 'Psicología';
      case CategoriesEnum.selfHelp:
        return 'Desarrollo Personal';
      case CategoriesEnum.business:
        return 'Negocios';
      case CategoriesEnum.art:
        return 'Arte';
      case CategoriesEnum.poetry:
        return 'Poesía';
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
