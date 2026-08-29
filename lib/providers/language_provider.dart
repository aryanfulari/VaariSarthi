import 'package:flutter/material.dart';

class LanguageProvider with ChangeNotifier {
  String _locale = 'en'; // 'en' or 'mr'

  String get locale => _locale;
  bool get isMarathi => _locale == 'mr';

  void setLocale(String locale) {
    if (locale == 'en' || locale == 'mr') {
      _locale = locale;
      notifyListeners();
    }
  }

  void toggleLanguage() {
    _locale = _locale == 'en' ? 'mr' : 'en';
    notifyListeners();
  }

  String translate(String key, [Map<String, String>? arguments]) {
    final map = _translations[key];
    if (map == null) return key;
    String value = map[_locale] ?? map['en'] ?? key;
    if (arguments != null) {
      arguments.forEach((k, v) {
        value = value.replaceAll('{$k}', v);
      });
    }
    return value;
  }

  static const Map<String, Map<String, String>> _translations = {
    // Splash / Onboarding
    'appName': {'en': 'VaariSarthi', 'mr': 'वारीसारथी'},
    'appSlogan': {'en': 'A Safety Companion for Your Holy Journey', 'mr': 'तुमच्या पवित्र यात्रेसाठी एक सुरक्षा सोबती'},
    'welcomeTitle': {'en': 'Welcome to VaariSarthi', 'mr': 'वारीसारथी मध्ये आपले स्वागत'},
    'welcomeSub': {'en': 'Start your pilgrimage with safety and connection.', 'mr': 'सुरक्षितता आणि जोडणीसह आपली यात्रा सुरू करा.'},
    'fullName': {'en': 'Full Name', 'mr': 'पूर्ण नाव'},
    'fullNamePlaceholder': {'en': 'Enter your name', 'mr': 'तुमचे नाव टाका'},
    'phoneNumber': {'en': 'Phone Number', 'mr': 'फोन नंबर'},
    'phoneNumberPlaceholder': {'en': '98765 43210', 'mr': '९८७६५ ४३२१०'},
    'continueBtn': {'en': 'Continue', 'mr': 'पुढे जा'},
    'terms': {'en': 'By continuing, you agree to our Terms of Service & Privacy Policy.', 'mr': 'पुढे जावून, तुम्ही आमच्या सेवा अटी आणि गोपनीयता धोरण मान्य करत आहात.'},
    'uploadPhoto': {'en': 'Upload photo', 'mr': 'फोटो अपलोड करा'},
    'uploadPhotoSub': {'en': 'Help others identify during the pilgrimage.', 'mr': 'यात्रेदरम्यान इतरांना ओळखण्यास मदत करा.'},
    
    // Medical Info Screen
    'medicalTitle': {'en': 'Medical Information', 'mr': 'वैद्यकीय माहिती'},
    'medicalSubtitle': {'en': 'Help us keep you safe.', 'mr': 'आम्हाला तुम्हाला सुरक्षित ठेवण्यास मदत करा.'},
    'medicalHeaderNote': {'en': 'Only shared with your group leader and with responders during an emergency.', 'mr': 'फक्त आपल्या गट प्रमुखासह आणि आणीबाणीच्या वेळी मदतनीसांसोबत सामायिक केले जाते.'},
    'bloodGroup': {'en': 'Blood Group', 'mr': 'रक्त गट'},
    'age': {'en': 'Age', 'mr': 'वय'},
    'agePlaceholder': {'en': 'Enter Age', 'mr': 'वय टाका'},
    'gender': {'en': 'Gender', 'mr': 'लिंग'},
    'genderMale': {'en': 'Male', 'mr': 'पुरुष'},
    'genderFemale': {'en': 'Female', 'mr': 'स्त्री'},
    'genderOther': {'en': 'Other', 'mr': 'इतर'},
    'medicalConditions': {'en': 'Allergies / Medical Conditions', 'mr': 'एलर्जी / वैद्यकीय स्थिती'},
    'medicalConditionsQuest': {'en': 'Do you have any allergies or medical conditions?', 'mr': 'आपल्याला कोणतीही एलर्जी किंवा वैद्यकीय स्थिती आहे का?'},
    'yes': {'en': 'Yes', 'mr': 'होय'},
    'no': {'en': 'No', 'mr': 'नाही'},
    'medicalDetailsPlaceholder': {'en': 'Please specify the conditions...', 'mr': 'कृपया परिस्थिती स्पष्ट करा...'},
    'dailyMeds': {'en': 'Daily Medications', 'mr': 'दैनंदिन औषधे'},
    'dailyMedsPlaceholder': {'en': 'List your medications', 'mr': 'आपल्या औषधांची यादी करा'},
    'emergencyContact': {'en': 'Emergency Contact', 'mr': 'आणीबाणीचा संपर्क'},
    'emergencyContactPlaceholder': {'en': 'Phone Number', 'mr': 'फोन नंबर'},
    'finishBtn': {'en': 'Finish', 'mr': 'पूर्ण करा'},

    // Join/Create Gate
    'joinOrCreateTitle': {'en': 'Join or Create Dindi', 'mr': 'दिंडीत सामील व्हा किंवा तयार करा'},
    'joinOrCreateSub': {'en': 'Connect with your group of fellow pilgrims.', 'mr': 'सहकारी वारकऱ्यांच्या आपल्या गटाशी कनेक्ट व्हा.'},
    'joinDindi': {'en': 'Join a Dindi', 'mr': 'दिंडीत सामील व्हा'},
    'joinDindiSub': {'en': 'Enter ID to connect with your group', 'mr': 'आपल्या गटाशी जोडण्यासाठी आयडी टाका'},
    'enterDindiIdPlaceholder': {'en': 'Enter 4-digit Dindi ID', 'mr': '४-अंकी दिंडी आयडी टाका'},
    'joinDindiBtn': {'en': 'Join Dindi', 'mr': 'दिंडीत सामील व्हा'},
    'createDindi': {'en': 'Create a New Dindi', 'mr': 'नवीन दिंडी तयार करा'},
    'createDindiSub': {'en': 'Start a new group and invite fellow Warkaris to join your journey.', 'mr': 'नवीन गट सुरू करा आणि सहकारी वारकऱ्यांना आपल्या यात्रेत सामील होण्यासाठी आमंत्रित करा.'},
    'startGroupBtn': {'en': 'Start a Group', 'mr': 'गट सुरू करा'},
    'orText': {'en': 'Or', 'mr': 'किंवा'},

    // Create Dindi Form
    'createDindiTitle': {'en': 'Create Your Dindi', 'mr': 'आपली दिंडी तयार करा'},
    'createDindiSubtitle': {'en': 'Form your walking group to stay connected and safe throughout the pilgrimage.', 'mr': 'यात्रेदरम्यान जोडलेले आणि सुरक्षित राहण्यासाठी आपला चालणारा गट तयार करा.'},
    'dindiName': {'en': 'Dindi Name', 'mr': 'दिंडीचे नाव'},
    'dindiNamePlaceholder': {'en': 'e.g., Mauli Dindi', 'mr': 'उदा., माउली दिंडी'},
    'maxGroupSize': {'en': 'Maximum Group Size', 'mr': 'कमाल गट आकार'},
    'maxGroupSizeSub': {'en': 'For safety, groups are limited to 2-10 members.', 'mr': 'सुरक्षिततेसाठी, गट २-१० सदस्यांपर्यंत मर्यादित आहेत.'},
    'maxGroupSizeHelper': {'en': 'Small groups stay together. 6–10 people works best.', 'mr': 'लहान गट एकत्र राहतात. ६–१० लोक सर्वोत्तम काम करतात.'},
    'journeyRoute': {'en': 'Journey Route', 'mr': 'प्रवास मार्ग'},
    'startPoint': {'en': 'Starting Point', 'mr': 'प्रारंभ बिंदू'},
    'selectStartPlaceholder': {'en': 'Select start location', 'mr': 'प्रारंभ ठिकाण निवडा'},
    'endPoint': {'en': 'Ending Point', 'mr': 'अंतिम बिंदू'},
    'createDindiBtn': {'en': 'Create & Get Dindi ID', 'mr': 'दिंडी तयार करा आणि आयडी मिळवा'},

    // Dindi ID Confirmation
    'dindiCreatedTitle': {'en': 'Dindi Created Successfully!', 'mr': 'दिंडी यशस्वीरित्या तयार झाली!'},
    'dindiCreatedSub': {'en': 'Your journey group is ready. Share this ID with your members so they can join your group.', 'mr': 'तुमचा प्रवास गट तयार आहे. तुमच्या सदस्यांना हा आयडी सामायिक करा जेणेकरून ते तुमच्या गटात सामील होऊ शकतील.'},
    'yourDindiId': {'en': 'Your Dindi ID', 'mr': 'तुमचा दिंडी आयडी'},
    'copiedToClipboard': {'en': 'ID Copied to clipboard', 'mr': 'आयडी क्लिपबोर्डवर कॉपी केला'},
    'nextAddMembers': {'en': 'Next: Add Members', 'mr': 'पुढे: सदस्य जोडा'},
    'goToDashboard': {'en': 'Go to Dashboard', 'mr': 'डॅशबोर्डवर जा'},

    // Join Dindi Confirmation
    'confirmDindiTitle': {'en': 'Confirm Dindi', 'mr': 'दिंडीची पुष्टी करा'},
    'isThisYourDindi': {'en': 'Is this the Dindi you want to join?', 'mr': 'आपण या दिंडीत सामील होऊ इच्छिता?'},
    'confirmJoinBtn': {'en': 'Confirm & Join', 'mr': 'पुष्टी करा आणि सामील व्हा'},
    'cancelWrongDindi': {'en': 'Cancel, Wrong Dindi', 'mr': 'रद्द करा, चुकीची दिंडी'},
    'leaderText': {'en': 'Leader', 'mr': 'प्रमुख'},
    'membersText': {'en': 'Members', 'mr': 'सदस्य'},
    'locationText': {'en': 'Location', 'mr': 'स्थान'},

    // Member Added Confirmation
    'memberAddedTitle': {'en': 'Member Added Successfully!', 'mr': 'सदस्य यशस्वीरित्या जोडला गेला!'},
    'memberAddedSub': {'en': 'The pilgrim has been registered to your group.', 'mr': 'यात्रेकरू आपल्या गटात नोंदणीकृत झाला आहे.'},
    'addAnotherMember': {'en': 'Add Another Member', 'mr': 'दुसरा सदस्य जोडा'},

    // Home Tab
    'dayText': {'en': 'Day {day} of 21', 'mr': 'दिवस {day}/२१'},
    'wariYatra': {'en': 'Wari Yatra', 'mr': 'वारी यात्रा'},
    'currentlyNear': {'en': 'Currently near', 'mr': 'सध्या जवळपास'},
    'nextHalt': {'en': 'Next halt', 'mr': 'पुढचा मुक्काम'},
    'quickActions': {'en': 'Quick Actions', 'mr': 'त्वरित कृती'},
    'actionRoute': {'en': 'Route & Facilities', 'mr': 'मार्ग आणि सोयी'},
    'actionLost': {'en': 'Lost & Found', 'mr': 'हरवले आणि सापडले'},
    'actionDindi': {'en': 'My Dindi', 'mr': 'माझी दिंडी'},
    'actionAlerts': {'en': 'Alerts', 'mr': 'सूचना'},
    'alertsCount': {'en': '{count} active', 'mr': '{count} सक्रिय'},
    'membersCount': {'en': '{count} nearby', 'mr': '{count} जवळपास'},
    'routeCount': {'en': '{count} nearby', 'mr': '{count} जवळपास'},
    'lostCount': {'en': '{count} open reports', 'mr': '{count} खुली अहवाल'},
    'warningBannerText': {'en': '{name} is outside the Dindi safety zone', 'mr': '{name} दिंडी सुरक्षा क्षेत्राच्या बाहेर आहे'},
    'warningBannerSub': {'en': 'Last known near {location}. Open My Dindi to see position.', 'mr': 'शेवटचे ठिकाण {location} जवळ. पाहण्यासाठी माझी दिंडी उघडा.'},

    // Map Tab
    'routeFacilities': {'en': 'Route & Facilities', 'mr': 'मार्ग आणि सोयी'},
    'youAreHere': {'en': 'You are here', 'mr': 'आपण येथे आहात'},
    'nearbyFacilities': {'en': 'Nearby Facilities', 'mr': 'जवळपासच्या सोयी'},
    'filterAll': {'en': 'All', 'mr': 'सर्व'},
    'filterWater': {'en': 'Water', 'mr': 'पाणी'},
    'filterToilet': {'en': 'Toilet', 'mr': 'शौचालय'},
    'filterMedical': {'en': 'Medical', 'mr': 'वैद्यकीय'},
    'filterPolice': {'en': 'Police', 'mr': 'पोलीस'},

    // SOS Tab
    'sosCenter': {'en': 'SOS Center', 'mr': 'आणीबाणी केंद्र'},
    'pressSos': {'en': 'PRESS SOS', 'mr': 'दाबा SOS'},
    'callDindiLeader': {'en': 'Call Dindi Leader', 'mr': 'दिंडी प्रमुखाला कॉल करा'},
    'callNearbyHelp': {'en': 'Call Nearby Help', 'mr': 'जवळपासच्या मदतीला कॉल करा'},
    'callNearbyHelpSub': {'en': 'Police / Medical', 'mr': 'पोलीस / वैद्यकीय'},
    'triggerForAnother': {'en': 'OR TRIGGER SOS FOR ANOTHER MEMBER', 'mr': 'किंवा दुसऱ्या सदस्यासाठी SOS सक्रिय करा'},
    'whoNeedsHelp': {'en': 'Who needs help?', 'mr': 'कोणाला मदतीची गरज आहे?'},
    'confirmSosTitle': {'en': 'Confirm SOS Trigger', 'mr': 'SOS सक्रियतेची पुष्टी करा'},
    'confirmSosBtn': {'en': 'Trigger Emergency SOS', 'mr': 'आणीबाणी SOS सक्रिय करा'},
    'emergencyActivated': {'en': 'Emergency Activated', 'mr': 'आणीबाणी सक्रिय झाली'},
    'helpIsOnWay': {'en': 'Help is on the way. Stay calm.', 'mr': 'मदत येत आहे. शांत रहा.'},
    
    // Dindi Tab
    'dindiTitle': {'en': 'My Dindi', 'mr': 'माझी दिंडी'},
    'membersHeader': {'en': '{current} / {max} Members', 'mr': '{current} / {max} सदस्य'},
    'leaveDindi': {'en': 'Leave Dindi', 'mr': 'दिंडी सोडा'},
    
    // Lost & Found Tab
    'lostFoundTitle': {'en': 'Lost & Found', 'mr': 'हरवले आणि सापडले'},
    'latestReports': {'en': 'Latest reports', 'mr': 'नवीनतम अहवाल'},
    'reportLostItem': {'en': 'Report Lost Item', 'mr': 'हरवलेली वस्तू नोंदवा'},
    'reportFoundItem': {'en': 'Report Found Item', 'mr': 'सापडलेली वस्तू नोंदवा'},
    'reportLostPerson': {'en': 'Report Lost Person', 'mr': 'हरवलेली व्यक्ती नोंदवा'},
    'matchCandidates': {'en': 'Match Candidates', 'mr': 'जुळणारे उमेदवार'},
    'contactDetails': {'en': 'Contact Details', 'mr': 'संपर्क तपशील'},
    'confirmMatch': {'en': 'Confirm Match', 'mr': 'सामन्याची पुष्टी करा'},
    'rejectMatch': {'en': 'Reject Match', 'mr': 'सामना नाकारा'},
  };
}
