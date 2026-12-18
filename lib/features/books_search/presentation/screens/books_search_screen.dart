import 'package:book_search/core/domain/entities/book.dart';
import 'package:book_search/core/presentation/cubit/user_cubit.dart';
import 'package:book_search/core/presentation/cubit/user_state.dart';
import 'package:book_search/features/book_detail/presentation/screens/details_screen.dart';
import 'package:book_search/features/books_search/presentation/bloc/books_view_bloc.dart';
import 'package:book_search/features/books_search/domain/usecases/search_books.dart';
import 'package:book_search/features/books_search/presentation/widget/book_search_bar.dart';
import 'package:book_search/features/books_search/presentation/widget/categories.dart';
import 'package:book_search/features/books_search/presentation/widget/item_card.dart';
import 'package:book_search/injection/injector.dart';
import 'package:book_search/util/constants.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

class BooksSearchScreen extends StatelessWidget {
  const BooksSearchScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) =>
          BooksViewBloc(getIt<SearchBooksUseCase>())
            ..add(const BooksQueryChanged('')),
      child: BlocListener<UserCubit, UserState>(
        listenWhen: (previous, current) =>
            current.status == UserStatus.failure &&
            previous.status != current.status,
        listener: (context, state) {
          final errorMessage = state.errorMessage;
          if (errorMessage == null) return;

          ScaffoldMessenger.of(context)
              .showSnackBar(SnackBar(content: Text(errorMessage)));
        },
        child: const _BooksSearchView(),
      ),
    );
  }
}

class _BooksSearchView extends StatefulWidget {
  const _BooksSearchView();

  @override
  State<_BooksSearchView> createState() => _BooksSearchViewState();
}

class _BooksSearchViewState extends State<_BooksSearchView> {
  late final ScrollController _scrollController;
  bool _showOnlyFavorites = false;

  @override
  void initState() {
    super.initState();
    _scrollController = ScrollController()..addListener(_onScroll);
  }

  @override
  void dispose() {
    _scrollController
      ..removeListener(_onScroll)
      ..dispose();
    super.dispose();
  }

  void _onScroll() {
    if (_showOnlyFavorites || !_scrollController.hasClients) return;

    final position = _scrollController.position;
    if (position.maxScrollExtent > 0 &&
        position.pixels >= position.maxScrollExtent - 300) {
      context.read<BooksViewBloc>().add(const BooksNextPageFetched());
    }
  }

  void _onFavoritesChanged(bool showFavorites) {
    FocusScope.of(context).unfocus();
    setState(() => _showOnlyFavorites = showFavorites);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        bottom: false,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _SearchHeader(
              showOnlyFavorites: _showOnlyFavorites,
              onFavoritesChanged: _onFavoritesChanged,
            ),
            _SearchFilters(visible: !_showOnlyFavorites),
            Expanded(
              child: _BooksResults(
                showOnlyFavorites: _showOnlyFavorites,
                scrollController: _scrollController,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _SearchHeader extends StatelessWidget {
  const _SearchHeader({
    required this.showOnlyFavorites,
    required this.onFavoritesChanged,
  });

  final bool showOnlyFavorites;
  final ValueChanged<bool> onFavoritesChanged;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Padding(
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
            showOnlyFavorites ? 'Mis Favoritos' : 'Explorar',
            style: theme.textTheme.headlineSmall?.copyWith(
              fontWeight: FontWeight.bold,
            ),
          ),
          BlocSelector<UserCubit, UserState, int>(
            selector: (state) => state.savedBooks.length,
            builder: (context, favoriteCount) {
              return FilterChip(
                selected: showOnlyFavorites,
                showCheckmark: false,
                avatar: Icon(
                  showOnlyFavorites
                      ? Icons.favorite_rounded
                      : Icons.favorite_border_rounded,
                  size: 18,
                  color: showOnlyFavorites
                      ? theme.colorScheme.onPrimary
                      : Colors.redAccent,
                ),
                label: Text(
                  favoriteCount > 0
                      ? 'Favoritos ($favoriteCount)'
                      : 'Favoritos',
                ),
                onSelected: onFavoritesChanged,
              );
            },
          ),
        ],
      ),
    );
  }
}

