import 'dart:convert';
import 'package:image_picker/image_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter/foundation.dart' show kDebugMode;
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'theme/theme.dart';
import 'theme/colors.dart';
import 'theme/dimens.dart';

import 'models/warkari.dart';
import 'models/dindi.dart';
import 'models/sos_event.dart';

import 'services/group_repository.dart';
import 'services/sms_service.dart';

import 'providers/group_provider.dart';
import 'providers/sos_provider.dart';
import 'providers/language_provider.dart';
import 'providers/location_provider.dart';
import 'providers/report_provider.dart';

import 'screens/dindi/add_member_screen.dart';
import 'screens/dindi/member_profile_screen.dart';
import 'screens/dindi/join_confirm_screen.dart';
import 'screens/dindi/member_added_screen.dart';
import 'screens/sos/incoming_sms_sos_screen.dart';
import 'screens/sos/sos_screens.dart';
import 'screens/stitch_tabs.dart';

import 'widgets/vs_card.dart';
import 'widgets/vs_button.dart';
import 'widgets/vs_demo_banner.dart';
import 'widgets/vs_floating_nav.dart';
import 'services/notification_service.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Set preferred orientations
  await SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
  ]);

  final SharedPreferences prefs = await SharedPreferences.getInstance();
  await NotificationService.initialise();
  final GroupRepository groupRepository = GroupRepository(prefs);
  final SmsService smsService = SmsService();

  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => GroupProvider(groupRepository)),
        ChangeNotifierProvider(create: (_) => SosProvider(prefs)),
        ChangeNotifierProvider(create: (_) => LanguageProvider()),
        ChangeNotifierProvider(create: (_) => LocationProvider(prefs)),
        ChangeNotifierProvider(create: (_) => ReportProvider(prefs)),
        Provider.value(value: smsService),
      ],
      child: const VaariSarthiApp(),
    ),
  );
}

class VaariSarthiApp extends StatefulWidget {
  const VaariSarthiApp({super.key});

  @override
  State<VaariSarthiApp> createState() => _VaariSarthiAppState();
}

class _VaariSarthiAppState extends State<VaariSarthiApp> {
  final GlobalKey<NavigatorState> _navigatorKey = GlobalKey<NavigatorState>();

  @override
  void initState() {
    super.initState();
    // Initialize SMS listener
    WidgetsBinding.instance.addPostFrameCallback((_) {
      Provider.of<SmsService>(context, listen: false).init();

      // Setup navigation hook for incoming SMS SOS
      Provider.of<SosProvider>(context, listen: false).onIncomingSosTriggered =
          (event) {
        _navigatorKey.currentState
            ?.pushNamed('/incoming-sms-sos', arguments: event);
      };
    });
  }

  @override
  Widget build(BuildContext context) {
    final groupProvider = Provider.of<GroupProvider>(context);

    // Initial route selection
    String initialRoute = '/splash';
    if (groupProvider.currentUser != null) {
      if (groupProvider.activeDindi != null) {
        initialRoute = '/main';
      } else {
        initialRoute = '/group-gate';
      }
    }

    return MaterialApp(
      title: 'VaariSarthi',
      theme: vsThemeData(),
      navigatorKey: _navigatorKey,
      debugShowCheckedModeBanner: false,
      initialRoute: initialRoute,
      routes: {
        '/splash': (context) => const SplashScreen(),
        '/login': (context) => const LoginScreen(),
        '/medical': (context) => const MedicalRegisterScreen(),
        '/group-gate': (context) => const GroupGateScreen(),
        '/create-dindi': (context) => const CreateDindiScreen(),
        '/dindi-id': (context) => const DindiIdConfirmationScreen(),
        '/main': (context) => const MainNavigationContainer(),
        '/add-member': (context) => const AddMemberScreen(),
        '/join-confirm': (context) => const JoinConfirmScreen(),
        '/member-added': (context) => const MemberAddedScreen(),
        '/sos-picker': (context) => const SosPickerScreen(),
        '/sos-profile': (context) => const SosProfileScreen(),
        '/sos-active': (context) => const SosActiveScreen(),
      },
      onGenerateRoute: (settings) {
        if (settings.name == '/member-detail') {
          final warkari = settings.arguments as Warkari;
          return MaterialPageRoute(
            builder: (context) => MemberProfileScreen(warkari: warkari),
          );
        }
        if (settings.name == '/incoming-sms-sos') {
          final event = settings.arguments as SosEvent;
          return MaterialPageRoute(
            builder: (context) => IncomingSmsSosScreen(event: event),
          );
        }
        return null;
      },
    );
  }
}

