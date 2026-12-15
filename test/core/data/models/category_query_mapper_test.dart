import 'package:book_search/core/data/models/category_query_mapper.dart';
import 'package:book_search/core/domain/entities/book.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('CategoryQueryMapper', () {
    test('maps categories with spaces and punctuation to Google subjects', () {
      expect(
        CategoriesEnum.scienceFiction.toGoogleBooksSubject,
        'science fiction',
      );
      expect(
        CategoriesEnum.biography.toGoogleBooksSubject,
        'biography & autobiography',
      );
      expect(CategoriesEnum.selfHelp.toGoogleBooksSubject, 'self-help');
    });
  });
}
