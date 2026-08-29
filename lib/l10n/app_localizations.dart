import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';
import 'app_localizations_mr.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('en'),
    Locale('mr'),
  ];

  /// The title of the application
  ///
  /// In en, this message translates to:
  /// **'VaariSarthi'**
  String get appTitle;

  /// No description provided for @languageToggle.
  ///
  /// In en, this message translates to:
  /// **'EN | मराठी'**
  String get languageToggle;

  /// No description provided for @back.
  ///
  /// In en, this message translates to:
  /// **'Back'**
  String get back;

  /// No description provided for @submit.
  ///
  /// In en, this message translates to:
  /// **'Submit'**
  String get submit;

  /// No description provided for @submitReport.
  ///
  /// In en, this message translates to:
  /// **'Submit Report'**
  String get submitReport;

  /// No description provided for @reportSubmittedSuccessfully.
  ///
  /// In en, this message translates to:
  /// **'Report Submitted Successfully'**
  String get reportSubmittedSuccessfully;

  /// No description provided for @save.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get save;

  /// No description provided for @cancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get cancel;

  /// No description provided for @optional.
  ///
  /// In en, this message translates to:
  /// **'Optional'**
  String get optional;

  /// No description provided for @lostAndFound.
  ///
  /// In en, this message translates to:
  /// **'Lost & Found'**
  String get lostAndFound;

  /// No description provided for @allReports.
  ///
  /// In en, this message translates to:
  /// **'All Reports'**
  String get allReports;

  /// No description provided for @missingPersons.
  ///
  /// In en, this message translates to:
  /// **'Missing Persons'**
  String get missingPersons;

  /// No description provided for @lostItems.
  ///
  /// In en, this message translates to:
  /// **'Lost Items'**
  String get lostItems;

  /// No description provided for @foundItems.
  ///
  /// In en, this message translates to:
  /// **'Found Items'**
  String get foundItems;

  /// No description provided for @foundPersons.
  ///
  /// In en, this message translates to:
  /// **'Found Persons'**
  String get foundPersons;

  /// No description provided for @noReportsFound.
  ///
  /// In en, this message translates to:
  /// **'No reports found'**
  String get noReportsFound;

  /// No description provided for @recentReports.
  ///
  /// In en, this message translates to:
  /// **'Recent Reports'**
  String get recentReports;

  /// No description provided for @possibleMatches.
  ///
  /// In en, this message translates to:
  /// **'Possible Matches'**
  String get possibleMatches;

  /// No description provided for @nearbyReports.
  ///
  /// In en, this message translates to:
  /// **'Nearby Reports'**
  String get nearbyReports;

  /// No description provided for @noReportsYet.
  ///
  /// In en, this message translates to:
  /// **'No reports yet'**
  String get noReportsYet;

  /// No description provided for @searchHint.
  ///
  /// In en, this message translates to:
  /// **'Search by name, item, location...'**
  String get searchHint;

  /// No description provided for @search.
  ///
  /// In en, this message translates to:
  /// **'Search'**
  String get search;

  /// No description provided for @clear.
  ///
  /// In en, this message translates to:
  /// **'Clear'**
  String get clear;

  /// No description provided for @noFilterResults.
  ///
  /// In en, this message translates to:
  /// **'No reports match this filter'**
  String get noFilterResults;

  /// No description provided for @reportCTA.
  ///
  /// In en, this message translates to:
  /// **'Create Report'**
  String get reportCTA;

  /// No description provided for @voiceSearchComingSoon.
  ///
  /// In en, this message translates to:
  /// **'Voice search is coming soon'**
  String get voiceSearchComingSoon;

  /// No description provided for @viewDetails.
  ///
  /// In en, this message translates to:
  /// **'View Details'**
  String get viewDetails;

  /// No description provided for @markAsResolved.
  ///
  /// In en, this message translates to:
  /// **'Mark as Resolved'**
  String get markAsResolved;

  /// No description provided for @reportResolvedSuccess.
  ///
  /// In en, this message translates to:
  /// **'Report marked as resolved'**
  String get reportResolvedSuccess;

  /// No description provided for @contactInformation.
  ///
  /// In en, this message translates to:
  /// **'Contact Information'**
  String get contactInformation;

  /// No description provided for @noContactInfo.
  ///
  /// In en, this message translates to:
  /// **'No contact information provided.'**
  String get noContactInfo;

  /// No description provided for @reporter.
  ///
  /// In en, this message translates to:
  /// **'Reporter'**
  String get reporter;

  /// No description provided for @phone.
  ///
  /// In en, this message translates to:
  /// **'Phone'**
  String get phone;

  /// No description provided for @close.
  ///
  /// In en, this message translates to:
  /// **'Close'**
  String get close;

  /// No description provided for @reportDetails.
  ///
  /// In en, this message translates to:
  /// **'Report Details'**
  String get reportDetails;

  /// No description provided for @approximateTime.
  ///
  /// In en, this message translates to:
  /// **'Approximate Time'**
  String get approximateTime;

  /// No description provided for @reportedOn.
  ///
  /// In en, this message translates to:
  /// **'Reported On'**
  String get reportedOn;

  /// No description provided for @location.
  ///
  /// In en, this message translates to:
  /// **'Location'**
  String get location;

  /// No description provided for @retry.
  ///
  /// In en, this message translates to:
  /// **'Retry'**
  String get retry;

  /// No description provided for @lost.
  ///
  /// In en, this message translates to:
  /// **'LOST'**
  String get lost;

  /// No description provided for @found.
  ///
  /// In en, this message translates to:
  /// **'FOUND'**
  String get found;

  /// No description provided for @lostPersonBadge.
  ///
  /// In en, this message translates to:
  /// **'LOST PERSON'**
  String get lostPersonBadge;

  /// No description provided for @lostItemBadge.
  ///
  /// In en, this message translates to:
  /// **'LOST ITEM'**
  String get lostItemBadge;

  /// No description provided for @foundPersonBadge.
  ///
  /// In en, this message translates to:
  /// **'FOUND PERSON'**
  String get foundPersonBadge;

  /// No description provided for @foundItemBadge.
  ///
  /// In en, this message translates to:
  /// **'FOUND ITEM'**
  String get foundItemBadge;

  /// No description provided for @contactFamily.
  ///
  /// In en, this message translates to:
  /// **'Contact Family'**
  String get contactFamily;

  /// No description provided for @justNow.
  ///
  /// In en, this message translates to:
  /// **'Just now'**
  String get justNow;

  /// No description provided for @minutesAgo.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 min ago} other{{count} mins ago}}'**
  String minutesAgo(int count);

  /// No description provided for @hoursAgo.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 hr ago} other{{count} hrs ago}}'**
  String hoursAgo(int count);

  /// No description provided for @daysAgo.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 day ago} other{{count} days ago}}'**
  String daysAgo(int count);

  /// No description provided for @reportSelectionSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Report a missing person or belonging, and we\'ll look for possible matches among nearby reports.'**
  String get reportSelectionSubtitle;

  /// No description provided for @reportLostPerson.
  ///
  /// In en, this message translates to:
  /// **'Report Lost Person'**
  String get reportLostPerson;

  /// No description provided for @reportLostBelonging.
  ///
  /// In en, this message translates to:
  /// **'Report Lost Belonging'**
  String get reportLostBelonging;

  /// No description provided for @reportFoundPerson.
  ///
  /// In en, this message translates to:
  /// **'Report Found Person'**
  String get reportFoundPerson;

  /// No description provided for @reportFoundItem.
  ///
  /// In en, this message translates to:
  /// **'Report Found Item'**
  String get reportFoundItem;

  /// No description provided for @reportLostPersonTitle.
  ///
  /// In en, this message translates to:
  /// **'Report Lost Person'**
  String get reportLostPersonTitle;

  /// No description provided for @addPhotoOptional.
  ///
  /// In en, this message translates to:
  /// **'Add Photo (Optional)'**
  String get addPhotoOptional;

  /// No description provided for @personNameLabel.
  ///
  /// In en, this message translates to:
  /// **'Missing Person\'s Name'**
  String get personNameLabel;

  /// No description provided for @personNameHint.
  ///
  /// In en, this message translates to:
  /// **'Enter their full name'**
  String get personNameHint;

  /// No description provided for @approxAgeLabel.
  ///
  /// In en, this message translates to:
  /// **'Approximate Age'**
  String get approxAgeLabel;

  /// No description provided for @genderLabel.
  ///
  /// In en, this message translates to:
  /// **'Gender'**
  String get genderLabel;

  /// No description provided for @clothingDescriptionLabel.
  ///
  /// In en, this message translates to:
  /// **'Clothing / Physical Description'**
  String get clothingDescriptionLabel;

  /// No description provided for @clothingDescriptionHint.
  ///
  /// In en, this message translates to:
  /// **'e.g. White kurta, black cap, carrying saffron flag'**
  String get clothingDescriptionHint;

  /// No description provided for @lastSeenNearLabel.
  ///
  /// In en, this message translates to:
  /// **'Last Seen Near'**
  String get lastSeenNearLabel;

  /// No description provided for @landmarkLabel.
  ///
  /// In en, this message translates to:
  /// **'Landmark / Note (Optional)'**
  String get landmarkLabel;

  /// No description provided for @landmarkHint.
  ///
  /// In en, this message translates to:
  /// **'e.g. Near medical tent, water booth'**
  String get landmarkHint;

  /// No description provided for @approxWhenLabel.
  ///
  /// In en, this message translates to:
  /// **'Approximately When'**
  String get approxWhenLabel;

  /// No description provided for @additionalDetailsLabel.
  ///
  /// In en, this message translates to:
  /// **'Additional Details (Optional)'**
  String get additionalDetailsLabel;

  /// No description provided for @additionalDetailsHint.
  ///
  /// In en, this message translates to:
  /// **'Any distinguishing features, medical needs, or other details'**
  String get additionalDetailsHint;

  /// No description provided for @yourNameLabel.
  ///
  /// In en, this message translates to:
  /// **'Your Name'**
  String get yourNameLabel;

  /// No description provided for @yourNameHint.
  ///
  /// In en, this message translates to:
  /// **'Enter your full name'**
  String get yourNameHint;

  /// No description provided for @yourContactLabel.
  ///
  /// In en, this message translates to:
  /// **'Your Contact Number'**
  String get yourContactLabel;

  /// No description provided for @yourContactHint.
  ///
  /// In en, this message translates to:
  /// **'e.g. 98220 12345'**
  String get yourContactHint;

  /// No description provided for @photoPickerCamera.
  ///
  /// In en, this message translates to:
  /// **'Take Photo'**
  String get photoPickerCamera;

  /// No description provided for @photoPickerGallery.
  ///
  /// In en, this message translates to:
  /// **'Choose from Gallery'**
  String get photoPickerGallery;

  /// No description provided for @photoPickerRemove.
  ///
  /// In en, this message translates to:
  /// **'Remove Photo'**
  String get photoPickerRemove;

  /// No description provided for @selectPhoto.
  ///
  /// In en, this message translates to:
  /// **'Select Photo'**
  String get selectPhoto;

  /// No description provided for @reportLostItemTitle.
  ///
  /// In en, this message translates to:
  /// **'Report Lost Belonging'**
  String get reportLostItemTitle;

  /// No description provided for @itemTypeLabel.
  ///
  /// In en, this message translates to:
  /// **'Item Type'**
  String get itemTypeLabel;

  /// No description provided for @itemNameLabel.
  ///
  /// In en, this message translates to:
  /// **'Item Name'**
  String get itemNameLabel;

  /// No description provided for @itemNameHint.
  ///
  /// In en, this message translates to:
  /// **'e.g. Black Backpack'**
  String get itemNameHint;

  /// No description provided for @distinguishingCharacteristicsLabel.
  ///
  /// In en, this message translates to:
  /// **'Distinguishing Characteristics'**
  String get distinguishingCharacteristicsLabel;

  /// No description provided for @distinguishingCharacteristicsHint.
  ///
  /// In en, this message translates to:
  /// **'Any marks, stickers, or unique details'**
  String get distinguishingCharacteristicsHint;

  /// No description provided for @stopPune.
  ///
  /// In en, this message translates to:
  /// **'Pune'**
  String get stopPune;

  /// No description provided for @stopSaswad.
  ///
  /// In en, this message translates to:
  /// **'Saswad'**
  String get stopSaswad;

  /// No description provided for @stopJejuri.
  ///
  /// In en, this message translates to:
  /// **'Jejuri'**
  String get stopJejuri;

  /// No description provided for @stopWalha.
  ///
  /// In en, this message translates to:
  /// **'Walha'**
  String get stopWalha;

  /// No description provided for @stopLonand.
  ///
  /// In en, this message translates to:
  /// **'Lonand'**
  String get stopLonand;

  /// No description provided for @stopPhaltan.
  ///
  /// In en, this message translates to:
  /// **'Phaltan'**
  String get stopPhaltan;

  /// No description provided for @stopWakhri.
  ///
  /// In en, this message translates to:
  /// **'Wakhri'**
  String get stopWakhri;

  /// No description provided for @stopPandharpur.
  ///
  /// In en, this message translates to:
  /// **'Pandharpur'**
  String get stopPandharpur;

  /// No description provided for @statusOpen.
  ///
  /// In en, this message translates to:
  /// **'Open'**
  String get statusOpen;

  /// No description provided for @statusResolved.
  ///
  /// In en, this message translates to:
  /// **'Resolved'**
  String get statusResolved;

  /// No description provided for @genderMale.
  ///
  /// In en, this message translates to:
  /// **'Male'**
  String get genderMale;

  /// No description provided for @genderFemale.
  ///
  /// In en, this message translates to:
  /// **'Female'**
  String get genderFemale;

  /// No description provided for @genderOther.
  ///
  /// In en, this message translates to:
  /// **'Other'**
  String get genderOther;

  /// No description provided for @genderPreferNotToSay.
  ///
  /// In en, this message translates to:
  /// **'Prefer not to say'**
  String get genderPreferNotToSay;

  /// No description provided for @ageChild.
  ///
  /// In en, this message translates to:
  /// **'Child (0-12)'**
  String get ageChild;

  /// No description provided for @ageTeen.
  ///
  /// In en, this message translates to:
  /// **'Teen (13-19)'**
  String get ageTeen;

  /// No description provided for @ageYoungAdult.
  ///
  /// In en, this message translates to:
  /// **'Young Adult (20-35)'**
  String get ageYoungAdult;

  /// No description provided for @ageAdult.
  ///
  /// In en, this message translates to:
  /// **'Adult (36-50)'**
  String get ageAdult;

  /// No description provided for @ageMiddleAged.
  ///
  /// In en, this message translates to:
  /// **'Middle-aged (51-65)'**
  String get ageMiddleAged;

  /// No description provided for @ageSenior.
  ///
  /// In en, this message translates to:
  /// **'Senior (65+)'**
  String get ageSenior;

  /// No description provided for @ageElderly.
  ///
  /// In en, this message translates to:
  /// **'Elderly (60+)'**
  String get ageElderly;

  /// No description provided for @timeWithinLastHour.
  ///
  /// In en, this message translates to:
  /// **'Within the last hour'**
  String get timeWithinLastHour;

  /// No description provided for @timeOneToThreeHours.
  ///
  /// In en, this message translates to:
  /// **'1 to 3 hours ago'**
  String get timeOneToThreeHours;

  /// No description provided for @timeThreeToSixHours.
  ///
  /// In en, this message translates to:
  /// **'3 to 6 hours ago'**
  String get timeThreeToSixHours;

  /// No description provided for @timeToday.
  ///
  /// In en, this message translates to:
  /// **'Today'**
  String get timeToday;

  /// No description provided for @timeYesterday.
  ///
  /// In en, this message translates to:
  /// **'Yesterday'**
  String get timeYesterday;

  /// No description provided for @timeEarlier.
  ///
  /// In en, this message translates to:
  /// **'Earlier / More than a day ago'**
  String get timeEarlier;

  /// No description provided for @timeWithinHour.
  ///
  /// In en, this message translates to:
  /// **'Within the last hour'**
  String get timeWithinHour;

  /// No description provided for @timeFewHoursAgo.
  ///
  /// In en, this message translates to:
  /// **'A few hours ago'**
  String get timeFewHoursAgo;

  /// No description provided for @timeTodayMorning.
  ///
  /// In en, this message translates to:
  /// **'Today morning'**
  String get timeTodayMorning;

  /// No description provided for @timeMoreThanDay.
  ///
  /// In en, this message translates to:
  /// **'More than a day ago'**
  String get timeMoreThanDay;

  /// No description provided for @itemTypeBag.
  ///
  /// In en, this message translates to:
  /// **'Bag'**
  String get itemTypeBag;

  /// No description provided for @itemTypeWallet.
  ///
  /// In en, this message translates to:
  /// **'Wallet / Purse'**
  String get itemTypeWallet;

  /// No description provided for @itemTypePhone.
  ///
  /// In en, this message translates to:
  /// **'Mobile / Electronic'**
  String get itemTypePhone;

  /// No description provided for @itemTypeJewelry.
  ///
  /// In en, this message translates to:
  /// **'Jewelry'**
  String get itemTypeJewelry;

  /// No description provided for @itemTypeClothing.
  ///
  /// In en, this message translates to:
  /// **'Clothing'**
  String get itemTypeClothing;

  /// No description provided for @itemTypeDocument.
  ///
  /// In en, this message translates to:
  /// **'ID / Documents'**
  String get itemTypeDocument;

  /// No description provided for @itemTypeOther.
  ///
  /// In en, this message translates to:
  /// **'Other'**
  String get itemTypeOther;

  /// No description provided for @selectAgeBand.
  ///
  /// In en, this message translates to:
  /// **'Select approximate age'**
  String get selectAgeBand;

  /// No description provided for @selectGender.
  ///
  /// In en, this message translates to:
  /// **'Select gender'**
  String get selectGender;

  /// No description provided for @selectLocation.
  ///
  /// In en, this message translates to:
  /// **'Select last seen location'**
  String get selectLocation;

  /// No description provided for @selectTimeBucket.
  ///
  /// In en, this message translates to:
  /// **'Select approximate time'**
  String get selectTimeBucket;

  /// No description provided for @validationRequiredField.
  ///
  /// In en, this message translates to:
  /// **'This field is required'**
  String get validationRequiredField;

  /// No description provided for @validationNameRequired.
  ///
  /// In en, this message translates to:
  /// **'Missing person\'s name is required'**
  String get validationNameRequired;

  /// No description provided for @validationDescriptionRequired.
  ///
  /// In en, this message translates to:
  /// **'Clothing or physical description is required'**
  String get validationDescriptionRequired;

  /// No description provided for @validationLocationRequired.
  ///
  /// In en, this message translates to:
  /// **'Last seen location is required'**
  String get validationLocationRequired;

  /// No description provided for @validationAgeRequired.
  ///
  /// In en, this message translates to:
  /// **'Please select an approximate age'**
  String get validationAgeRequired;

  /// No description provided for @validationGenderRequired.
  ///
  /// In en, this message translates to:
  /// **'Please select a gender'**
  String get validationGenderRequired;

  /// No description provided for @validationTimeRequired.
  ///
  /// In en, this message translates to:
  /// **'Please select approximate time'**
  String get validationTimeRequired;

  /// No description provided for @validationReporterNameRequired.
  ///
  /// In en, this message translates to:
  /// **'Your name is required'**
  String get validationReporterNameRequired;

  /// No description provided for @validationReporterContactRequired.
  ///
  /// In en, this message translates to:
  /// **'Your contact number is required'**
  String get validationReporterContactRequired;

  /// No description provided for @validationReporterContactInvalid.
  ///
  /// In en, this message translates to:
  /// **'Please enter a valid 10-digit phone number'**
  String get validationReporterContactInvalid;

  /// No description provided for @validationEnterValidPhone.
  ///
  /// In en, this message translates to:
  /// **'Please enter a valid phone number'**
  String get validationEnterValidPhone;

  /// No description provided for @validationEnterValidName.
  ///
  /// In en, this message translates to:
  /// **'Please enter a name'**
  String get validationEnterValidName;

  /// No description provided for @loading.
  ///
  /// In en, this message translates to:
  /// **'Loading...'**
  String get loading;

  /// No description provided for @errorGeneric.
  ///
  /// In en, this message translates to:
  /// **'Something went wrong. Please try again.'**
  String get errorGeneric;

  /// No description provided for @emptyFeedMessage.
  ///
  /// In en, this message translates to:
  /// **'No lost or found reports currently available.'**
  String get emptyFeedMessage;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['en', 'mr'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return AppLocalizationsEn();
    case 'mr':
      return AppLocalizationsMr();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
