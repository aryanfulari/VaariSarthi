import '../l10n/app_localizations.dart';

enum RouteStop {
  pune,
  saswad,
  jejuri,
  walha,
  lonand,
  phaltan,
  wakhri,
  pandharpur;

  String get key => name;

  static RouteStop fromKey(String key) {
    return RouteStop.values.firstWhere(
      (stop) => stop.name.toLowerCase() == key.toLowerCase(),
      orElse: () => throw ArgumentError('Unknown RouteStop key: $key'),
    );
  }

  static RouteStop? tryFromKey(String? key) {
    if (key == null) return null;
    for (final stop in RouteStop.values) {
      if (stop.name.toLowerCase() == key.toLowerCase()) {
        return stop;
      }
    }
    return null;
  }
}

String routeStopLabel(AppLocalizations l10n, RouteStop stop) {
  switch (stop) {
    case RouteStop.pune:
      return l10n.stopPune;
    case RouteStop.saswad:
      return l10n.stopSaswad;
    case RouteStop.jejuri:
      return l10n.stopJejuri;
    case RouteStop.walha:
      return l10n.stopWalha;
    case RouteStop.lonand:
      return l10n.stopLonand;
    case RouteStop.phaltan:
      return l10n.stopPhaltan;
    case RouteStop.wakhri:
      return l10n.stopWakhri;
    case RouteStop.pandharpur:
      return l10n.stopPandharpur;
  }
}