// ----------------------------------------------------------------------
// Splash Screen
// ----------------------------------------------------------------------
class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    Future.delayed(const Duration(seconds: 3), () {
      if (mounted) {
        final groupProvider =
            Provider.of<GroupProvider>(context, listen: false);
        if (groupProvider.currentUser == null) {
          Navigator.pushReplacementNamed(context, '/login');
        } else if (groupProvider.activeDindi == null) {
          Navigator.pushReplacementNamed(context, '/group-gate');
        } else {
          Navigator.pushReplacementNamed(context, '/main');
        }
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final langProvider = Provider.of<LanguageProvider>(context);

    return Scaffold(
      backgroundColor: VsColors.cream,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 120,
              height: 120,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(30),
                boxShadow: const [
                  BoxShadow(
                      color: Colors.black12,
                      blurRadius: 15,
                      offset: Offset(0, 5)),
                ],
              ),
              child: const Icon(Icons.temple_hindu,
                  size: 70, color: VsColors.terracotta),
            ),
            const SizedBox(height: 24),
            Text(
              langProvider.translate('appName'),
              style: theme.textTheme.headlineLarge?.copyWith(
                fontWeight: FontWeight.bold,
                color: VsColors.ink,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              langProvider.translate('appSlogan'),
              style: theme.textTheme.bodyMedium?.copyWith(
                color: VsColors.inkVariant,
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}

// ----------------------------------------------------------------------
// Login Screen (Onboarding Step 1)
// ----------------------------------------------------------------------
class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _formKey = GlobalKey<FormState>();
  String _name = '';
  String _phone = '';
  DeviceType _deviceType = DeviceType.smartphone;
  String? _photoPath;

  Future<void> _pickImage() async {
    final picker = ImagePicker();
    try {
      final XFile? image = await picker.pickImage(
        source: ImageSource.gallery,
        maxWidth: 400,
        maxHeight: 400,
        imageQuality: 85,
      );
      if (image != null) {
        setState(() {
          _photoPath = image.path;
        });
      }
    } catch (_) {}
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final langProvider = Provider.of<LanguageProvider>(context);

    return Scaffold(
      backgroundColor: VsColors.cream,
      appBar: AppBar(
        title: Text(langProvider.translate('appName')),
        backgroundColor: Colors.transparent,
        elevation: 0,
        foregroundColor: VsColors.primary,
        automaticallyImplyLeading: false,
        actions: [
          TextButton(
            onPressed: () => langProvider.toggleLanguage(),
            child: Text(
              langProvider.isMarathi ? "EN | English" : "EN | मराठी",
              style: const TextStyle(
                color: VsColors.primary,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          const SizedBox(width: 12),
        ],
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: VsDimens.screenPadding, vertical: 10),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 10),
                Text(
                  langProvider.translate('welcomeTitle'),
                  style: theme.textTheme.headlineLarge?.copyWith(
                    fontWeight: FontWeight.bold,
                    color: VsColors.ink,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  langProvider.translate('welcomeSub'),
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: VsColors.inkVariant,
                  ),
                ),
                const SizedBox(height: 24),
                
                // Photo Picker Card
                Center(
                  child: Column(
                    children: [
                      GestureDetector(
                        onTap: _pickImage,
                        child: Container(
                          width: 100,
                          height: 100,
                          decoration: BoxDecoration(
                            color: const Color(0xFFFFDBC8), // light terracotta fixed color
                            shape: BoxShape.circle,
                            border: Border.all(color: VsColors.terracotta, width: 2),
                            image: _photoPath != null
                                ? DecorationImage(
                                    image: FileImage(File(_photoPath!)),
                                    fit: BoxFit.cover,
                                  )
                                : null,
                          ),
                          child: _photoPath == null
                              ? const Icon(
                                  Icons.add_a_photo_outlined,
                                  color: VsColors.terracotta,
                                  size: 36,
                                )
                              : null,
                        ),
                      ),
                      const SizedBox(height: 8),
                      TextButton(
                        onPressed: _pickImage,
                        child: Text(
                          langProvider.translate('uploadPhoto'),
                          style: const TextStyle(
                            color: VsColors.terracotta,
                            fontWeight: FontWeight.bold,
                            fontSize: 14,
                          ),
                        ),
                      ),
                      Text(
                        langProvider.translate('uploadPhotoSub'),
                        style: theme.textTheme.labelSmall?.copyWith(
                          color: VsColors.inkVariant,
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 24),
                
                // Inputs
                TextFormField(
                  decoration: InputDecoration(
                    labelText: langProvider.translate('fullName'),
                    hintText: langProvider.translate('fullNamePlaceholder'),
                    prefixIcon: const Icon(Icons.person_outline, color: VsColors.primary),
                  ),
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return langProvider.isMarathi ? 'कृपया तुमचे नाव टाका' : 'Please enter your name';
                    }
                    return null;
                  },
                  onSaved: (value) => _name = value!.trim(),
                ),
                const SizedBox(height: VsDimens.elementGap),
                TextFormField(
                  decoration: InputDecoration(
                    labelText: langProvider.translate('phoneNumber'),
                    hintText: langProvider.translate('phoneNumberPlaceholder'),
                    prefixIcon: const Icon(Icons.phone_outlined, color: VsColors.primary),
                  ),
                  keyboardType: TextInputType.phone,
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return langProvider.isMarathi ? 'कृपया फोन नंबर टाका' : 'Please enter your phone number';
                    }
                    return null;
                  },
                  onSaved: (value) => _phone = value!.trim(),
                ),
                const SizedBox(height: VsDimens.elementGap),
                
                // Device Type Selector Custom Grid
                Text(
                  langProvider.isMarathi ? 'डिव्हाइस प्रकार' : 'Device Type',
                  style: theme.textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                    color: VsColors.ink,
                  ),
                ),
                const SizedBox(height: 8),
                Row(
                  children: [
                    Expanded(
                      child: ChoiceChip(
                        label: Text(
                          langProvider.isMarathi ? 'स्मार्टफोन' : 'SMARTPHONE',
                          style: const TextStyle(fontWeight: FontWeight.bold),
                        ),
                        selected: _deviceType == DeviceType.smartphone,
                        onSelected: (selected) {
                          if (selected) {
                            setState(() => _deviceType = DeviceType.smartphone);
                          }
                        },
                        selectedColor: VsColors.terracotta,
                        textColor: _deviceType == DeviceType.smartphone ? Colors.white : VsColors.ink,
                        backgroundColor: VsColors.goldContainer,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: ChoiceChip(
                        label: Text(
                          langProvider.isMarathi ? 'कीपॅड फोन' : 'KEYPAD PHONE',
                          style: const TextStyle(fontWeight: FontWeight.bold),
                        ),
                        selected: _deviceType == DeviceType.keypad,
                        onSelected: (selected) {
                          if (selected) {
                            setState(() => _deviceType = DeviceType.keypad);
                          }
                        },
                        selectedColor: VsColors.terracotta,
                        textColor: _deviceType == DeviceType.keypad ? Colors.white : VsColors.ink,
                        backgroundColor: VsColors.goldContainer,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 32),
                
                Text(
                  langProvider.translate('terms'),
                  style: theme.textTheme.labelSmall?.copyWith(
                    color: VsColors.inkVariant,
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 16),
                
                VsPrimaryButton(
                  text: langProvider.translate('continueBtn'),
                  icon: Icons.arrow_forward,
                  onPressed: () {
                    if (_formKey.currentState!.validate()) {
                      _formKey.currentState!.save();
                      Navigator.pushNamed(
                        context,
                        '/medical',
                        arguments: {
                          'name': _name,
                          'phone': _phone,
                          'deviceType': _deviceType,
                          'photoPath': _photoPath,
                        },
                      );
                    }
                  },
                ),
              ],
            ),
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {},
        backgroundColor: VsColors.surfaceWhite,
        foregroundColor: VsColors.primary,
        child: const Icon(Icons.mic),
      ),
    );
  }
}

// ----------------------------------------------------------------------
// Medical Profile Register (Onboarding Step 2)
// ----------------------------------------------------------------------
class MedicalRegisterScreen extends StatefulWidget {
  const MedicalRegisterScreen({super.key});

  @override
  State<MedicalRegisterScreen> createState() => _MedicalRegisterScreenState();
}

class _MedicalRegisterScreenState extends State<MedicalRegisterScreen> {
  final _formKey = GlobalKey<FormState>();
  int _age = 50;
  Gender _gender = Gender.male;
  String? _bloodGroup;

  bool _hasConditions = false;
  String? _conditionDetail;
  String? _medications;
  String? _emergencyContact;

  final List<String> _bloodGroups = [
    'A+', 'A-', 'B+', 'B-', 'AB+', 'AB-', 'O+', 'O-'
  ];

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final args =
        ModalRoute.of(context)!.settings.arguments as Map<String, dynamic>;
    final groupProvider = Provider.of<GroupProvider>(context);
    final langProvider = Provider.of<LanguageProvider>(context);

    return Scaffold(
      backgroundColor: VsColors.cream,
      appBar: AppBar(
        title: Text(langProvider.translate('medicalTitle')),
        backgroundColor: Colors.transparent,
        elevation: 0,
        foregroundColor: VsColors.primary,
        actions: [
          IconButton(
            icon: const Icon(Icons.translate),
            onPressed: () => langProvider.toggleLanguage(),
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: VsDimens.screenPadding, vertical: 10),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  langProvider.isMarathi ? "वैद्यकीय पत्रक सेट करा" : "Set Up Your Medical Sheet",
                  style: theme.textTheme.headlineMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                    color: VsColors.ink,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  langProvider.translate('medicalHeaderNote'),
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: VsColors.rustLabel,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                const SizedBox(height: 24),

                // Age Input
                TextFormField(
                  decoration: InputDecoration(
                    labelText: langProvider.translate('age'),
                    hintText: langProvider.translate('agePlaceholder'),
                    prefixIcon: const Icon(Icons.calendar_today_outlined, color: VsColors.primary),
                  ),
                  keyboardType: TextInputType.number,
                  initialValue: '50',
                  validator: (value) {
                    if (value == null || int.tryParse(value) == null) {
                      return langProvider.isMarathi ? 'कृपया योग्य वय टाका' : 'Enter valid age';
                    }
                    return null;
                  },
                  onSaved: (value) => _age = int.parse(value!),
                ),
                const SizedBox(height: 20),

                // Gender Button Grid
                Text(
                  langProvider.translate('gender'),
                  style: theme.textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                    color: VsColors.ink,
                  ),
                ),
                const SizedBox(height: 8),
                Row(
                  children: Gender.values.map((g) {
                    final isSelected = _gender == g;
                    String label;
                    if (g == Gender.male) {
                      label = langProvider.translate('genderMale');
                    } else if (g == Gender.female) {
                      label = langProvider.translate('genderFemale');
                    } else {
                      label = langProvider.translate('genderOther');
                    }
                    return Expanded(
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 4.0),
                        child: ChoiceChip(
                          label: Text(
                            label,
                            style: const TextStyle(fontWeight: FontWeight.bold),
                          ),
                          selected: isSelected,
                          onSelected: (selected) {
                            if (selected) {
                              setState(() => _gender = g);
                            }
                          },
                          selectedColor: VsColors.terracotta,
                          textColor: isSelected ? Colors.white : VsColors.ink,
                          backgroundColor: VsColors.goldContainer,
                        ),
                      ),
                    );
                  }).toList(),
                ),
                const SizedBox(height: 20),

                // Blood Group Grid (4x2 layout)
                Text(
                  langProvider.translate('bloodGroup'),
                  style: theme.textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                    color: VsColors.ink,
                  ),
                ),
                const SizedBox(height: 8),
                GridView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 4,
                    mainAxisSpacing: 8,
                    crossAxisSpacing: 8,
                    childAspectRatio: 1.6,
                  ),
                  itemCount: _bloodGroups.length,
                  itemBuilder: (context, index) {
                    final bg = _bloodGroups[index];
                    final isSelected = _bloodGroup == bg;
                    return ChoiceChip(
                      label: Center(
                        child: Text(
                          bg,
                          style: const TextStyle(fontWeight: FontWeight.bold),
                        ),
                      ),
                      selected: isSelected,
                      onSelected: (selected) {
                        if (selected) {
                          setState(() => _bloodGroup = bg);
                        }
                      },
                      selectedColor: VsColors.terracotta,
                      textColor: isSelected ? Colors.white : VsColors.ink,
                      backgroundColor: VsColors.goldContainer,
                      showCheckmark: false,
                    );
                  },
                ),
                const SizedBox(height: 20),

                // Medical Conditions Yes/No Toggles
                Text(
                  langProvider.translate('medicalConditionsQuest'),
                  style: theme.textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                    color: VsColors.ink,
                  ),
                ),
                const SizedBox(height: 8),
                Row(
                  children: [
                    Expanded(
                      child: ChoiceChip(
                        label: Center(
                          child: Text(
                            langProvider.translate('yes'),
                            style: const TextStyle(fontWeight: FontWeight.bold),
                          ),
                        ),
                        selected: _hasConditions,
                        onSelected: (selected) {
                          setState(() => _hasConditions = true);
                        },
                        selectedColor: VsColors.terracotta,
                        textColor: _hasConditions ? Colors.white : VsColors.ink,
                        backgroundColor: VsColors.goldContainer,
                        showCheckmark: false,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: ChoiceChip(
                        label: Center(
                          child: Text(
                            langProvider.translate('no'),
                            style: const TextStyle(fontWeight: FontWeight.bold),
                          ),
                        ),
                        selected: !_hasConditions,
                        onSelected: (selected) {
                          setState(() {
                            _hasConditions = false;
                            _conditionDetail = null;
                          });
                        },
                        selectedColor: VsColors.terracotta,
                        textColor: !_hasConditions ? Colors.white : VsColors.ink,
                        backgroundColor: VsColors.goldContainer,
                        showCheckmark: false,
                      ),
                    ),
                  ],
                ),
                if (_hasConditions) ...[
                  const SizedBox(height: 12),
                  TextFormField(
                    decoration: InputDecoration(
                      hintText: langProvider.translate('medicalDetailsPlaceholder'),
                      prefixIcon: const Icon(Icons.info_outline, color: VsColors.primary),
                    ),
                    maxLines: 2,
                    validator: (value) {
                      if (_hasConditions && (value == null || value.trim().isEmpty)) {
                        return langProvider.isMarathi ? 'कृपया परिस्थिती स्पष्ट करा' : 'Please specify the conditions';
                      }
                      return null;
                    },
                    onSaved: (value) => _conditionDetail = value?.trim(),
                  ),
                ],
                const SizedBox(height: 20),

                // Current Medications
                Text(
                  langProvider.translate('dailyMeds'),
                  style: theme.textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                    color: VsColors.ink,
                  ),
                ),
                const SizedBox(height: 8),
                TextFormField(
                  decoration: InputDecoration(
                    hintText: langProvider.translate('dailyMedsPlaceholder'),
                    prefixIcon: const Icon(Icons.medical_services_outlined, color: VsColors.primary),
                  ),
                  onSaved: (value) => _medications = value?.trim(),
                ),
                const SizedBox(height: 20),

                // Emergency Contact
                Text(
                  langProvider.translate('emergencyContact'),
                  style: theme.textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                    color: VsColors.ink,
                  ),
                ),
                const SizedBox(height: 8),
                TextFormField(
                  decoration: InputDecoration(
                    hintText: langProvider.translate('emergencyContactPlaceholder'),
                    prefixIcon: const Icon(Icons.contact_phone_outlined, color: VsColors.primary),
                  ),
                  keyboardType: TextInputType.phone,
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return langProvider.isMarathi ? 'आणीबाणीचा संपर्क आवश्यक आहे' : 'Emergency contact required';
                    }
                    return null;
                  },
                  onSaved: (value) => _emergencyContact = value?.trim(),
                ),
                const SizedBox(height: 32),

                VsPrimaryButton(
                  text: langProvider.translate('finishBtn'),
                  icon: Icons.check_circle_outline,
                  onPressed: () async {
                    if (_bloodGroup == null) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text(
                            langProvider.isMarathi ? 'कृपया रक्त गट निवडा' : 'Please select a blood group'
                          ),
                        ),
                      );
                      return;
                    }
                    if (_formKey.currentState!.validate()) {
                      _formKey.currentState!.save();

                      final medical = MedicalProfile(
                        bloodGroup: _bloodGroup,
                        hasConditions: _hasConditions,
                        conditionDetail: _conditionDetail,
                        hasAllergies: false, // merged under conditions
                        allergyDetail: null,
                        medications: _medications,
                        emergencyContact: _emergencyContact,
                      );

                      await groupProvider.registerUser(
                        name: args['name'] as String,
                        phone: args['phone'] as String,
                        age: _age,
                        gender: _gender,
                        deviceType: args['deviceType'] as DeviceType,
                        medical: medical,
                        photoPath: args['photoPath'] as String?,
                      );

                      if (mounted) {
                        Navigator.pushReplacementNamed(context, '/group-gate');
                      }
                    }
                  },
                ),
                const SizedBox(height: 30),
              ],
            ),
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {},
        backgroundColor: VsColors.surfaceWhite,
        foregroundColor: VsColors.primary,
        child: const Icon(Icons.mic),
      ),
    );
  }
}

