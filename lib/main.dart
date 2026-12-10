import 'package:book_search/core/theme/theme.dart';
import 'package:book_search/core/theme/util_font.dart';
import 'package:book_search/injection/injector.dart';
import 'package:book_search/core/util/app_bloc_observer.dart';
import 'package:book_search/features/books_home/presentation/screens/home_screen.dart';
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
    // final brightness = View.of(context).platformDispatcher.platformBrightness;

    TextTheme textTheme = createTextTheme(context, "Aleo", "Aleo");
    MaterialTheme theme = MaterialTheme(textTheme);

    return MaterialApp(
      // TODO Fix theme, dark doesn't change the text scheme color
      // theme: brightness == Brightness.light ? theme.light() : theme.dark(),
      theme: theme.light(),
      debugShowCheckedModeBanner: false,
      title: 'Book Search Demo',
      home: const HomeScreen(),
    );
  }
}
