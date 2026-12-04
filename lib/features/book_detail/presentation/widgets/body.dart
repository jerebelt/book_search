import 'package:book_search/features/books_search/domain/entities/book.dart';
import 'package:book_search/core/util/constants.dart';
import 'package:book_search/features/book_detail/presentation/widgets/add_to_cart.dart';
import 'package:book_search/features/book_detail/presentation/widgets/book_title_with_image.dart';
import 'package:book_search/features/book_detail/presentation/widgets/color_and_size.dart';
import 'package:book_search/features/book_detail/presentation/widgets/counter_with_favourtie.dart';
import 'package:book_search/features/book_detail/presentation/widgets/description.dart';
import 'package:material_ui/material_ui.dart';

class Body extends StatelessWidget {
  final Book book;
  final Color color;
  const new({super.key, required this.color, required this.book});

  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;
    return CustomScrollView(
      physics: ScrollPhysics.bouncing(),
      slivers: [
        SliverFillRemaining(
          hasScrollBody: false,
          child: Stack(
            children: [
              Container(
                margin: EdgeInsets.only(top: size.height * 0.3),
                padding: EdgeInsets.only(
                  top: size.height * 0.12,
                  left: kDefaultPadding,
                  right: kDefaultPadding,
                ),
                // height: 500,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(24),
                    topRight: Radius.circular(24),
                  ),
                ),
                child: Column(
                  spacing: kDefaultPadding / 2,
                  children: [
                    ColorAndSize(),
                    Description(book: book),
                    CounterWithFavourite(),
                    Spacer(),
                    AddToCart(color: color),
                  ],
                ),
              ),
              BookTitleWithImage(book: book),
              Spacer(),
            ],
          ),
        ),
      ],
    );
  }
}
