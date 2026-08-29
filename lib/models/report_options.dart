import '../l10n/app_localizations.dart';

enum AgeBand {
  child,
  teen,
  youngAdult,
  adult,
  middleAged,
  senior,
}

enum Gender {
  male,
  female,
  other,
  preferNotToSay,
}

enum TimeBucket {
  withinLastHour,
  oneToThreeHours,
  threeToSixHours,
  today,
  yesterday,
  earlier,
}

String ageBandLabel(AppLocalizations l10n, AgeBand band) {
  switch (band) {
    case AgeBand.child:
      return l10n.ageChild;
    case AgeBand.teen:
      return l10n.ageTeen;
    case AgeBand.youngAdult:
      return l10n.ageYoungAdult;
    case AgeBand.adult:
      return l10n.ageAdult;
    case AgeBand.middleAged:
      return l10n.ageMiddleAged;
    case AgeBand.senior:
      return l10n.ageSenior;
  }
}

String genderLabel(AppLocalizations l10n, Gender gender) {
  switch (gender) {
    case Gender.male:
      return l10n.genderMale;
    case Gender.female:
      return l10n.genderFemale;
    case Gender.other:
      return l10n.genderOther;
    case Gender.preferNotToSay:
      return l10n.genderPreferNotToSay;
  }
}

String timeBucketLabel(AppLocalizations l10n, TimeBucket bucket) {
  switch (bucket) {
    case TimeBucket.withinLastHour:
      return l10n.timeWithinLastHour;
    case TimeBucket.oneToThreeHours:
      return l10n.timeOneToThreeHours;
    case TimeBucket.threeToSixHours:
      return l10n.timeThreeToSixHours;
    case TimeBucket.today:
      return l10n.timeToday;
    case TimeBucket.yesterday:
      return l10n.timeYesterday;
    case TimeBucket.earlier:
      return l10n.timeEarlier;
  }
}

DateTime resolveApproximateTime(TimeBucket bucket, [DateTime? now]) {
  final current = now ?? DateTime.now();
  switch (bucket) {
    case TimeBucket.withinLastHour:
      return current.subtract(const Duration(minutes: 30));
    case TimeBucket.oneToThreeHours:
      return current.subtract(const Duration(hours: 2));
    case TimeBucket.threeToSixHours:
      return current.subtract(const Duration(hours: 4));
    case TimeBucket.today:
      return current.subtract(const Duration(hours: 8));
    case TimeBucket.yesterday:
      return current.subtract(const Duration(days: 1));
    case TimeBucket.earlier:
      return current.subtract(const Duration(days: 3));
  }
}

String displayAgeBand(AppLocalizations l10n, String? approxAgeBand) {
  if (approxAgeBand == null || approxAgeBand.isEmpty) {
    return '';
  }
  for (final band in AgeBand.values) {
    if (band.name == approxAgeBand) {
      return ageBandLabel(l10n, band);
    }
  }
  return approxAgeBand;
}
