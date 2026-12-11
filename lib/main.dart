import 'package:book_search/core/presentation/cubit/user_cubit.dart';
import 'package:book_search/features/books_search/presentation/bloc/books_view_bloc.dart';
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

  // ErrorWidget.builder = (FlutterErrorDetails details) {
  //   return Material(
  //     color: Colors.red.shade900,
  //     child: SafeArea(
  //       child: Padding(
  //         padding: const EdgeInsets.all(16),
  //         child: SingleChildScrollView(
  //           child: Text(
  //             'ERROR EN RELEASE:\n\n${details.exceptionAsString()}',
  //             style: const TextStyle(color: Colors.white, fontSize: 14),
  //           ),
  //         ),
  //       ),
  //     ),
  //   );
  // };
  try {
    await setupDependencies();
  } catch (e, stack) {
    debugPrint('Error en inicialización: $e\n$stack');
  }
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    // final brightness = View.of(context).platformDispatcher.platformBrightness;

    TextTheme textTheme = createTextTheme(context, "Aleo", "Aleo");
    MaterialTheme theme = MaterialTheme(textTheme);

    return MultiBlocProvider(
      providers: [
        BlocProvider<UserCubit>(
          create: (context) => UserCubit()..loadSavedBooks(),
        ),
        BlocProvider<BooksViewBloc>(
          create: (context) =>
              BooksViewBloc()..add(const BooksQueryChanged('')),
        ),
      ],
      child: MaterialApp(
        // TODO Fix theme, dark doesn't change the text scheme color
        // theme: brightness == Brightness.light ? theme.light() : theme.dark(),
        theme: theme.light(),
        debugShowCheckedModeBanner: false,
        title: 'Book Search Demo',
        home: const BooksSearchScreen(),
      ),
    );
  }
}
