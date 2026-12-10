import 'package:flutter_test/flutter_test.dart';
import 'package:sleeploop/app.dart';

void main() {
  testWidgets('SleepLoop app loads splash screen test', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const SleepLoopApp());

    // Verify that the app title text 'SleepLoop' is displayed.
    expect(find.text('SleepLoop'), findsWidgets);
  });
}
