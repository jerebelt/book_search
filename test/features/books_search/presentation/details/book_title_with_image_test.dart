import 'package:book_search/core/domain/entities/book.dart';
import 'package:book_search/features/books_search/presentation/bloc/books_view_bloc.dart';
import 'package:book_search/features/books_search/presentation/widget/detail_title_with_image.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mocktail/mocktail.dart';

void main() {
  testWidgets('tapping an author searches and closes the details screen', (
    tester,
  ) async {
    final bloc = _MockBooksViewBloc();
    when(() => bloc.state).thenReturn(const BooksViewState());
    when(() => bloc.stream).thenAnswer((_) => const Stream.empty());

    await tester.pumpWidget(
      BlocProvider<BooksViewBloc>.value(
        value: bloc,
        child: MaterialApp(
          home: Builder(
            builder: (context) => Scaffold(
              body: TextButton(
                onPressed: () {
                  Navigator.of(context).push<void>(
                    MaterialPageRoute<void>(
                      builder: (_) => Scaffold(
                        body: Center(
                          child: BookTitleWithImage(
                            book: const Book(
                              id: '1',
                              title: 'A title',
                              authors: ['First Author', 'Second Author'],
                            ),
                          ),
                        ),
                      ),
                    ),
                  );
                },
                child: const Text('Open details'),
              ),
            ),
          ),
        ),
      ),
    );

    await tester.tap(find.text('Open details'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 350));
    await tester.tap(find.text('Second Author'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 600));

    verify(() => bloc.add(BooksQueryChanged('Second Author'))).called(1);
    expect(find.text('Open details'), findsOneWidget);

    await tester.pumpWidget(const SizedBox.shrink());
  });
}

class _MockBooksViewBloc extends Mock implements BooksViewBloc {}
