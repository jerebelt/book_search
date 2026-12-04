import 'package:book_search/features/books_search/domain/entities/book.dart';
import 'package:book_search/core/util/constants.dart';
import 'package:material_ui/material_ui.dart';

class Description extends StatelessWidget {
  const new({super.key, required this.book});

  final Book book;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: kDefaultPadding),
      child: Text('', style: TextStyle(height: 1.5)),
    );
  }
}
