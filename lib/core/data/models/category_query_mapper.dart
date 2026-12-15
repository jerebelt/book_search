import 'package:book_search/core/domain/entities/book.dart';

extension CategoryQueryMapper on CategoriesEnum {
  String get toGoogleBooksSubject {
    switch (this) {
      case CategoriesEnum.fiction:
        return 'fiction';
      case CategoriesEnum.fantasy:
        return 'fantasy';
      case CategoriesEnum.scienceFiction:
        return 'science fiction';
      case CategoriesEnum.mystery:
        return 'mystery';
      case CategoriesEnum.thriller:
        return 'thrillers';
      case CategoriesEnum.romance:
        return 'romance';
      case CategoriesEnum.horror:
        return 'horror';
      case CategoriesEnum.biography:
        return 'biography & autobiography';
      case CategoriesEnum.history:
        return 'history';
      case CategoriesEnum.philosophy:
        return 'philosophy';
      case CategoriesEnum.psychology:
        return 'psychology';
      case CategoriesEnum.selfHelp:
        return 'self-help';
      case CategoriesEnum.business:
        return 'business & economics';
      case CategoriesEnum.art:
        return 'art';
      case CategoriesEnum.poetry:
        return 'poetry';
    }
  }
}