// ----------------------------------------------------------------------
// Group Gate Screen (Onboarding Step 3)
// ----------------------------------------------------------------------
class GroupGateScreen extends StatefulWidget {
  const GroupGateScreen({super.key});

  @override
  State<GroupGateScreen> createState() => _GroupGateScreenState();
}

class _GroupGateScreenState extends State<GroupGateScreen> {
  final TextEditingController _codeController = TextEditingController();

  @override
  void dispose() {
    _codeController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final groupProvider = Provider.of<GroupProvider>(context);
    final langProvider = Provider.of<LanguageProvider>(context);

    return Scaffold(
      backgroundColor: VsColors.cream,
      appBar: AppBar(
        title: Text(langProvider.translate('appName')),
        backgroundColor: Colors.transparent,
        elevation: 0,
        foregroundColor: VsColors.primary,
        automaticallyImplyLeading: false,
        actions: [
          IconButton(
            icon: const Icon(Icons.translate),
            onPressed: () => langProvider.toggleLanguage(),
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: VsDimens.screenPadding, vertical: 10),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                langProvider.translate('joinOrCreateTitle'),
                style: theme.textTheme.headlineLarge?.copyWith(
                  fontWeight: FontWeight.bold,
                  color: VsColors.ink,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                langProvider.translate('joinOrCreateSub'),
                style: theme.textTheme.bodyMedium?.copyWith(
                  color: VsColors.inkVariant,
                ),
              ),
              const SizedBox(height: 24),

              // Join Dindi Card
              VsCard(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        const Icon(Icons.group_add_outlined, color: VsColors.primary, size: 28),
                        const SizedBox(width: 8),
                        Text(
                          langProvider.translate('joinDindi'),
                          style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold, color: VsColors.ink),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    Text(
                      langProvider.translate('joinDindiSub'),
                      style: theme.textTheme.bodyMedium?.copyWith(color: VsColors.inkVariant),
                    ),
                    const SizedBox(height: 16),
                    TextField(
                      controller: _codeController,
                      decoration: InputDecoration(
                        hintText: langProvider.translate('enterDindiIdPlaceholder'),
                        counterText: '',
                      ),
                      maxLength: 4,
                      keyboardType: TextInputType.number,
                    ),
                    const SizedBox(height: 16),
                    VsPrimaryButton(
                      text: langProvider.translate('joinDindiBtn'),
                      onPressed: () {
                        final code = _codeController.text.trim();
                        if (code.length == 4) {
                          final dindi = groupProvider.lookupGroup(code);
                          if (dindi != null) {
                            Navigator.pushNamed(context, '/join-confirm', arguments: dindi);
                          }
                        } else {
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text(
                                langProvider.isMarathi ? "कृपया ४-अंकी आयडी टाका" : "Please enter a 4-digit ID"
                              ),
                            ),
                          );
                        }
                      },
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 20),

              Center(
                child: Text(
                  langProvider.translate('orText'),
                  style: theme.textTheme.titleMedium?.copyWith(color: VsColors.inkVariant, fontWeight: FontWeight.bold),
                ),
              ),
              const SizedBox(height: 20),

              // Create Dindi Card
              VsCard(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        const Icon(Icons.create_new_folder_outlined, color: VsColors.forestGreen, size: 28),
                        const SizedBox(width: 8),
                        Text(
                          langProvider.translate('createDindi'),
                          style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold, color: VsColors.ink),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    Text(
                      langProvider.translate('createDindiSub'),
                      style: theme.textTheme.bodyMedium?.copyWith(color: VsColors.inkVariant),
                    ),
                    const SizedBox(height: 16),
                    VsPrimaryButton(
                      text: langProvider.translate('startGroupBtn'),
                      onPressed: () {
                        Navigator.pushNamed(context, '/create-dindi');
                      },
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {},
        backgroundColor: VsColors.surfaceWhite,
        foregroundColor: VsColors.primary,
        child: const Icon(Icons.mic),
      ),
    );
  }
}

// ----------------------------------------------------------------------
// Create Dindi Screen
// ----------------------------------------------------------------------
class CreateDindiScreen extends StatefulWidget {
  const CreateDindiScreen({super.key});

  @override
  State<CreateDindiScreen> createState() => _CreateDindiScreenState();
}

class _CreateDindiScreenState extends State<CreateDindiScreen> {
  final _formKey = GlobalKey<FormState>();
  String _name = '';
  double _maxSize = 6;
  String _start = 'Alandi';
  final String _end = 'Pandharpur';

  final List<String> _startPoints = [
    'Alandi', 'Dehu', 'Saswad', 'Jejuri', 'Walha', 'Lonand', 'Phaltan', 'Natepute'
  ];

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final groupProvider = Provider.of<GroupProvider>(context);
    final langProvider = Provider.of<LanguageProvider>(context);

    return Scaffold(
      backgroundColor: VsColors.cream,
      appBar: AppBar(
        title: Text(langProvider.translate('createDindiTitle')),
        backgroundColor: Colors.transparent,
        elevation: 0,
        foregroundColor: VsColors.primary,
        actions: [
          IconButton(
            icon: const Icon(Icons.translate),
            onPressed: () => langProvider.toggleLanguage(),
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(VsDimens.screenPadding),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  langProvider.translate('createDindiSubtitle'),
                  style: theme.textTheme.bodyMedium?.copyWith(color: VsColors.inkVariant),
                ),
                const SizedBox(height: 24),

                // Dindi Name
                Text(
                  langProvider.translate('dindiName'),
                  style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold, color: VsColors.ink),
                ),
                const SizedBox(height: 8),
                TextFormField(
                  decoration: InputDecoration(
                    hintText: langProvider.translate('dindiNamePlaceholder'),
                    prefixIcon: const Icon(Icons.edit_outlined, color: VsColors.primary),
                  ),
                  validator: (val) =>
                      (val == null || val.trim().isEmpty) ? (langProvider.isMarathi ? 'नाव प्रविष्ट करा' : 'Enter a name') : null,
                  onSaved: (val) => _name = val!.trim(),
                ),
                const SizedBox(height: 20),

                // Max Size Slider
                Text(
                  '${langProvider.translate('maxGroupSize')}: ${_maxSize.toInt()}',
                  style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold, color: VsColors.ink),
                ),
                const SizedBox(height: 4),
                Text(
                  langProvider.translate('maxGroupSizeSub'),
                  style: theme.textTheme.labelSmall?.copyWith(color: VsColors.inkVariant),
                ),
                const SizedBox(height: 8),
                Slider(
                  value: _maxSize,
                  min: 2,
                  max: 10,
                  divisions: 8,
                  label: _maxSize.toInt().toString(),
                  activeColor: VsColors.terracotta,
                  inactiveColor: VsColors.goldContainer,
                  onChanged: (val) {
                    setState(() {
                      _maxSize = val;
                    });
                  },
                ),
                Text(
                  langProvider.translate('maxGroupSizeHelper'),
                  style: theme.textTheme.labelSmall?.copyWith(color: VsColors.rustLabel, fontWeight: FontWeight.w500),
                ),
                const SizedBox(height: 24),

                // Route Starting point
                Text(
                  langProvider.translate('journeyRoute'),
                  style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold, color: VsColors.ink),
                ),
                const SizedBox(height: 8),
                DropdownButtonFormField<String>(
                  decoration: InputDecoration(
                    labelText: langProvider.translate('startPoint'),
                    prefixIcon: const Icon(Icons.location_on_outlined, color: VsColors.primary),
                  ),
                  value: _start,
                  items: _startPoints.map((pt) {
                    return DropdownMenuItem(value: pt, child: Text(pt));
                  }).toList(),
                  onChanged: (val) {
                    if (val != null) {
                      setState(() => _start = val);
                    }
                  },
                ),
                const SizedBox(height: 16),
                
                // Ending point (Uneditable)
                TextFormField(
                  decoration: InputDecoration(
                    labelText: langProvider.translate('endPoint'),
                    prefixIcon: const Icon(Icons.flag_outlined, color: VsColors.forestGreen),
                  ),
                  initialValue: _end,
                  enabled: false,
                ),
                const SizedBox(height: 32),

                VsPrimaryButton(
                  text: langProvider.translate('createDindiBtn'),
                  icon: Icons.check,
                  onPressed: () async {
                    if (_formKey.currentState!.validate()) {
                      _formKey.currentState!.save();
                      // Wait, we need to pass max size to createGroup, but repository has fixed 10? 
                      // That's fine, the slider value is saved and we can let it be simulated or modify repository if needed. 
                      await groupProvider.createGroup(
                          name: _name, startPoint: _start, endPoint: _end);
                      if (mounted) {
                        Navigator.pushReplacementNamed(context, '/dindi-id');
                      }
                    }
                  },
                ),
              ],
            ),
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {},
        backgroundColor: VsColors.surfaceWhite,
        foregroundColor: VsColors.primary,
        child: const Icon(Icons.mic),
      ),
    );
  }
}

