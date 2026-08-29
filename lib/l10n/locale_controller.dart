import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class LocaleController extends ChangeNotifier {
  static const String storageKey = 'vaarisarthi_locale';

  Locale _locale;
  SharedPreferences? _prefs;

  LocaleController({
    Locale initialLocale = const Locale('en'),
    SharedPreferences? preferences,
  })  : _locale = initialLocale,
        _prefs = preferences {
    if (_prefs != null) {
      _loadFromPrefs();
    }
  }

  Locale get locale => _locale;

  bool get isMarathi => _locale.languageCode == 'mr';

  static Future<LocaleController> load({SharedPreferences? preferences}) async {
    final prefs = preferences ?? await SharedPreferences.getInstance();
    final savedCode = prefs.getString(storageKey);
    final initialLocale =
        (savedCode == 'mr') ? const Locale('mr') : const Locale('en');
    final controller = LocaleController(
      initialLocale: initialLocale,
      preferences: prefs,
    );
    return controller;
  }

  void _loadFromPrefs() {
    final savedCode = _prefs?.getString(storageKey);
    if (savedCode != null) {
      _locale = (savedCode == 'mr') ? const Locale('mr') : const Locale('en');
    }
  }

  Future<void> setLocale(Locale newLocale) async {
    if (_locale == newLocale) return;
    _locale = newLocale;
    notifyListeners();
    _prefs ??= await SharedPreferences.getInstance();
    await _prefs!.setString(storageKey, newLocale.languageCode);
  }

  Future<void> toggle() async {
    if (_locale.languageCode == 'en') {
      await setLocale(const Locale('mr'));
    } else {
      await setLocale(const Locale('en'));
    }
  }
}

class LocaleScope extends InheritedNotifier<LocaleController> {
  const LocaleScope({
    super.key,
    required LocaleController controller,
    required super.child,
  }) : super(notifier: controller);

  static LocaleController of(BuildContext context) {
    final scope = context.dependOnInheritedWidgetOfExactType<LocaleScope>();
    assert(scope != null, 'No LocaleScope found in context');
    return scope!.notifier!;
  }

  static LocaleController? maybeOf(BuildContext context) {
    final scope = context.dependOnInheritedWidgetOfExactType<LocaleScope>();
    return scope?.notifier;
  }
}
