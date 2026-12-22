import 'package:book_search/util/constants.dart';
import 'package:material_ui/material_ui.dart';

class ResponsiveBooksGrid<T> extends StatelessWidget {
  final List<T> items;
  final Widget Function(BuildContext context, T item, int index) itemBuilder;
  final ScrollController? controller;

  const ResponsiveBooksGrid({
    super.key,
    required this.items,
    required this.itemBuilder,
    this.controller,
  });

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        const maxExtent = 200.0;
        const crossAxisSpacing = 16.0;
        const horizontalPadding = kDefaultPadding * 2;

        final availableWidth = constraints.maxWidth - horizontalPadding;
        final crossAxisCount = (availableWidth / (maxExtent + crossAxisSpacing))
            .ceil()
            .clamp(2, 8);

        final totalSpacing = crossAxisSpacing * (crossAxisCount - 1);
        final itemWidth = (availableWidth - totalSpacing) / crossAxisCount;
        final itemHeight = (itemWidth * 1.5) + 58.0;

        return Padding(
          padding: const EdgeInsets.symmetric(horizontal: kDefaultPadding),
          child: GridView.builder(
            controller: controller,
            keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
            itemCount: items.length,
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: crossAxisCount,
              mainAxisSpacing: 16,
              crossAxisSpacing: crossAxisSpacing,
              mainAxisExtent: itemHeight,
            ),
            itemBuilder: (context, index) =>
                itemBuilder(context, items[index], index),
          ),
        );
      },
    );
  }
}
