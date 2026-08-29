import 'package:flutter_test/flutter_test.dart';
import 'package:vaarisarthi_final/main.dart';

void main() {
  testWidgets('App builds and shows main screen', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const VaariSarthiApp());

    // Verify that the Lost & Found text is present (which is on the default feed)
    expect(find.textContaining('All Reports'), findsOneWidget);
  });
}
