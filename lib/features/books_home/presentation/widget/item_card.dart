import 'package:book_search/features/books_home/domain/entities/book.dart';
import 'package:book_search/core/util/constants.dart';
import 'package:material_ui/material_ui.dart';

class ItemCard extends StatelessWidget {
  final Book book;
  final Function() press;
  final Color color;

  const ItemCard({
    super.key,
    required this.book,
    required this.press,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: press,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: Container(
              padding: EdgeInsets.all(kDefaultPadding),
              decoration: BoxDecoration(
                color: Colors.redAccent,
                borderRadius: BorderRadius.circular(16),
              ),
              child: Hero(
                tag: "",
                child: Image(image: AssetImage('assets/images/book-image.png')),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(vertical: kDefaultPadding / 4),
            child: Text(book.title, style: TextStyle(color: Colors.black)),
          ),
          Text("", style: TextStyle(fontWeight: FontWeight.bold)),
        ],
      ),
    );
  }
}
