import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:vaarisarthi_final/l10n/app_localizations.dart';
import 'package:vaarisarthi_final/models/report_options.dart';

void main() {
  group('ReportOptions and Enum Helpers Tests', () {
    test(
        'resolveApproximateTime maps each TimeBucket to correct relative time',
        () {
      final now = DateTime(2026, 6, 20, 12, 0, 0);

      final withinLastHour =
          resolveApproximateTime(TimeBucket.withinLastHour, now);
      expect(now.difference(withinLastHour).inMinutes, equals(30));

      final oneToThreeHours =
          resolveApproximateTime(TimeBucket.oneToThreeHours, now);
      expect(now.difference(oneToThreeHours).inHours, equals(2));

      final threeToSixHours =
          resolveApproximateTime(TimeBucket.threeToSixHours, now);
      expect(now.difference(threeToSixHours).inHours, equals(4));

      final today = resolveApproximateTime(TimeBucket.today, now);
      expect(now.difference(today).inHours, equals(8));

      final yesterday = resolveApproximateTime(TimeBucket.yesterday, now);
      expect(now.difference(yesterday).inDays, equals(1));

      final earlier = resolveApproximateTime(TimeBucket.earlier, now);
      expect(now.difference(earlier).inDays, equals(3));
    });

    testWidgets('Enum labels return non-empty strings in EN and MR',
        (WidgetTester tester) async {
      for (final locale in [const Locale('en'), const Locale('mr')]) {
        late AppLocalizations l10n;
        await tester.pumpWidget(
          MaterialApp(
            locale: locale,
            localizationsDelegates: const [
              AppLocalizations.delegate,
              GlobalMaterialLocalizations.delegate,
              GlobalWidgetsLocalizations.delegate,
              GlobalCupertinoLocalizations.delegate,
            ],
            supportedLocales: const [Locale('en'), Locale('mr')],
            home: Builder(
              builder: (context) {
                l10n = AppLocalizations.of(context);
                return const SizedBox();
              },
            ),
          ),
        );
        await tester.pumpAndSettle();

        // Check AgeBand labels
        for (final band in AgeBand.values) {
          final label = ageBandLabel(l10n, band);
          expect(label, isNotEmpty);
        }

        // Check Gender labels
        for (final gender in Gender.values) {
          final label = genderLabel(l10n, gender);
          expect(label, isNotEmpty);
        }

        // Check TimeBucket labels
        for (final bucket in TimeBucket.values) {
          final label = timeBucketLabel(l10n, bucket);
          expect(label, isNotEmpty);
        }

        // Check displayAgeBand
        expect(displayAgeBand(l10n, 'senior'),
            equals(ageBandLabel(l10n, AgeBand.senior)));
        expect(displayAgeBand(l10n, '72'), equals('72'));
        expect(displayAgeBand(l10n, '70+'), equals('70+'));
        expect(displayAgeBand(l10n, null), equals(''));
      }
    });
  });
}
