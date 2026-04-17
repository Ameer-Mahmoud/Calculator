import 'package:flutter_test/flutter_test.dart';
import 'package:calculator/main.dart';
import 'package:calculator/screens/home_screen.dart';

void main() {
  testWidgets('Calculator smoke test', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const MyApp());

    // Verify that HomeScreen is displayed.
    expect(find.byType(HomeScreen), findsOneWidget);

    // Verify that some calculator buttons are present.
    expect(find.text('AC'), findsOneWidget);
    expect(find.text('='), findsOneWidget);
    expect(find.text('0'), findsOneWidget);
  });
}
