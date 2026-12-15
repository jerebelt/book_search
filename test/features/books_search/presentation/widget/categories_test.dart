import 'package:book_search/core/domain/entities/book.dart';
import 'package:book_search/features/books_search/presentation/widget/categories.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  testWidgets('selecting a category notifies the caller', (tester) async {
    CategoriesEnum? selectedCategory;

    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: CategoriesFilter<CategoriesEnum>(
            values: CategoriesEnum.values,
            labelBuilder: (category) => category.displayName,
            onValueChanged: (category) => selectedCategory = category,
          ),
        ),
      ),
    );

    await tester.tap(find.text('Ciencia Ficción'));
    await tester.pump();

    expect(selectedCategory, CategoriesEnum.scienceFiction);
    expect(
      tester.widget<FilterChip>(find.byType(FilterChip).at(2)).selected,
      isTrue,
    );
  });
}
