import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:image_picker/image_picker.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:vaarisarthi_final/l10n/app_localizations.dart';
import 'package:vaarisarthi_final/models/lost_found_item.dart';
import 'package:vaarisarthi_final/models/report_options.dart';
import 'package:vaarisarthi_final/repositories/local_lost_found_repository.dart';
import 'package:vaarisarthi_final/screens/report_person_screen.dart';
import 'package:vaarisarthi_final/utils/route_stops.dart';
import 'package:vaarisarthi_final/widgets/form/labeled_dropdown.dart';
import 'package:vaarisarthi_final/widgets/form/labeled_text_field.dart';
import 'package:vaarisarthi_final/widgets/form/photo_picker_field.dart';
import 'package:vaarisarthi_final/widgets/lost_found_scope.dart';

class FakePhotoPicker implements PhotoPicker {
  String? resultPath;

  FakePhotoPicker({this.resultPath});

  @override
  Future<String?> pick(ImageSource source) async {
    return resultPath;
  }
}

Widget createTestReportPersonScreen({
  LocalLostFoundRepository? repo,
  PhotoPicker? photoPicker,
}) {
  final repository = repo ?? LocalLostFoundRepository();

  return LostFoundScope(
    repository: repository,
    child: MaterialApp(
      localizationsDelegates: const [
        AppLocalizations.delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      supportedLocales: const [
        Locale('en'),
        Locale('mr'),
      ],
      home: ReportPersonScreen(
        photoPicker: photoPicker ?? const DefaultPhotoPicker(),
      ),
    ),
  );
}

void main() {
  group('ReportPersonScreen Widget Tests', () {
    setUp(() {
      SharedPreferences.setMockInitialValues({});
    });

    testWidgets('Submit button is disabled initially',
        (WidgetTester tester) async {
      await tester.pumpWidget(createTestReportPersonScreen());
      await tester.pumpAndSettle();

      final submitBtn =
          tester.widget<ElevatedButton>(find.byType(ElevatedButton));
      expect(submitBtn.onPressed, isNull);
    });

    testWidgets('Filling all required fields enables submit and submits report',
        (WidgetTester tester) async {
      final repo = LocalLostFoundRepository();
      final fakePicker = FakePhotoPicker(resultPath: 'assets/images/logo.png');

      await tester.pumpWidget(createTestReportPersonScreen(
        repo: repo,
        photoPicker: fakePicker,
      ));
      await tester.pumpAndSettle();

      // Pick photo
      await tester.tap(find.text('Add Photo (Optional)'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Take Photo'));
      await tester.pumpAndSettle();

      // Name
      final nameField =
          find.widgetWithText(LabeledTextField, "Missing Person's Name");
      await tester.enterText(
        find.descendant(of: nameField, matching: find.byType(TextFormField)),
        'Dnyaneshwar Maharaj',
      );
      await tester.pumpAndSettle();

      // Age dropdown
      final ageDropdown =
          find.widgetWithText(LabeledDropdown<AgeBand>, 'Approximate Age');
      await tester.ensureVisible(ageDropdown);
      await tester.pumpAndSettle();
      await tester.tap(ageDropdown);
      await tester.pumpAndSettle();
      await tester.tap(find.text('Senior (65+)').last);
      await tester.pumpAndSettle();

      // Clothing
      final clothingField = find.widgetWithText(
          LabeledTextField, 'Clothing / Physical Description');
      await tester.ensureVisible(clothingField);
      await tester.pumpAndSettle();
      await tester.enterText(
        find.descendant(
            of: clothingField, matching: find.byType(TextFormField)),
        'Wearing white dhoti kurta, holding Veena',
      );
      await tester.pumpAndSettle();

      // Last Seen Near dropdown
      final locationDropdown =
          find.widgetWithText(LabeledDropdown<RouteStop>, 'Last Seen Near');
      await tester.ensureVisible(locationDropdown);
      await tester.pumpAndSettle();
      await tester.tap(locationDropdown);
      await tester.pumpAndSettle();
      await tester.tap(find.text('Pune').last);
      await tester.pumpAndSettle();

      // Approx When dropdown
      final timeDropdown =
          find.widgetWithText(LabeledDropdown<TimeBucket>, 'Approximately When');
      await tester.ensureVisible(timeDropdown);
      await tester.pumpAndSettle();
      await tester.tap(timeDropdown);
      await tester.pumpAndSettle();
      await tester.tap(find.text('Within the last hour').last);
      await tester.pumpAndSettle();

      // Your Name
      final reporterNameField =
          find.widgetWithText(LabeledTextField, 'Your Name');
      await tester.ensureVisible(reporterNameField);
      await tester.pumpAndSettle();
      await tester.enterText(
        find.descendant(
            of: reporterNameField, matching: find.byType(TextFormField)),
        'Namdev Tukaram',
      );
      await tester.pumpAndSettle();

      // Your Phone
      final phoneField =
          find.widgetWithText(LabeledTextField, 'Your Contact Number');
      await tester.ensureVisible(phoneField);
      await tester.pumpAndSettle();
      await tester.enterText(
        find.descendant(of: phoneField, matching: find.byType(TextFormField)),
        '9876543210',
      );
      await tester.pumpAndSettle();

      // Submit button should now be enabled
      final submitBtn =
          tester.widget<ElevatedButton>(find.byType(ElevatedButton));
      expect(submitBtn.onPressed, isNotNull);

      // Tap submit
      await tester.ensureVisible(find.byType(ElevatedButton));
      await tester.pumpAndSettle();
      await tester.tap(find.byType(ElevatedButton));
      await tester.pumpAndSettle();

      // Verify report was added to repository
      final reports = await repo.getReports();
      expect(reports.any((r) => r.title == 'Dnyaneshwar Maharaj'), isTrue);
      final addedReport =
          reports.firstWhere((r) => r.title == 'Dnyaneshwar Maharaj');
      expect(addedReport.type, equals(ReportType.lostPerson));
      expect(addedReport.status, equals(ReportStatus.open));
      expect(addedReport.reporterName, equals('Namdev Tukaram'));
      expect(addedReport.reporterContact, equals('9876543210'));
      expect(addedReport.approxAgeBand, equals(AgeBand.senior.name));
    });

    testWidgets('Invalid phone number keeps submit button disabled',
        (WidgetTester tester) async {
      await tester.pumpWidget(createTestReportPersonScreen());
      await tester.pumpAndSettle();

      final phoneField =
          find.widgetWithText(LabeledTextField, 'Your Contact Number');
      await tester.ensureVisible(phoneField);
      await tester.pumpAndSettle();
      await tester.enterText(
        find.descendant(of: phoneField, matching: find.byType(TextFormField)),
        '123',
      );
      await tester.pumpAndSettle();

      final submitBtn =
          tester.widget<ElevatedButton>(find.byType(ElevatedButton));
      expect(submitBtn.onPressed, isNull);
    });
  });
}
