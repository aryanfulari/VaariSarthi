import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:vaarisarthi_final/l10n/locale_controller.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  group('LocaleController Tests', () {
    test('Defaults to English locale when no persistence exists', () async {
      SharedPreferences.setMockInitialValues({});
      final controller = await LocaleController.load();

      expect(controller.locale, equals(const Locale('en')));
      expect(controller.isMarathi, isFalse);
    });

    test('toggle switches between English and Marathi and notifies listeners', () async {
      SharedPreferences.setMockInitialValues({});
      final controller = await LocaleController.load();

      var notifyCount = 0;
      controller.addListener(() => notifyCount++);

      await controller.toggle();
      expect(controller.locale, equals(const Locale('mr')));
      expect(controller.isMarathi, isTrue);
      expect(notifyCount, equals(1));

      await controller.toggle();
      expect(controller.locale, equals(const Locale('en')));
      expect(controller.isMarathi, isFalse);
      expect(notifyCount, equals(2));
    });

    test('Persists locale across fresh controller instances', () async {
      SharedPreferences.setMockInitialValues({});
      final prefs = await SharedPreferences.getInstance();

      final firstController = await LocaleController.load(preferences: prefs);
      await firstController.setLocale(const Locale('mr'));

      final secondController = await LocaleController.load(preferences: prefs);
      expect(secondController.locale, equals(const Locale('mr')));
      expect(secondController.isMarathi, isTrue);
    });
  });
}
