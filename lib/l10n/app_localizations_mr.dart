// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Marathi (`mr`).
class AppLocalizationsMr extends AppLocalizations {
  AppLocalizationsMr([String locale = 'mr']) : super(locale);

  @override
  String get appTitle => 'वारीसारथी';

  @override
  String get languageToggle => 'EN | मराठी';

  @override
  String get back => 'मागे';

  @override
  String get submit => 'नोंदवा';

  @override
  String get submitReport => 'तक्रार नोंदवा';

  @override
  String get reportSubmittedSuccessfully => 'तक्रार यशस्वीरित्या नोंदवली गेली';

  @override
  String get save => 'जतन करा';

  @override
  String get cancel => 'रद्द करा';

  @override
  String get optional => 'ऐच्छिक';

  @override
  String get lostAndFound => 'हरवले आणि सापडले';

  @override
  String get allReports => 'सर्व नोंदी';

  @override
  String get missingPersons => 'हरवलेल्या व्यक्ती';

  @override
  String get lostItems => 'हरवलेल्या वस्तू';

  @override
  String get foundItems => 'सापडलेल्या वस्तू';

  @override
  String get foundPersons => 'सापडलेल्या व्यक्ती';

  @override
  String get noReportsFound => 'कोणत्याही नोंदी आढळल्या नाहीत';

  @override
  String get recentReports => 'अलीकडील नोंदी';

  @override
  String get possibleMatches => 'संभाव्य जुळण्या';

  @override
  String get nearbyReports => 'जवळपासच्या नोंदी';

  @override
  String get noReportsYet => 'अद्याप कोणतीही नोंद नाही';

  @override
  String get searchHint => 'नाव, वस्तू किंवा ठिकाणानुसार शोधा...';

  @override
  String get search => 'शोधा';

  @override
  String get clear => 'साफ करा';

  @override
  String get noFilterResults => 'या फिल्टरनुसार कोणतीही नोंद आढळली नाही';

  @override
  String get reportCTA => 'तक्रार नोंदवा';

  @override
  String get voiceSearchComingSoon => 'व्हॉइस शोध लवकरच येत आहे';

  @override
  String get viewDetails => 'तपशील पहा';

  @override
  String get markAsResolved => 'निराकरण झाले म्हणून नोंदवा';

  @override
  String get reportResolvedSuccess => 'तक्रार निराकरण झाली म्हणून नोंदवली';

  @override
  String get contactInformation => 'संपर्क माहिती';

  @override
  String get noContactInfo => 'कोणतीही संपर्क माहिती उपलब्ध नाही.';

  @override
  String get reporter => 'नोंदणीकर्ता';

  @override
  String get phone => 'फोन';

  @override
  String get close => 'बंद करा';

  @override
  String get reportDetails => 'नोंदीचा तपशील';

  @override
  String get approximateTime => 'अंदाजे वेळ';

  @override
  String get reportedOn => 'नोंदणी तारीख';

  @override
  String get location => 'ठिकाण';

  @override
  String get retry => 'पुन्हा प्रयत्न करा';

  @override
  String get lost => 'हरवले';

  @override
  String get found => 'सापडले';

  @override
  String get lostPersonBadge => 'हरवलेली व्यक्ती';

  @override
  String get lostItemBadge => 'हरवलेली वस्तू';

  @override
  String get foundPersonBadge => 'सापडलेली व्यक्ती';

  @override
  String get foundItemBadge => 'सापडलेली वस्तू';

  @override
  String get contactFamily => 'कुटुंबाशी संपर्क साधा';

  @override
  String get justNow => 'आत्ताच';

