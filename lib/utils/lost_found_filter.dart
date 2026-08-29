import '../l10n/app_localizations.dart';
import '../models/lost_found_item.dart';
import 'route_stops.dart';

enum LostFoundFilterCategory {
  all,
  missingPersons,
  lostItems,
  foundItems;

  String get key => name;
}

String filterCategoryLabel(
    AppLocalizations l10n, LostFoundFilterCategory category) {
  switch (category) {
    case LostFoundFilterCategory.all:
      return l10n.allReports;
    case LostFoundFilterCategory.missingPersons:
      return l10n.missingPersons;
    case LostFoundFilterCategory.lostItems:
      return l10n.lostItems;
    case LostFoundFilterCategory.foundItems:
      return l10n.foundItems;
  }
}

class LostFoundFilter {
  final LostFoundFilterCategory category;
  final ReportType? type;
  final ReportStatus? status;
  final RouteStop? routeStop;
  final String? query;

  const LostFoundFilter({
    this.category = LostFoundFilterCategory.all,
    this.type,
    this.status,
    this.routeStop,
    this.query,
  });

  List<LostFoundReport> apply(List<LostFoundReport> reports) {
    return filterReports(
      reports,
      category: category,
      type: type,
      status: status,
      routeStop: routeStop,
      query: query,
    );
  }
}

List<LostFoundReport> filterReports(
  List<LostFoundReport> reports, {
  LostFoundFilterCategory category = LostFoundFilterCategory.all,
  ReportType? type,
  ReportStatus? status,
  RouteStop? routeStop,
  String? query,
}) {
  return reports.where((report) {
    switch (category) {
      case LostFoundFilterCategory.all:
        break;
      case LostFoundFilterCategory.missingPersons:
        if (report.type != ReportType.lostPerson &&
            report.type != ReportType.foundPerson) {
          return false;
        }
        break;
      case LostFoundFilterCategory.lostItems:
        if (report.type != ReportType.lostItem) {
          return false;
        }
        break;
      case LostFoundFilterCategory.foundItems:
        if (report.type != ReportType.foundItem) {
          return false;
        }
        break;
    }

    if (type != null && report.type != type) {
      return false;
    }

    if (status != null && report.status != status) {
      return false;
    }

    if (routeStop != null && report.routeStop != routeStop) {
      return false;
    }

    if (query != null && query.trim().isNotEmpty) {
      final q = query.trim().toLowerCase();
      final titleMatch = report.title.toLowerCase().contains(q);
      final descMatch = report.description.toLowerCase().contains(q);
      final noteMatch = report.locationNote?.toLowerCase().contains(q) ?? false;
      final stopMatch = report.routeStop.name.toLowerCase().contains(q);
      final reporterMatch =
          report.reporterName?.toLowerCase().contains(q) ?? false;
      if (!titleMatch &&
          !descMatch &&
          !noteMatch &&
          !stopMatch &&
          !reporterMatch) {
        return false;
      }
    }

    return true;
  }).toList();
}
