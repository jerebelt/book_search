import 'package:book_search/injection/injector.dart';
import 'package:book_search/main.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  setUp(() async {
    TestWidgetsFlutterBinding.ensureInitialized();
    FlutterSecureStorage.setMockInitialValues({});
    await getIt.reset();
    await setupDependencies(apiKeyOverride: 'test_api_key');
  });

  testWidgets('App renders main exploration screen', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const MyApp());
    await tester.pump(const Duration(milliseconds: 600));

    expect(find.byType(MyApp), findsOneWidget);
    expect(find.text('Explorar'), findsOneWidget);
  });
}