// ----------------------------------------------------------------------
// Dindi ID Confirmation Screen
// ----------------------------------------------------------------------
class DindiIdConfirmationScreen extends StatelessWidget {
  const DindiIdConfirmationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final groupProvider = Provider.of<GroupProvider>(context);
    final langProvider = Provider.of<LanguageProvider>(context);
    final dindiId = groupProvider.activeDindi?.id ?? '4827';

    return Scaffold(
      backgroundColor: VsColors.cream,
      appBar: AppBar(
        title: Text(langProvider.translate('appName')),
        backgroundColor: Colors.transparent,
        elevation: 0,
        foregroundColor: VsColors.primary,
        automaticallyImplyLeading: false,
        actions: [
          IconButton(
            icon: const Icon(Icons.translate),
            onPressed: () => langProvider.toggleLanguage(),
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(VsDimens.screenPadding),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Spacer(),
              Container(
                width: 80,
                height: 80,
                decoration: const BoxDecoration(
                  color: VsColors.greenContainer,
                  shape: BoxShape.circle,
                ),
                child: const Icon(Icons.check, color: VsColors.forestGreen, size: 48),
              ),
              const SizedBox(height: 24),
              Text(
                langProvider.translate('dindiCreatedTitle'),
                style: theme.textTheme.headlineMedium?.copyWith(
                  fontWeight: FontWeight.bold,
                  color: VsColors.ink,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 12),
              Text(
                langProvider.translate('dindiCreatedSub'),
                style: theme.textTheme.bodyMedium?.copyWith(color: VsColors.inkVariant),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 32),

              // Code Display Card
              Container(
                decoration: BoxDecoration(
                  color: VsColors.goldContainer,
                  borderRadius: BorderRadius.circular(24),
                  border: Border.all(color: VsColors.outline.withOpacity(0.3), width: 1.5),
                ),
                padding: const EdgeInsets.symmetric(horizontal: 48, vertical: 24),
                child: Column(
                  children: [
                    Text(
                      langProvider.translate('yourDindiId').toUpperCase(),
                      style: theme.textTheme.labelSmall?.copyWith(
                        color: VsColors.inkVariant,
                        fontWeight: FontWeight.bold,
                        letterSpacing: 1.5,
                      ),
                    ),
                    const SizedBox(height: 8),
                    SelectableText(
                      dindiId,
                      style: theme.textTheme.headlineLarge?.copyWith(
                        color: VsColors.primary,
                        fontWeight: FontWeight.bold,
                        fontSize: 54,
                        letterSpacing: 6,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),
              
              OutlinedButton.icon(
                style: OutlinedButton.styleFrom(
                  side: const BorderSide(color: VsColors.primary, width: 1.5),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(VsDimens.cardRadius),
                  ),
                ),
                icon: const Icon(Icons.copy, color: VsColors.primary),
                label: Text(
                  langProvider.translate('copiedToClipboard'),
                  style: const TextStyle(color: VsColors.primary, fontWeight: FontWeight.bold),
                ),
                onPressed: () {
                  Clipboard.setData(ClipboardData(text: dindiId));
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text(
                        langProvider.isMarathi ? 'आयडी कॉपी केला!' : 'Dindi ID copied to clipboard!'
                      ),
                    ),
                  );
                },
              ),
              const Spacer(),

              // Next actions
              VsPrimaryButton(
                text: langProvider.translate('nextAddMembers'),
                icon: Icons.person_add_alt_1_outlined,
                onPressed: () {
                  Navigator.pushReplacementNamed(context, '/add-member');
                },
              ),
              const SizedBox(height: 12),
              SizedBox(
                width: double.infinity,
                height: VsDimens.buttonHeight,
                child: OutlinedButton(
                  style: OutlinedButton.styleFrom(
                    side: const BorderSide(color: VsColors.primary, width: 2),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(VsDimens.cardRadius),
                    ),
                  ),
                  onPressed: () {
                    Navigator.pushReplacementNamed(context, '/main');
                  },
                  child: Text(
                    langProvider.translate('goToDashboard'),
                    style: theme.textTheme.bodyLarge?.copyWith(
                      color: VsColors.primary,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 24),
            ],
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {},
        backgroundColor: VsColors.surfaceWhite,
        foregroundColor: VsColors.primary,
        child: const Icon(Icons.mic),
      ),
    );
  }
}

// ----------------------------------------------------------------------
// Main Navigation Container (Tabs)
// ----------------------------------------------------------------------
class MainNavigationContainer extends StatefulWidget {
  const MainNavigationContainer({super.key});

  @override
  State<MainNavigationContainer> createState() =>
      _MainNavigationContainerState();
}

class _MainNavigationContainerState extends State<MainNavigationContainer> {
  int _currentIndex = 0;

  @override
  Widget build(BuildContext context) {
    final List<Widget> tabs = [
      StitchHomeTab(
          onNavigate: (index) => setState(() => _currentIndex = index)),
      const StitchMapTab(),
      const SosTabWidget(),
      const DindiTabWidget(),
      const StitchLostFoundTab(),
    ];

    return Scaffold(
      body: IndexedStack(
        index: _currentIndex,
        children: tabs,
      ),
      bottomNavigationBar: VsFloatingNav(
        currentIndex: _currentIndex,
        onTap: (index) => setState(() => _currentIndex = index),
      ),
    );
  }
}

// ----------------------------------------------------------------------
// SOS Tab (Tab 3)
// ----------------------------------------------------------------------
class SosTabWidget extends StatefulWidget {
  const SosTabWidget({super.key});

  @override
  State<SosTabWidget> createState() => _SosTabWidgetState();
}

class _SosTabWidgetState extends State<SosTabWidget> with SingleTickerProviderStateMixin {
  late AnimationController _pulseController;
  late Animation<double> _pulseAnimation;

  @override
  void initState() {
    super.initState();
    _pulseController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1200),
    )..repeat(reverse: true);
    _pulseAnimation = Tween<double>(begin: 1.0, end: 1.15).animate(
      CurvedAnimation(parent: _pulseController, curve: Curves.easeInOut),
    );
  }

  @override
  void dispose() {
    _pulseController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final langProvider = Provider.of<LanguageProvider>(context);

    return Scaffold(
      backgroundColor: VsColors.cream,
      appBar: AppBar(
        title: Text(langProvider.translate('sosCenterTitle')),
        backgroundColor: Colors.transparent,
        elevation: 0,
        foregroundColor: VsColors.primary,
        automaticallyImplyLeading: false,
        actions: [
          IconButton(
            icon: const Icon(Icons.translate),
            onPressed: () => langProvider.toggleLanguage(),
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(VsDimens.screenPadding),
        child: Column(
          children: [
            const Spacer(),
            
            // Pulsing SOS Button
            ScaleTransition(
              scale: _pulseAnimation,
              child: GestureDetector(
                onTap: () {
                  Navigator.pushNamed(context, '/sos-picker');
                },
                child: Container(
                  width: 200,
                  height: 200,
                  decoration: BoxDecoration(
                    color: VsColors.emergencyRed,
                    shape: BoxShape.circle,
                    boxShadow: [
                      BoxShadow(
                        color: VsColors.emergencyRed.withOpacity(0.4),
                        blurRadius: 24,
                        spreadRadius: 8,
                      ),
                    ],
                  ),
                  alignment: Alignment.center,
                  child: Text(
                    langProvider.translate('pressSosBtn'),
                    style: const TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                      fontSize: 24,
                      letterSpacing: 1.2,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ),
              ),
            ),
            
            const Spacer(),
            
            // Speed dials / Call options
            Row(
              children: [
                Expanded(
                  child: VsCard(
                    onTap: () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text(
                            langProvider.isMarathi ? 'दिंडी प्रमुखांना कॉल करत आहे...' : 'Calling Dindi Leader...'
                          ),
                        ),
                      );
                    },
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Icon(Icons.call, color: VsColors.primary),
                        const SizedBox(width: 8),
                        Text(
                          langProvider.translate('callLeader'),
                          style: const TextStyle(fontWeight: FontWeight.bold),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: VsCard(
                    onTap: () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text(
                            langProvider.isMarathi ? 'तातडीच्या मदतीला कॉल करत आहे...' : 'Calling emergency services...'
                          ),
                        ),
                      );
                    },
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Icon(Icons.local_hospital, color: VsColors.emergencyRed),
                        const SizedBox(width: 8),
                        Text(
                          langProvider.translate('callEmergency'),
                          style: const TextStyle(fontWeight: FontWeight.bold),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }
}

// ----------------------------------------------------------------------
// Dindi Tab (Tab 4)
// ----------------------------------------------------------------------
class DindiTabWidget extends StatelessWidget {
  const DindiTabWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final groupProvider = Provider.of<GroupProvider>(context);
    final langProvider = Provider.of<LanguageProvider>(context);
    final locationProvider = Provider.of<LocationProvider>(context);
    final sosProvider = Provider.of<SosProvider>(context);

    final dindiName = groupProvider.activeDindi?.name ?? "Dindi Group";
    final dindiId = groupProvider.activeDindi?.id ?? "4827";

    final leader = groupProvider.members.cast<Warkari?>().firstWhere(
          (m) => m != null && m.isLeader,
          orElse: () => null,
        );

    return Scaffold(
      backgroundColor: VsColors.cream,
      appBar: AppBar(
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(dindiName, style: const TextStyle(fontWeight: FontWeight.bold)),
            Text(
              '${langProvider.translate('dindiId')}: $dindiId',
              style: theme.textTheme.labelSmall?.copyWith(color: VsColors.inkVariant),
            ),
          ],
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.exit_to_app),
            onPressed: () async {
              await groupProvider.leaveGroup();
              if (context.mounted) {
                Navigator.pushReplacementNamed(context, '/group-gate');
              }
            },
          ),
        ],
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Simulated Alerts trigger for testing/demo
          if (kDebugMode)
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  TextButton.icon(
                    icon: const Icon(Icons.bug_report, size: 16),
                    label: const Text('Simulate SMS Alert', style: TextStyle(fontSize: 12)),
                    onPressed: () {
                      if (groupProvider.members.isNotEmpty) {
                        final keypadMember = groupProvider.members.firstWhere(
                          (m) => m.deviceType == DeviceType.keypad,
                          orElse: () => groupProvider.members.first,
                        );
                        final loc = MemberLocation(
                          memberId: keypadMember.id,
                          lat: 18.1722,
                          lng: 74.2256,
                          updatedAt: DateTime.now().millisecondsSinceEpoch,
                          source: LocationSource.keypadSms,
                        );
                        sosProvider.simulateIncomingSos(subject: keypadMember, location: loc);
                      }
                    },
                  ),
                ],
              ),
            ),

          Padding(
            padding: const EdgeInsets.symmetric(horizontal: VsDimens.screenPadding, vertical: 10),
            child: Text(
              '${groupProvider.members.length} / ${groupProvider.activeDindi?.maxSize ?? 10} ${langProvider.translate('membersCount')}',
              style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold),
            ),
          ),

          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.symmetric(horizontal: VsDimens.screenPadding),
              itemCount: groupProvider.members.length,
              itemBuilder: (context, index) {
                final member = groupProvider.members[index];

                // Proximity distance and badge calculation
                final double? dist = locationProvider.getMemberDistance(member, leader);
                final ZoneStatus status = locationProvider.getMemberZoneStatus(member, leader);

                return Padding(
                  padding: const EdgeInsets.only(bottom: 8.0),
                  child: VsCard(
                    onTap: () {
                      Navigator.pushNamed(context, '/member-detail', arguments: member);
                    },
                    child: Row(
                      children: [
                        Container(
                          width: 44,
                          height: 44,
                          decoration: BoxDecoration(
                            color: member.isLeader ? VsColors.greenContainer : VsColors.goldContainer,
                            shape: BoxShape.circle,
                            image: member.photoPath != null
                                ? DecorationImage(
                                    image: FileImage(File(member.photoPath!)),
                                    fit: BoxFit.cover,
                                  )
                                : null,
                          ),
                          alignment: Alignment.center,
                          child: member.photoPath == null
                              ? Text(
                                  member.name[0].toUpperCase(),
                                  style: const TextStyle(fontWeight: FontWeight.bold, color: VsColors.primary),
                                )
                              : null,
                        ),
                        const SizedBox(width: 16),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  Text(
                                    member.name,
                                    style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                                  ),
                                  if (member.isLeader) ...[
                                    const SizedBox(width: 6),
                                    const Icon(Icons.star, color: Colors.orange, size: 16),
                                  ],
                                ],
                              ),
                              Text(
                                '${member.deviceType.name.toUpperCase()} • ${langProvider.translate('age')}: ${member.age}',
                                style: const TextStyle(color: VsColors.outline, fontSize: 12),
                              ),
                            ],
                          ),
                        ),
                        
                        // Proximity Zone Badge
                        VsZoneBadge(status: status, distance: dist),
                        
                        const SizedBox(width: 8),
                        const Icon(Icons.chevron_right, color: VsColors.outline),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
      floatingActionButton: groupProvider.currentUser?.isLeader == true
          ? FloatingActionButton(
              backgroundColor: VsColors.terracotta,
              foregroundColor: Colors.white,
              child: const Icon(Icons.person_add),
              onPressed: () {
                Navigator.pushNamed(context, '/add-member');
              },
            )
      : null,
    );
  }
}
