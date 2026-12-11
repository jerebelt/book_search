import 'package:book_search/core/domain/entities/book.dart';
import 'package:book_search/core/presentation/cubit/user_cubit.dart';
import 'package:book_search/core/presentation/cubit/user_state.dart';

import 'package:book_search/features/book_detail/presentation/screens/details_screen.dart';
import 'package:book_search/features/books_search/presentation/bloc/books_view_bloc.dart';
import 'package:book_search/features/books_search/presentation/widget/book_search_bar.dart';
import 'package:book_search/features/books_search/presentation/widget/categories.dart';
import 'package:book_search/features/books_search/presentation/widget/item_card.dart';
import 'package:book_search/util/constants.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

class BooksSearchScreen extends StatefulWidget {
  const BooksSearchScreen({super.key});

  @override
  State<BooksSearchScreen> createState() => _BooksSearchScreenState();
}

class _BooksSearchScreenState extends State<BooksSearchScreen> {
  late final ScrollController _controller;
  bool _showOnlyFavorites = false;

  @override
  void initState() {
    super.initState();
    _controller = ScrollController();

    _controller.addListener(() {
      if (_showOnlyFavorites || !_controller.hasClients) return;

      final maxScroll = _controller.position.maxScrollExtent;
      final currentScroll = _controller.position.pixels;

      if (maxScroll > 0 && currentScroll >= maxScroll - 300) {
        context.read<BooksViewBloc>().add(const BooksNextPageFetched());
      }
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return BlocBuilder<BooksViewBloc, BooksViewState>(
      builder: (context, state) {
        return BlocSelector<UserCubit, UserState, List<Book>>(
          selector: (userState) => userState.savedBooks,
          builder: (context, savedBooks) {
            final booksToShow = _showOnlyFavorites ? savedBooks : state.books;
            final isLoading =
                !_showOnlyFavorites &&
                (state.status == BooksViewStatus.initial ||
                    state.status == BooksViewStatus.loading);

            return Scaffold(
              body: SafeArea(
                bottom: false,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Padding(
                      padding: const EdgeInsets.fromLTRB(
                        kDefaultPadding,
                        8,
                        kDefaultPadding,
                        4,
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            _showOnlyFavorites ? 'Mis Favoritos' : 'Explorar',
                            style: theme.textTheme.headlineSmall?.copyWith(
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          FilterChip(
                            selected: _showOnlyFavorites,
                            showCheckmark: false,
                            avatar: Icon(
                              _showOnlyFavorites
                                  ? Icons.favorite_rounded
                                  : Icons.favorite_border_rounded,
                              size: 18,
                              color: _showOnlyFavorites
                                  ? theme.colorScheme.onPrimary
                                  : Colors.redAccent,
                            ),
                            label: Text(
                              savedBooks.isNotEmpty
                                  ? 'Favoritos (${savedBooks.length})'
                                  : 'Favoritos',
                            ),
                            onSelected: (value) {
                              FocusScope.of(context).unfocus();
                              setState(() => _showOnlyFavorites = value);
                            },
                          ),
                        ],
                      ),
                    ),
                    AnimatedSize(
                      duration: const Duration(milliseconds: 220),
                      curve: Curves.easeInOut,
                      child: _showOnlyFavorites
                          ? const SizedBox.shrink()
                          : Column(
                              children: [
                                const BookSearchBar(),
                                CategoriesFilter<CategoriesEnum>(
                                  values: CategoriesEnum.values,
                                  labelBuilder: (category) =>
                                      category.displayName,
                                  initialCategories: [
                                    ...state.selectedCategories,
                                  ],
                                  onValueChanged: (category) {
                                    context.read<BooksViewBloc>().add(
                                      BooksCategoryToggled(category),
                                    );
                                  },
                                ),
                              ],
                            ),
                    ),
                    // if (!_showOnlyFavorites) ...[
                    //   const BookSearchBar(),
                    //   CategoriesFilter<CategoriesEnum>(
                    //     values: CategoriesEnum.values,
                    //     labelBuilder: (category) => category.displayName,
                    //     initialCategories: [...state.selectedCategories],
                    //     onValueChanged: (category) {
                    //       context.read<BooksViewBloc>().add(
                    //         BooksCategoryToggled(category),
                    //       );
                    //     },
                    //   ),
                    // ],
                    Expanded(
                      child: AnimatedSwitcher(
                        duration: const Duration(milliseconds: 250),
                        switchInCurve: Curves.easeOut,
                        switchOutCurve: Curves.easeIn,
                        transitionBuilder: (child, animation) {
                          return FadeTransition(
                            opacity: animation,
                            child: ScaleTransition(
                              scale: Tween<double>(
                                begin: 0.96,
                                end: 1.0,
                              ).animate(animation),
                              child: child,
                            ),
                          );
                        },
                        child: isLoading
                            ? const Center(
                                key: ValueKey('loading'),
                                child: CircularProgressIndicator(),
                              )
                            : _showOnlyFavorites && booksToShow.isEmpty
                            ? const Center(
                                key: ValueKey('empty_favs'),
                                child: Text(
                                  'Todavía no tenés libros favoritos',
                                ),
                              )
                            : Padding(
                                // ✅ La Key distinta obliga a AnimatedSwitcher a disparar la animación
                                key: ValueKey(
                                  _showOnlyFavorites
                                      ? 'grid_favs'
                                      : 'grid_explore',
                                ),
                                padding: const EdgeInsets.symmetric(
                                  horizontal: kDefaultPadding,
                                ),
                                child: GridView.builder(
                                  controller: _showOnlyFavorites
                                      ? null
                                      : _controller,
                                  keyboardDismissBehavior:
                                      ScrollViewKeyboardDismissBehavior.onDrag,
                                  itemCount: booksToShow.length,
                                  gridDelegate:
                                      const SliverGridDelegateWithFixedCrossAxisCount(
                                        crossAxisCount: 2,
                                        childAspectRatio: 0.54,
                                        mainAxisSpacing: 20,
                                        crossAxisSpacing: 16,
                                      ),
                                  itemBuilder: (context, index) {
                                    final book = booksToShow[index];
                                    return ItemCard(
                                      key: ValueKey(book.id),
                                      book: book,
                                      press: () => Navigator.push(
                                        context,
                                        MaterialPageRoute(
                                          builder: (context) =>
                                              DetailsScreen(book: book),
                                        ),
                                      ),
                                    );
                                  },
                                ),
                              ),
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        );
      },
    );
  }
}
