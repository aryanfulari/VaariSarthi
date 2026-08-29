enum RouteStop {
  pune('Pune'),
  saswad('Saswad'),
  jejuri('Jejuri'),
  walha('Walha'),
  lonand('Lonand'),
  phaltan('Phaltan'),
  wakhri('Wakhri'),
  pandharpur('Pandharpur');

  final String displayName;

  const RouteStop(this.displayName);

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
