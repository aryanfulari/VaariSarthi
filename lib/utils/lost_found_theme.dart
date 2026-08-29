import 'package:flutter/material.dart';
import '../models/lost_found_item.dart';

class LostFoundTheme {
  static const Color emergencyRed = Color(0xFFBA1A1A);
  static const Color emergencyContainer = Color(0xFFFFDAD6);
  static const Color onEmergencyContainer = Color(0xFF93000A);

  static const Color successGreen = Color(0xFF2A6A48);
  static const Color successContainer = Color(0xFFACEFC3);
  static const Color onSuccessContainer = Color(0xFF0A5132);

  static const Color alertGold = Color(0xFF785600);
  static const Color alertContainer = Color(0xFFFFEFA8);
  static const Color onAlertContainer = Color(0xFF5E4900);

  static const Color tertiaryBlue = Color(0xFF007EA2);
  static const Color tertiaryContainer = Color(0xFFBEE9FF);
  static const Color onTertiaryContainer = Color(0xFF001F2A);

  static const Color resolvedGrey = Color(0xFF7F8C8D);
  static const Color resolvedContainer = Color(0xFFECEFF1);
  static const Color onResolvedContainer = Color(0xFF37474F);

  static const Color cardShadow = Color(0x141A1A1A);

  static Color typeAccentColor(ReportType type) {
    switch (type) {
      case ReportType.lostPerson:
        return emergencyRed;
      case ReportType.foundPerson:
        return successGreen;
      case ReportType.lostItem:
        return alertGold;
      case ReportType.foundItem:
        return successGreen;
    }
  }

  static Color typeContainerColor(ReportType type) {
    switch (type) {
      case ReportType.lostPerson:
        return emergencyContainer;
      case ReportType.foundPerson:
        return successContainer;
      case ReportType.lostItem:
        return alertContainer;
      case ReportType.foundItem:
        return successContainer;
    }
  }

  static Color typeOnContainerColor(ReportType type) {
    switch (type) {
      case ReportType.lostPerson:
        return onEmergencyContainer;
      case ReportType.foundPerson:
        return onSuccessContainer;
      case ReportType.lostItem:
        return onAlertContainer;
      case ReportType.foundItem:
        return onSuccessContainer;
    }
  }
}
