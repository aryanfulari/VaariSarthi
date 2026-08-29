import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:vaarisarthi_final/l10n/app_localizations.dart';
import 'package:vaarisarthi_final/utils/date_formatters.dart';

void main() {
  group('Date Formatters Tests', () {
    late AppLocalizations l10nEn;
    late AppLocalizations l10nMr;

    setUpAll(() async {
      await initializeDateFormatting('en');
      await initializeDateFormatting('mr');
      l10nEn = await AppLocalizations.delegate.load(const Locale('en'));
      l10nMr = await AppLocalizations.delegate.load(const Locale('mr'));
    });

    test('formatTimeAgo in English', () {
      final now = DateTime.now();

      expect(formatTimeAgo(l10nEn, now), equals('Just now'));
      expect(formatTimeAgo(l10nEn, now.subtract(const Duration(minutes: 1))),
          equals('1 min ago'));
      expect(formatTimeAgo(l10nEn, now.subtract(const Duration(minutes: 15))),
          equals('15 mins ago'));
      expect(formatTimeAgo(l10nEn, now.subtract(const Duration(hours: 1))),
          equals('1 hr ago'));
      expect(formatTimeAgo(l10nEn, now.subtract(const Duration(hours: 4))),
          equals('4 hrs ago'));
      expect(formatTimeAgo(l10nEn, now.subtract(const Duration(days: 1))),
          equals('1 day ago'));
      expect(formatTimeAgo(l10nEn, now.subtract(const Duration(days: 5))),
          equals('5 days ago'));
    });

    test('formatTimeAgo in Marathi', () {
      final now = DateTime.now();

      expect(formatTimeAgo(l10nMr, now), equals('आत्ताच'));
      expect(formatTimeAgo(l10nMr, now.subtract(const Duration(minutes: 1))),
          equals('१ मिनिटापूर्वी'));
      expect(formatTimeAgo(l10nMr, now.subtract(const Duration(minutes: 15))),
          equals('15 मिनिटांपूर्वी'));
      expect(formatTimeAgo(l10nMr, now.subtract(const Duration(hours: 1))),
          equals('१ तासापूर्वी'));
      expect(formatTimeAgo(l10nMr, now.subtract(const Duration(hours: 4))),
          equals('4 तासांपूर्वी'));
      expect(formatTimeAgo(l10nMr, now.subtract(const Duration(days: 1))),
          equals('१ दिवसापूर्वी'));
      expect(formatTimeAgo(l10nMr, now.subtract(const Duration(days: 5))),
          equals('5 दिवसांपूर्वी'));
    });

    test('formatAbsoluteDateTime formats date and time with locale', () {
      final date = DateTime(2026, 6, 20, 14, 30);
      final formattedEn = formatAbsoluteDateTime('en', date);
      expect(formattedEn, contains('2026'));
      expect(formattedEn, contains('June'));
    });
  });
}
