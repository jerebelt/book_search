import 'package:book_search/core/presentation/cubit/user_cubit.dart';
import 'package:book_search/core/presentation/cubit/user_state.dart';
import 'package:book_search/util/constants.dart';
import 'package:book_search/core/domain/entities/book.dart';
import 'package:book_search/features/books_search/presentation/widget/detail_title_with_image.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

class BookSliverHeader extends StatelessWidget {
  final Book book;

  const BookSliverHeader({super.key, required this.book});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.sizeOf(context);
    final theme = Theme.of(context);
    final expandedHeight = (size.height * 0.30).clamp(240.0, 310.0);

    return SliverAppBar(
      expandedHeight: expandedHeight,
      pinned: true,
      floating: false,
      snap: false,
      backgroundColor: theme.colorScheme.primary,
      foregroundColor: theme.colorScheme.onPrimary,
      elevation: 0,
      scrolledUnderElevation: 0,
      flexibleSpace: LayoutBuilder(
        builder: (context, constraints) {
          final top = constraints.biggest.height;
          final collapsedHeight =
              MediaQuery.paddingOf(context).top +
              kToolbarHeight +
              kDefaultPadding;
          final isCollapsed = top <= collapsedHeight + kDefaultPadding;

          return FlexibleSpaceBar(
            centerTitle: false,
            titlePadding: const EdgeInsetsDirectional.only(
              start: 56,
              bottom: 32,
              end: 16,
            ),
            title: AnimatedOpacity(
              duration: const Duration(milliseconds: 150),
              opacity: isCollapsed ? 1.0 : 0.0,
              child: Text(
                book.title,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  color: theme.colorScheme.onPrimary,
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            background: Container(
              color: theme.colorScheme.primary,
              padding: EdgeInsets.fromLTRB(
                kDefaultPadding,
                MediaQuery.paddingOf(context).top + kToolbarHeight,
                kDefaultPadding,
                28,
              ),
              child: BookTitleWithImage(book: book),
            ),
          );
        },
      ),
      bottom: PreferredSize(
        preferredSize: const Size.fromHeight(kDefaultPadding),
        child: Container(
          height: kDefaultPadding,
          decoration: BoxDecoration(
            color: theme.colorScheme.surface,
            borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
          ),
        ),
      ),
      actions: [
        BlocSelector<UserCubit, UserState, bool>(
          selector: (state) => state.isFavorite(book.id),
          builder: (context, isFavorite) {
            return IconButton(
              onPressed: () => context.read<UserCubit>().toggleFavorite(book),
              icon: AnimatedSwitcher(
                duration: const Duration(milliseconds: 200),
                transitionBuilder: (child, anim) =>
                    ScaleTransition(scale: anim, child: child),
                child: Icon(
                  isFavorite
                      ? Icons.favorite_rounded
                      : Icons.favorite_border_rounded,
                  key: ValueKey(isFavorite),
                  color: isFavorite
                      ? Colors.redAccent
                      : theme.colorScheme.onPrimary,
                ),
              ),
            );
          },
        ),
        const SizedBox(width: 8),
      ],
    );
  }
}