  @override
  String minutesAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count मिनिटांपूर्वी',
      one: '१ मिनिटापूर्वी',
    );
    return '$_temp0';
  }

  @override
  String hoursAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count तासांपूर्वी',
      one: '१ तासापूर्वी',
    );
    return '$_temp0';
  }

  @override
  String daysAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count दिवसांपूर्वी',
      one: '१ दिवसापूर्वी',
    );
    return '$_temp0';
  }

  @override
  String get reportSelectionSubtitle =>
      'हरवलेली व्यक्ती किंवा वस्तूची नोंद करा, आम्ही जवळपासच्या नोंदींमधून संभाव्य जुळणी शोधू.';

  @override
  String get reportLostPerson => 'हरवलेल्या व्यक्तीची नोंद करा';

  @override
  String get reportLostBelonging => 'हरवलेल्या वस्तूची नोंद करा';

  @override
  String get reportFoundPerson => 'सापडलेल्या व्यक्तीची नोंद करा';

  @override
  String get reportFoundItem => 'सापडलेल्या वस्तूची नोंद करा';

  @override
  String get reportLostPersonTitle => 'हरवलेल्या व्यक्तीची नोंद';

  @override
  String get addPhotoOptional => 'फोटो जोडा (ऐच्छिक)';

  @override
  String get personNameLabel => 'हरवलेल्या व्यक्तीचे नाव';

  @override
  String get personNameHint => 'त्यांचे पूर्ण नाव प्रविष्ट करा';

  @override
  String get approxAgeLabel => 'अंदाजे वय';

  @override
  String get genderLabel => 'लिंग';

  @override
  String get clothingDescriptionLabel => 'कपड्यांचे / शारीरिक वर्णन';

  @override
  String get clothingDescriptionHint =>
      'उदा. पांढरा कुर्ता, काळी टोपी, भगवा ध्वज घेतलेला';

  @override
  String get lastSeenNearLabel => 'शेवटचे कुठे पाहिले';

  @override
  String get landmarkLabel => 'खूण / टीप (ऐच्छिक)';

  @override
  String get landmarkHint => 'उदा. वैद्यकीय शिबिराजवळ, पाणी केंद्र';

  @override
  String get approxWhenLabel => 'अंदाजे केव्हा';

  @override
  String get additionalDetailsLabel => 'इतर माहिती (ऐच्छिक)';

  @override
  String get additionalDetailsHint =>
      'काही विशिष्ट खुणा, वैद्यकीय गरज किंवा इतर माहिती';

  @override
  String get yourNameLabel => 'तुमचे नाव';

  @override
  String get yourNameHint => 'तुमचे पूर्ण नाव प्रविष्ट करा';

  @override
  String get yourContactLabel => 'तुमचा संपर्क क्रमांक';

  @override
  String get yourContactHint => 'उदा. ९८२२० १२३४५';

  @override
  String get photoPickerCamera => 'फोटो काढा';

  @override
  String get photoPickerGallery => 'गॅलरीमधून निवडा';

  @override
  String get photoPickerRemove => 'फोटो काढा';

  @override
  String get selectPhoto => 'फोटो निवडा';

  @override
  String get reportLostItemTitle => 'हरवलेल्या वस्तूची नोंद';

  @override
  String get itemTypeLabel => 'वस्तूचा प्रकार';

  @override
  String get itemNameLabel => 'वस्तूचे नाव';

  @override
  String get itemNameHint => 'उदा. काळी बॅग';

  @override
  String get distinguishingCharacteristicsLabel => 'वैशिष्ट्ये / खुणा';

  @override
  String get distinguishingCharacteristicsHint =>
      'काही खुणा, स्टिकर्स किंवा विशेष माहिती';

  @override
  String get stopPune => 'पुणे';

  @override
  String get stopSaswad => 'सासवड';

  @override
  String get stopJejuri => 'जेजुरी';

  @override
  String get stopWalha => 'वाल्हा';

  @override
  String get stopLonand => 'लोणंद';

  @override
  String get stopPhaltan => 'फलटण';

  @override
  String get stopWakhri => 'वाखरी';

  @override
  String get stopPandharpur => 'पंढरपूर';

  @override
  String get statusOpen => 'सक्रिय';

  @override
  String get statusResolved => 'निराकरण झाले';

  @override
  String get genderMale => 'पुरुष';

  @override
  String get genderFemale => 'स्त्री';

  @override
  String get genderOther => 'इतर';

  @override
  String get genderPreferNotToSay => 'सांगू इच्छित नाही';

  @override
  String get ageChild => 'लहान मूल (०-१२)';

  @override
  String get ageTeen => 'किशोरवयीन (१३-१९)';

  @override
  String get ageYoungAdult => 'तरुण (२०-३५)';

  @override
  String get ageAdult => 'प्रौढ (३६-५०)';

  @override
  String get ageMiddleAged => 'मध्यमवयीन (५१-६५)';

  @override
  String get ageSenior => 'ज्येष्ठ नागरिक (६५+)';

  @override
  String get ageElderly => 'ज्येष्ठ नागरिक (६०+)';

  @override
  String get timeWithinLastHour => 'मागील एका तासात';

  @override
  String get timeOneToThreeHours => '१ ते ३ तासांपूर्वी';

  @override
  String get timeThreeToSixHours => '३ ते ६ तासांपूर्वी';

  @override
  String get timeToday => 'आज';

  @override
  String get timeYesterday => 'काल';

  @override
  String get timeEarlier => 'एका दिवसापेक्षा जास्त पूर्वी';

  @override
  String get timeWithinHour => 'मागील एका तासात';

  @override
  String get timeFewHoursAgo => 'काही तासांपूर्वी';

  @override
  String get timeTodayMorning => 'आज सकाळी';

  @override
  String get timeMoreThanDay => 'एका दिवसापूर्वी';

  @override
  String get itemTypeBag => 'पिशवी / बॅग';

  @override
  String get itemTypeWallet => 'पाकीट';

  @override
  String get itemTypePhone => 'मोबाईल / इलेक्ट्रॉनिक्स';

  @override
  String get itemTypeJewelry => 'दागिने';

  @override
  String get itemTypeClothing => 'कपडे';

  @override
  String get itemTypeDocument => 'ओळखपत्र / कागदपत्रे';

  @override
  String get itemTypeOther => 'इतर';

  @override
  String get selectAgeBand => 'अंदाजे वय निवडा';

  @override
  String get selectGender => 'लिंग निवडा';

  @override
  String get selectLocation => 'शेवटचे पाहिलेले ठिकाण निवडा';

  @override
  String get selectTimeBucket => 'अंदाजे वेळ निवडा';

  @override
  String get validationRequiredField => 'हे भरणे आवश्यक आहे';

  @override
  String get validationNameRequired => 'हरवलेल्या व्यक्तीचे नाव आवश्यक आहे';

  @override
  String get validationDescriptionRequired =>
      'कपड्यांचे किंवा शारीरिक वर्णन आवश्यक आहे';

  @override
  String get validationLocationRequired => 'शेवटचे पाहिलेले ठिकाण आवश्यक आहे';

  @override
  String get validationAgeRequired => 'कृपया अंदाजे वय निवडा';

  @override
  String get validationGenderRequired => 'कृपया लिंग निवडा';

  @override
  String get validationTimeRequired => 'कृपया अंदाजे वेळ निवडा';

  @override
  String get validationReporterNameRequired => 'तुमचे नाव आवश्यक आहे';

  @override
  String get validationReporterContactRequired =>
      'तुमचा संपर्क क्रमांक आवश्यक आहे';

  @override
  String get validationReporterContactInvalid =>
      'कृपया वैध १० अंकी फोन नंबर प्रविष्ट करा';

  @override
  String get validationEnterValidPhone => 'कृपया वैध फोन नंबर प्रविष्ट करा';

  @override
  String get validationEnterValidName => 'कृपया नाव प्रविष्ट करा';

  @override
  String get loading => 'लोड होत आहे...';

  @override
  String get errorGeneric => 'काहीतरी चूक झाली. कृपया पुन्हा प्रयत्न करा.';

  @override
  String get emptyFeedMessage =>
      'सध्या कोणत्याही हरवलेल्या किंवा सापडलेल्या नोंदी उपलब्ध नाहीत.';
}
