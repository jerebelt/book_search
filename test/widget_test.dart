import 'package:book_search/features/books_search/domain/repositories/book_search_repository.dart';
import 'package:book_search/features/books_search/domain/usecases/search_books.dart';
import 'package:book_search/injection/injector.dart';
import 'package:book_search/main.dart';
import 'package:dartz/dartz.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter/widgets.dart';
import 'package:mocktail/mocktail.dart';

void main() {
  late _MockBookSearchRepository repository;

  setUp(() async {
    TestWidgetsFlutterBinding.ensureInitialized();
    FlutterSecureStorage.setMockInitialValues({});
    await getIt.reset();
    await setupDependencies(apiKeyOverride: 'test_api_key');

    repository = _MockBookSearchRepository();
    when(
      () => repository.getBooks(
        query: any(named: 'query'),
        pageNumber: any(named: 'pageNumber'),
        categories: any(named: 'categories'),
      ),
    ).thenAnswer((_) async => const Right([]));

    if (getIt.isRegistered<SearchBooksUseCase>()) {
      await getIt.unregister<SearchBooksUseCase>();
    }
    getIt.registerFactory<SearchBooksUseCase>(
      () => SearchBooksUseCase(repository),
    );
  });

  testWidgets('App renders main exploration screen', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const MyApp());
    await tester.pump(const Duration(milliseconds: 600));

    expect(find.byType(MyApp), findsOneWidget);
    expect(find.text('Explorar'), findsOneWidget);
    verify(
      () => repository.getBooks(
        query: '',
        pageNumber: 1,
        categories: any(named: 'categories'),
      ),
    ).called(1);

    await tester.pumpWidget(const SizedBox.shrink());
  });
}

class _MockBookSearchRepository extends Mock implements BookSearchRepository {}