class _SearchFilters extends StatelessWidget {
  const _SearchFilters({required this.visible});

  final bool visible;

  @override
  Widget build(BuildContext context) {
    return AnimatedSize(
      duration: const Duration(milliseconds: 220),
      curve: Curves.easeInOut,
      child: visible
          ? BlocSelector<BooksViewBloc, BooksViewState, Set<CategoriesEnum>>(
              selector: (state) => state.selectedCategories,
              builder: (context, selectedCategories) {
                return Column(
                  children: [
                    const BookSearchBar(),
                    CategoriesFilter<CategoriesEnum>(
                      values: CategoriesEnum.values,
                      labelBuilder: (category) => category.displayName,
                      initialCategories: selectedCategories.toList(),
                      onValueChanged: (category) {
                        context.read<BooksViewBloc>().add(
                          BooksCategoryToggled(category),
                        );
                      },
                    ),
                  ],
                );
              },
            )
          : const SizedBox.shrink(),
    );
  }
}

class _BooksResults extends StatelessWidget {
  const _BooksResults({
    required this.showOnlyFavorites,
    required this.scrollController,
  });

  final bool showOnlyFavorites;
  final ScrollController scrollController;

  @override
  Widget build(BuildContext context) {
    return BlocSelector<
      UserCubit,
      UserState,
      ({List<Book> books, UserStatus status, String? errorMessage})
    >(
      selector: (state) => (
        books: state.savedBooks,
        status: state.status,
        errorMessage: state.errorMessage,
      ),
      builder: (context, favoriteState) {
        return BlocSelector<
          BooksViewBloc,
          BooksViewState,
          ({List<Book> books, BooksViewStatus status, String? errorMessage})
        >(
          selector: (state) => (
            books: state.books,
            status: state.status,
            errorMessage: state.errorMessage,
          ),
          builder: (context, searchResults) {
            return _BooksResultsContent(
              showOnlyFavorites: showOnlyFavorites,
              scrollController: scrollController,
              favoriteState: favoriteState,
              searchResults: searchResults,
            );
          },
        );
      },
    );
  }
}

class _BooksResultsContent extends StatelessWidget {
  const _BooksResultsContent({
    required this.showOnlyFavorites,
    required this.scrollController,
    required this.favoriteState,
    required this.searchResults,
  });

  final bool showOnlyFavorites;
  final ScrollController scrollController;
  final ({List<Book> books, UserStatus status, String? errorMessage})
  favoriteState;
  final ({List<Book> books, BooksViewStatus status, String? errorMessage})
  searchResults;

  @override
  Widget build(BuildContext context) {
    final books = showOnlyFavorites ? favoriteState.books : searchResults.books;

    return AnimatedSwitcher(
      duration: const Duration(milliseconds: 250),
      switchInCurve: Curves.easeOut,
      switchOutCurve: Curves.easeIn,
      transitionBuilder: (child, animation) {
        return FadeTransition(
          opacity: animation,
          child: ScaleTransition(
            scale: Tween<double>(begin: 0.96, end: 1).animate(animation),
            child: child,
          ),
        );
      },
      child: _BooksResultState(
        showOnlyFavorites: showOnlyFavorites,
        books: books,
        favoriteState: favoriteState,
        searchResults: searchResults,
        scrollController: scrollController,
      ),
    );
  }
}

class _BooksResultState extends StatelessWidget {
  const _BooksResultState({
    required this.showOnlyFavorites,
    required this.books,
    required this.favoriteState,
    required this.searchResults,
    required this.scrollController,
  });

  final bool showOnlyFavorites;
  final List<Book> books;
  final ({List<Book> books, UserStatus status, String? errorMessage})
  favoriteState;
  final ({List<Book> books, BooksViewStatus status, String? errorMessage})
  searchResults;
  final ScrollController scrollController;

