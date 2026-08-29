import 'package:flutter/foundation.dart';
import '../models/lost_found_item.dart';

abstract class LostFoundRepository extends ChangeNotifier {
  Future<List<LostFoundReport>> getReports();
  Future<LostFoundReport?> getReportById(String id);
  Future<void> addReport(LostFoundReport report);
  Future<void> updateReport(LostFoundReport report);
  Future<void> resolveReport(String id);
}
