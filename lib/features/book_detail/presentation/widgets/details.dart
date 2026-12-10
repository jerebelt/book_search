import 'package:book_search/core/util/constants.dart';
import 'package:book_search/features/book_detail/presentation/widgets/book_title_with_image.dart';
import 'package:book_search/features/book_detail/presentation/widgets/description.dart';
import 'package:book_search/features/book_detail/presentation/widgets/header.dart';
import 'package:book_search/features/books_home/domain/entities/book.dart';
import 'package:material_ui/material_ui.dart';

class Details extends StatelessWidget {
  final Book book;
  final Color color;
  const Details({super.key, required this.color, required this.book});

  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;
    final theme = Theme.of(context);

    return CustomScrollView(
      physics: ScrollPhysics.bouncing(),
      slivers: [
        SliverFillRemaining(
          hasScrollBody: false,
          child: Stack(
            children: [
              Container(
                margin: EdgeInsets.only(top: size.height * 0.20),
                padding: EdgeInsets.only(
                  left: kDefaultPadding,
                  right: kDefaultPadding,
                ),
                decoration: BoxDecoration(
                  color: theme.colorScheme.surface,
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(24),
                    topRight: Radius.circular(24),
                  ),
                ),
                child: Column(
                  children: [
                    Header(book: book),
                    Description(book: book),
                    Spacer(),
                  ],
                ),
              ),
              BookTitleWithImage(book: book),
            ],
          ),
        ),
      ],
    );
  }
}
