// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'VaariSarthi';

  @override
  String get languageToggle => 'EN | मराठी';

  @override
  String get back => 'Back';

  @override
  String get submit => 'Submit';

  @override
  String get submitReport => 'Submit Report';

  @override
  String get reportSubmittedSuccessfully => 'Report Submitted Successfully';

  @override
  String get save => 'Save';

  @override
  String get cancel => 'Cancel';

  @override
  String get optional => 'Optional';

  @override
  String get lostAndFound => 'Lost & Found';

  @override
  String get allReports => 'All Reports';

  @override
  String get missingPersons => 'Missing Persons';

  @override
  String get lostItems => 'Lost Items';

  @override
  String get foundItems => 'Found Items';

  @override
  String get foundPersons => 'Found Persons';

  @override
  String get noReportsFound => 'No reports found';

  @override
  String get recentReports => 'Recent Reports';

  @override
  String get possibleMatches => 'Possible Matches';

  @override
  String get nearbyReports => 'Nearby Reports';

  @override
  String get noReportsYet => 'No reports yet';

  @override
  String get searchHint => 'Search by name, item, location...';

  @override
  String get search => 'Search';

  @override
  String get clear => 'Clear';

  @override
  String get noFilterResults => 'No reports match this filter';

  @override
  String get reportCTA => 'Create Report';

  @override
  String get voiceSearchComingSoon => 'Voice search is coming soon';

  @override
  String get viewDetails => 'View Details';

  @override
  String get markAsResolved => 'Mark as Resolved';

  @override
  String get reportResolvedSuccess => 'Report marked as resolved';

  @override
  String get contactInformation => 'Contact Information';

  @override
  String get noContactInfo => 'No contact information provided.';

  @override
  String get reporter => 'Reporter';

  @override
  String get phone => 'Phone';

  @override
  String get close => 'Close';

  @override
  String get reportDetails => 'Report Details';

  @override
  String get approximateTime => 'Approximate Time';

  @override
  String get reportedOn => 'Reported On';

  @override
  String get location => 'Location';

  @override
  String get retry => 'Retry';

  @override
  String get lost => 'LOST';

  @override
  String get found => 'FOUND';

  @override
  String get lostPersonBadge => 'LOST PERSON';

  @override
  String get lostItemBadge => 'LOST ITEM';

  @override
  String get foundPersonBadge => 'FOUND PERSON';

  @override
  String get foundItemBadge => 'FOUND ITEM';

  @override
  String get contactFamily => 'Contact Family';

  @override
  String get justNow => 'Just now';

  @override
  String minutesAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count mins ago',
      one: '1 min ago',
    );
    return '$_temp0';
  }

  @override
  String hoursAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count hrs ago',
      one: '1 hr ago',
    );
    return '$_temp0';
  }

  @override
  String daysAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count days ago',
      one: '1 day ago',
    );
    return '$_temp0';
  }

  @override
  String get reportSelectionSubtitle =>
      'Report a missing person or belonging, and we\'ll look for possible matches among nearby reports.';

  @override
  String get reportLostPerson => 'Report Lost Person';

  @override
  String get reportLostBelonging => 'Report Lost Belonging';

  @override
  String get reportFoundPerson => 'Report Found Person';

  @override
  String get reportFoundItem => 'Report Found Item';

  @override
  String get reportLostPersonTitle => 'Report Lost Person';

  @override
  String get addPhotoOptional => 'Add Photo (Optional)';

  @override
  String get personNameLabel => 'Missing Person\'s Name';

  @override
  String get personNameHint => 'Enter their full name';

  @override
  String get approxAgeLabel => 'Approximate Age';

  @override
  String get genderLabel => 'Gender';

  @override
  String get clothingDescriptionLabel => 'Clothing / Physical Description';

  @override
  String get clothingDescriptionHint =>
      'e.g. White kurta, black cap, carrying saffron flag';

  @override
  String get lastSeenNearLabel => 'Last Seen Near';

  @override
  String get landmarkLabel => 'Landmark / Note (Optional)';

  @override
  String get landmarkHint => 'e.g. Near medical tent, water booth';

  @override
  String get approxWhenLabel => 'Approximately When';

  @override
  String get additionalDetailsLabel => 'Additional Details (Optional)';

  @override
  String get additionalDetailsHint =>
      'Any distinguishing features, medical needs, or other details';

  @override
  String get yourNameLabel => 'Your Name';

  @override
  String get yourNameHint => 'Enter your full name';

  @override
  String get yourContactLabel => 'Your Contact Number';

  @override
  String get yourContactHint => 'e.g. 98220 12345';

  @override
  String get photoPickerCamera => 'Take Photo';

  @override
  String get photoPickerGallery => 'Choose from Gallery';

  @override
  String get photoPickerRemove => 'Remove Photo';

  @override
  String get selectPhoto => 'Select Photo';

  @override
  String get reportLostItemTitle => 'Report Lost Belonging';

  @override
  String get itemTypeLabel => 'Item Type';

  @override
  String get itemNameLabel => 'Item Name';

  @override
  String get itemNameHint => 'e.g. Black Backpack';

  @override
  String get distinguishingCharacteristicsLabel =>
      'Distinguishing Characteristics';

  @override
  String get distinguishingCharacteristicsHint =>
      'Any marks, stickers, or unique details';

  @override
  String get stopPune => 'Pune';

  @override
  String get stopSaswad => 'Saswad';

  @override
  String get stopJejuri => 'Jejuri';

  @override
  String get stopWalha => 'Walha';

  @override
  String get stopLonand => 'Lonand';

  @override
  String get stopPhaltan => 'Phaltan';

  @override
  String get stopWakhri => 'Wakhri';

  @override
  String get stopPandharpur => 'Pandharpur';

  @override
  String get statusOpen => 'Open';

  @override
  String get statusResolved => 'Resolved';

  @override
  String get genderMale => 'Male';

  @override
  String get genderFemale => 'Female';

  @override
  String get genderOther => 'Other';

  @override
  String get genderPreferNotToSay => 'Prefer not to say';

  @override
  String get ageChild => 'Child (0-12)';

  @override
  String get ageTeen => 'Teen (13-19)';

  @override
  String get ageYoungAdult => 'Young Adult (20-35)';

  @override
  String get ageAdult => 'Adult (36-50)';

  @override
  String get ageMiddleAged => 'Middle-aged (51-65)';

  @override
  String get ageSenior => 'Senior (65+)';

  @override
  String get ageElderly => 'Elderly (60+)';

  @override
  String get timeWithinLastHour => 'Within the last hour';

  @override
  String get timeOneToThreeHours => '1 to 3 hours ago';

  @override
  String get timeThreeToSixHours => '3 to 6 hours ago';

  @override
  String get timeToday => 'Today';

  @override
  String get timeYesterday => 'Yesterday';

  @override
  String get timeEarlier => 'Earlier / More than a day ago';

  @override
  String get timeWithinHour => 'Within the last hour';

  @override
  String get timeFewHoursAgo => 'A few hours ago';

  @override
  String get timeTodayMorning => 'Today morning';

  @override
  String get timeMoreThanDay => 'More than a day ago';

  @override
  String get itemTypeBag => 'Bag';

  @override
  String get itemTypeWallet => 'Wallet / Purse';

  @override
  String get itemTypePhone => 'Mobile / Electronic';

  @override
  String get itemTypeJewelry => 'Jewelry';

  @override
  String get itemTypeClothing => 'Clothing';

  @override
  String get itemTypeDocument => 'ID / Documents';

  @override
  String get itemTypeOther => 'Other';

  @override
  String get selectAgeBand => 'Select approximate age';

  @override
  String get selectGender => 'Select gender';

  @override
  String get selectLocation => 'Select last seen location';

  @override
  String get selectTimeBucket => 'Select approximate time';

  @override
  String get validationRequiredField => 'This field is required';

  @override
  String get validationNameRequired => 'Missing person\'s name is required';

  @override
  String get validationDescriptionRequired =>
      'Clothing or physical description is required';

  @override
  String get validationLocationRequired => 'Last seen location is required';

  @override
  String get validationAgeRequired => 'Please select an approximate age';

  @override
  String get validationGenderRequired => 'Please select a gender';

  @override
  String get validationTimeRequired => 'Please select approximate time';

  @override
  String get validationReporterNameRequired => 'Your name is required';

  @override
  String get validationReporterContactRequired =>
      'Your contact number is required';

  @override
  String get validationReporterContactInvalid =>
      'Please enter a valid 10-digit phone number';

  @override
  String get validationEnterValidPhone => 'Please enter a valid phone number';

  @override
  String get validationEnterValidName => 'Please enter a name';

  @override
  String get loading => 'Loading...';

  @override
  String get errorGeneric => 'Something went wrong. Please try again.';

  @override
  String get emptyFeedMessage =>
      'No lost or found reports currently available.';
}
