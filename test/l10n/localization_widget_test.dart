import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:vaarisarthi_final/l10n/app_localizations.dart';
import 'package:vaarisarthi_final/l10n/locale_controller.dart';
import 'package:vaarisarthi_final/repositories/local_lost_found_repository.dart';
import 'package:vaarisarthi_final/screens/lost_found_feed_screen.dart';
import 'package:vaarisarthi_final/widgets/lost_found_scope.dart';

void main() {
  group('Localization Widget Tests', () {
    testWidgets('Renders Marathi labels when locale is mr',
        (WidgetTester tester) async {
      SharedPreferences.setMockInitialValues({});
      final repository = LocalLostFoundRepository();
      final localeController =
          LocaleController(initialLocale: const Locale('mr'));

      await tester.pumpWidget(
        LostFoundScope(
          repository: repository,
          child: LocaleScope(
            controller: localeController,
            child: const MaterialApp(
              locale: Locale('mr'),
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
        ),
      );

      await tester.pumpAndSettle();

      expect(find.text('सर्व नोंदी'), findsOneWidget);
      expect(find.text('हरवलेली व्यक्ती'), findsWidgets);
      expect(find.text('All Reports'), findsNothing);
      expect(find.text('LOST PERSON'), findsNothing);
    });

    testWidgets('Renders English labels when locale is en',
        (WidgetTester tester) async {
      SharedPreferences.setMockInitialValues({});
      final repository = LocalLostFoundRepository();
      final localeController =
          LocaleController(initialLocale: const Locale('en'));

      await tester.pumpWidget(
        LostFoundScope(
          repository: repository,
          child: LocaleScope(
            controller: localeController,
            child: const MaterialApp(
              locale: Locale('en'),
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
        ),
      );

      await tester.pumpAndSettle();

      expect(find.text('All Reports'), findsOneWidget);
      expect(find.text('LOST PERSON'), findsWidgets);
      expect(find.text('सर्व नोंदी'), findsNothing);
      expect(find.text('हरवलेली व्यक्ती'), findsNothing);
    });

    testWidgets('Language toggle chip switches locale and updates UI',
        (WidgetTester tester) async {
      SharedPreferences.setMockInitialValues({});
      final repository = LocalLostFoundRepository();
      final localeController =
          LocaleController(initialLocale: const Locale('en'));

      await tester.pumpWidget(
        LostFoundScope(
          repository: repository,
          child: LocaleScope(
            controller: localeController,
            child: ListenableBuilder(
              listenable: localeController,
              builder: (context, _) {
                return MaterialApp(
                  locale: localeController.locale,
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
                  home: const LostFoundFeedScreen(),
                );
              },
            ),
          ),
        ),
      );

      await tester.pumpAndSettle();

      expect(find.text('All Reports'), findsOneWidget);

      await tester.tap(find.textContaining('मराठी'));
      await tester.pumpAndSettle();

      expect(localeController.locale, equals(const Locale('mr')));
      expect(find.text('सर्व नोंदी'), findsOneWidget);
    });
  });
}
