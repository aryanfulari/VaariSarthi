import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:vaarisarthi_final/l10n/app_localizations.dart';
import 'package:vaarisarthi_final/l10n/locale_controller.dart';
import 'package:vaarisarthi_final/models/lost_found_item.dart';
import 'package:vaarisarthi_final/repositories/local_lost_found_repository.dart';
import 'package:vaarisarthi_final/screens/report_detail_screen.dart';
import 'package:vaarisarthi_final/screens/report_item_screen.dart';
import 'package:vaarisarthi_final/screens/report_person_screen.dart';
import 'package:vaarisarthi_final/screens/report_selection_screen.dart';
import 'package:vaarisarthi_final/utils/route_stops.dart';
import 'package:vaarisarthi_final/widgets/lost_found_scope.dart';

Widget createTestSelectionScreen({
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
        home: ReportSelectionScreen(),
      ),
    ),
  );
}

void main() {
  group('ReportSelectionScreen Widget Tests', () {
    setUp(() {
      SharedPreferences.setMockInitialValues({});
    });

    testWidgets('Renders two option cards and header text',
        (WidgetTester tester) async {
      await tester.pumpWidget(createTestSelectionScreen());
      await tester.pumpAndSettle();

      expect(find.text('Lost & Found'), findsWidgets);
      expect(find.text('Report Lost Person'), findsOneWidget);
      expect(find.text('Report Lost Belonging'), findsOneWidget);
      expect(find.text('Recent Reports'), findsOneWidget);
    });

    testWidgets('Tapping Report Lost Person pushes ReportPersonScreen',
        (WidgetTester tester) async {
      await tester.pumpWidget(createTestSelectionScreen());
      await tester.pumpAndSettle();

      await tester.tap(find.text('Report Lost Person'));
      await tester.pumpAndSettle();

      expect(find.byType(ReportPersonScreen), findsOneWidget);
    });

    testWidgets('Tapping Report Lost Belonging pushes ReportItemScreen',
        (WidgetTester tester) async {
      await tester.pumpWidget(createTestSelectionScreen());
      await tester.pumpAndSettle();

      await tester.tap(find.text('Report Lost Belonging'));
      await tester.pumpAndSettle();

      expect(find.byType(ReportItemScreen), findsOneWidget);
    });

    testWidgets('Renders recent reports from repository capped at 5 newest',
        (WidgetTester tester) async {
      await tester.pumpWidget(createTestSelectionScreen());
      await tester.pumpAndSettle();

      expect(find.text('Unidentified woman'), findsOneWidget);
      expect(find.text('Unidentified young boy'), findsOneWidget);

      await tester.scrollUntilVisible(find.text('Vithalrao Shinde, 72'), 200);
      expect(find.text('Vithalrao Shinde, 72'), findsOneWidget);

      await tester.scrollUntilVisible(
          find.text('Unidentified elderly Warkari'), 200);
      expect(find.text('Unidentified elderly Warkari'), findsOneWidget);

      await tester.scrollUntilVisible(
          find.text('Cloth Bag with Belongings'), 200);
      expect(find.text('Cloth Bag with Belongings'), findsOneWidget);

      // 6th onwards should not be present
      expect(find.text('Brown Leather Wallet'), findsNothing);
    });

    testWidgets('Shows Resolved pill for resolved report in recent reports',
        (WidgetTester tester) async {
      final repo = LocalLostFoundRepository();
      final resolvedRecent = LostFoundReport(
        id: 'recent-resolved-1',
        type: ReportType.lostItem,
        status: ReportStatus.resolved,
        title: 'Resolved Recent Item',
        description: 'Returned to owner',
        routeStop: RouteStop.pune,
        approximateTime: DateTime(2026, 6, 21),
        createdAt: DateTime(2026, 6, 21),
        updatedAt: DateTime(2026, 6, 21),
      );
      await repo.addReport(resolvedRecent);

      await tester.pumpWidget(createTestSelectionScreen(repo: repo));
      await tester.pumpAndSettle();

      expect(find.text('Resolved Recent Item'), findsOneWidget);
      expect(find.text('Resolved'), findsOneWidget);
    });

    testWidgets('Tapping a recent report row pushes ReportDetailScreen',
        (WidgetTester tester) async {
      await tester.pumpWidget(createTestSelectionScreen());
      await tester.pumpAndSettle();

      await tester.scrollUntilVisible(find.text('Unidentified woman'), 200);
      await tester.tap(find.text('Unidentified woman'));
      await tester.pumpAndSettle();

      expect(find.byType(ReportDetailScreen), findsOneWidget);
      expect(find.text('Report Details'), findsOneWidget);
      expect(find.text('Wakhri Ring Road'), findsOneWidget);
    });

    testWidgets('Shows "No reports yet" when repository is empty',
        (WidgetTester tester) async {
      final repo = LocalLostFoundRepository();
      SharedPreferences.setMockInitialValues({
        LocalLostFoundRepository.storageKey: '[]',
      });

      await tester.pumpWidget(createTestSelectionScreen(repo: repo));
      await tester.pumpAndSettle();

      expect(find.text('No reports yet'), findsOneWidget);
    });
  });
}