  @override
  Widget build(BuildContext context) {
    final isLoadingFavorites =
        showOnlyFavorites &&
        (favoriteState.status == UserStatus.initial ||
            favoriteState.status == UserStatus.loading);
    final isLoadingSearchResults =
        !showOnlyFavorites &&
        (searchResults.status == BooksViewStatus.initial ||
            searchResults.status == BooksViewStatus.loading);
    final isLoading = isLoadingFavorites || isLoadingSearchResults;
    final hasFavoriteError =
        showOnlyFavorites &&
        favoriteState.status == UserStatus.failure &&
        books.isEmpty;
    final hasNoFavorites =
        showOnlyFavorites &&
        favoriteState.status == UserStatus.success &&
        books.isEmpty;
    final hasNoSearchResults =
        !showOnlyFavorites &&
        searchResults.status == BooksViewStatus.success &&
        books.isEmpty;
    final hasSearchError =
        !showOnlyFavorites &&
        searchResults.status == BooksViewStatus.failure &&
        books.isEmpty;

    if (isLoading) {
      return const Center(
        key: ValueKey('loading'),
        child: CircularProgressIndicator(),
      );
    }

    if (hasNoFavorites) {
      return const Center(
        key: ValueKey('empty_favs'),
        child: _EmptyState(
          icon: Icons.favorite_border,
          title: 'Todavía no tenés libros favoritos',
          message: 'Guarda los libros que te gusten para encontrarlos aquí.',
        ),
      );
    }

    if (hasFavoriteError) {
      return Center(
        key: const ValueKey('favorites_error'),
        child: Text(
          favoriteState.errorMessage ?? 'No se pudieron cargar tus favoritos.',
        ),
      );
    }

    if (hasNoSearchResults) {
      return const Center(
        key: ValueKey('no_results'),
        child: _EmptyState(
          icon: Icons.search_off,
          title: 'No encontramos libros',
          message: 'Prueba con otros términos o cambia los filtros.',
        ),
      );
    }

    if (hasSearchError) {
      return Center(
        key: const ValueKey('error'),
        child: Text(
          searchResults.errorMessage ?? 'No se pudieron cargar los libros',
        ),
      );
    }

    return _BooksGrid(
      books: books,
      showOnlyFavorites: showOnlyFavorites,
      scrollController: scrollController,
    );
  }
}

class _BooksGrid extends StatelessWidget {
  const _BooksGrid({
    required this.books,
    required this.showOnlyFavorites,
    required this.scrollController,
  });

  final List<Book> books;
  final bool showOnlyFavorites;
  final ScrollController scrollController;

  @override
  Widget build(BuildContext context) {
    return Padding(
      key: ValueKey(showOnlyFavorites ? 'grid_favs' : 'grid_explore'),
      padding: const EdgeInsets.symmetric(horizontal: kDefaultPadding),
      child: GridView.builder(
        controller: showOnlyFavorites ? null : scrollController,
        keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
        itemCount: books.length,
        gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
          maxCrossAxisExtent: 200,
          childAspectRatio: 0.5,
          mainAxisSpacing: 20,
          crossAxisSpacing: 16,
        ),
        itemBuilder: (context, index) {
          final book = books[index];
          return ItemCard(
            key: ValueKey(book.id),
            book: book,
            press: () => Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => DetailsScreen(book: book),
              ),
            ),
          );
        },
      ),
    );
  }
}

class _EmptyState extends StatelessWidget {
  const _EmptyState({
    required this.icon,
    required this.title,
    required this.message,
  });

  final IconData icon;
  final String title;
  final String message;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Padding(
      padding: const EdgeInsets.all(kDefaultPadding * 2),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 48, color: theme.colorScheme.secondary),
          const SizedBox(height: kDefaultPadding),
          Text(
            title,
            textAlign: TextAlign.center,
            style: theme.textTheme.titleMedium,
          ),
          const SizedBox(height: kDefaultPadding / 2),
          Text(
            message,
            textAlign: TextAlign.center,
            style: theme.textTheme.bodyMedium,
          ),
        ],
      ),
    );
  }
}
