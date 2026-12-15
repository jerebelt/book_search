import 'package:book_search/core/presentation/cubit/user_cubit.dart';
import 'package:book_search/core/domain/usecases/get_favorite_books.dart';
import 'package:book_search/core/domain/usecases/toggle_favorite.dart';
import 'package:book_search/theme/theme.dart';
import 'package:book_search/theme/util_font.dart';
import 'package:book_search/injection/injector.dart';
import 'package:book_search/util/app_bloc_observer.dart';
import 'package:book_search/features/books_search/presentation/screens/books_search_screen.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  Bloc.observer = AppBlocObserver();

  await setupDependencies();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final textTheme = createTextTheme(context, "Aleo", "Aleo");
    final theme = MaterialTheme(textTheme);

    return MultiBlocProvider(
      providers: [
        BlocProvider<UserCubit>(
          create: (context) => UserCubit(
            getIt<GetFavoriteBooksUseCase>(),
            getIt<ToggleFavoriteUseCase>(),
          )..loadSavedBooks(),
        ),
      ],
      child: MaterialApp(
        theme: theme.light(),
        debugShowCheckedModeBanner: false,
        title: 'Book Search',
        home: const BooksSearchScreen(),
      ),
    );
  }
}
