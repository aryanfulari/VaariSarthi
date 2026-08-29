import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:vaarisarthi_final/l10n/app_localizations.dart';
import 'package:vaarisarthi_final/l10n/locale_controller.dart';
import 'package:vaarisarthi_final/repositories/local_lost_found_repository.dart';
import 'package:vaarisarthi_final/screens/lost_found_feed_screen.dart';
import 'package:vaarisarthi_final/screens/report_detail_screen.dart';
import 'package:vaarisarthi_final/screens/report_selection_screen.dart';
import 'package:vaarisarthi_final/widgets/lost_found_scope.dart';

Widget createTestFeed({
  LocalLostFoundRepository? repo,
  LocaleController? locController,
}) {
  final repository = repo ?? LocalLostFoundRepository();
  final localeController = locController ?? LocaleController();

  return LostFoundScope(
    repository: repository,
    child: LocaleScope(
      controller: localeController,
      child: const MaterialApp(
        localizationsDelegates: [
          AppLocalizations.delegate,
          GlobalMaterialLocalizations.delegate,
          GlobalWidgetsLocalizations.delegate,
          GlobalCupertinoLocalizations.delegate,
        ],
        supportedLocales: [
          Locale('en'),
          Locale('mr'),
        ],
        home: LostFoundFeedScreen(),
      ),
    ),
  );
}

void main() {
  group('LostFoundFeedScreen Widget Tests', () {
    setUp(() {
      SharedPreferences.setMockInitialValues({});
    });

    testWidgets('Renders reports from repository and displays cards',
        (WidgetTester tester) async {
      await tester.pumpWidget(createTestFeed());
      await tester.pumpAndSettle();

      expect(find.text('Vithalrao Shinde, 72'), findsOneWidget);
      expect(find.text('Cloth Bag with Belongings'), findsOneWidget);

      await tester.drag(find.byType(ListView), const Offset(0, -300));
      await tester.pumpAndSettle();

      expect(find.text('Brown Leather Wallet'), findsOneWidget);
    });

    testWidgets('Filter chip selection changes visible cards',
        (WidgetTester tester) async {
      await tester.pumpWidget(createTestFeed());
      await tester.pumpAndSettle();

      // Tap 'Missing Persons' filter chip
      await tester.tap(find.text('Missing Persons'));
      await tester.pumpAndSettle();

      // Person cards should be present
      expect(find.text('Vithalrao Shinde, 72'), findsOneWidget);
      // Item cards should not be present
      expect(find.text('Cloth Bag with Belongings'), findsNothing);
      expect(find.text('Brown Leather Wallet'), findsNothing);

      // Tap 'Lost Items' filter chip
      await tester.tap(find.text('Lost Items'));
      await tester.pumpAndSettle();

      expect(find.text('Brown Leather Wallet'), findsOneWidget);
      expect(find.text('Vithalrao Shinde, 72'), findsNothing);

      // Tap 'Found Items' filter chip
      await tester.tap(find.text('Found Items'));
      await tester.pumpAndSettle();

      expect(find.text('Cloth Bag with Belongings'), findsOneWidget);
      expect(find.text('Brown Leather Wallet'), findsNothing);
    });

    testWidgets('Search query filters cards and shows clear button',
        (WidgetTester tester) async {
      await tester.pumpWidget(createTestFeed());
      await tester.pumpAndSettle();

      // Enter search query
      await tester.enterText(find.byType(TextField), 'Wallet');
      await tester.pumpAndSettle();

      expect(find.text('Brown Leather Wallet'), findsOneWidget);
      expect(find.text('Vithalrao Shinde, 72'), findsNothing);

      // Clear search via clear icon
      await tester.tap(find.byIcon(Icons.clear));
      await tester.pumpAndSettle();

      expect(find.text('Vithalrao Shinde, 72'), findsOneWidget);
      expect(find.text('Cloth Bag with Belongings'), findsOneWidget);
    });

    testWidgets('Shows empty filter message when search yields no matches',
        (WidgetTester tester) async {
      await tester.pumpWidget(createTestFeed());
      await tester.pumpAndSettle();

      await tester.enterText(
          find.byType(TextField), 'nonexistent_search_query_123');
      await tester.pumpAndSettle();

      expect(find.text('No reports match this filter'), findsOneWidget);
    });

    testWidgets('Resolved card displays Resolved badge and muted style',
        (WidgetTester tester) async {
      final repo = LocalLostFoundRepository();
      // Pre-resolve the first report so it's directly visible at the top
      await repo.resolveReport('1');

      await tester.pumpWidget(createTestFeed(repo: repo));
      await tester.pumpAndSettle();

      expect(find.text('Vithalrao Shinde, 72'), findsOneWidget);
      expect(find.text('Resolved'), findsOneWidget);
    });

    testWidgets('Tapping a card opens ReportDetailScreen',
        (WidgetTester tester) async {
      await tester.pumpWidget(createTestFeed());
      await tester.pumpAndSettle();

      await tester.tap(find.text('Vithalrao Shinde, 72'));
      await tester.pumpAndSettle();

      expect(find.byType(ReportDetailScreen), findsOneWidget);
      expect(find.text('Report Details'), findsOneWidget);
      expect(find.text('Near Walha Medical Tent'), findsOneWidget);
    });

    testWidgets(
        'Tapping FAB opens ReportSelectionScreen and Voice FAB shows coming soon',
        (WidgetTester tester) async {
      await tester.pumpWidget(createTestFeed());
      await tester.pumpAndSettle();

      // Voice FAB
      await tester.tap(find.byIcon(Icons.mic));
      await tester.pumpAndSettle();

      expect(find.text('Voice search is coming soon'), findsOneWidget);

      // Add FAB
      await tester.tap(find.byIcon(Icons.add));
      await tester.pumpAndSettle();

      expect(find.byType(ReportSelectionScreen), findsOneWidget);
    });
  });
}
