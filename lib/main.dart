import 'dart:convert';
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

import 'screens/dindi/add_member_screen.dart';
import 'screens/dindi/member_profile_screen.dart';
import 'screens/sos/incoming_sms_sos_screen.dart';

import 'widgets/vs_card.dart';
import 'widgets/vs_button.dart';
import 'widgets/vs_demo_banner.dart';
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
    return Scaffold(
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
              'VaariSarthi',
              style: theme.textTheme.headlineLarge?.copyWith(
                fontWeight: FontWeight.bold,
                color: VsColors.ink,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              'A Safety Companion for Your Holy Journey',
              style: theme.textTheme.bodyMedium?.copyWith(
                color: VsColors.inkVariant,
              ),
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

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(VsDimens.screenPadding),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 40),
                const Icon(Icons.temple_hindu,
                    size: 48, color: VsColors.terracotta),
                const SizedBox(height: 20),
                Text(
                  'Welcome to VaariSarthi',
                  style: theme.textTheme.headlineLarge?.copyWith(
                    fontWeight: FontWeight.bold,
                    color: VsColors.ink,
                  ),
                ),
                Text(
                  'Start your pilgrimage with safety and connection.',
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: VsColors.inkVariant,
                  ),
                ),
                const SizedBox(height: 40),
                TextFormField(
                  decoration: const InputDecoration(
                    labelText: 'Full Name',
                    border: OutlineInputBorder(),
                    prefixIcon: Icon(Icons.person_outline),
                  ),
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return 'Please enter your name';
                    }
                    return null;
                  },
                  onSaved: (value) => _name = value!.trim(),
                ),
                const SizedBox(height: VsDimens.elementGap),
                TextFormField(
                  decoration: const InputDecoration(
                    labelText: 'Phone Number',
                    border: OutlineInputBorder(),
                    prefixIcon: Icon(Icons.phone_outlined),
                  ),
                  keyboardType: TextInputType.phone,
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return 'Please enter your phone number';
                    }
                    return null;
                  },
                  onSaved: (value) => _phone = value!.trim(),
                ),
                const SizedBox(height: VsDimens.elementGap),
                DropdownButtonFormField<DeviceType>(
                  decoration: const InputDecoration(
                    labelText: 'Device Type',
                    border: OutlineInputBorder(),
                  ),
                  value: _deviceType,
                  items: const [
                    DropdownMenuItem(
                        value: DeviceType.smartphone,
                        child: Text('SMARTPHONE')),
                    DropdownMenuItem(
                        value: DeviceType.keypad,
                        child: Text('KEYPAD / BASE PHONE')),
                  ],
                  onChanged: (val) {
                    if (val != null) {
                      setState(() {
                        _deviceType = val;
                      });
                    }
                  },
                ),
                const Spacer(),
                VsPrimaryButton(
                  text: 'Continue',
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
  bool _hasAllergies = false;
  String? _allergyDetail;
  String? _medications;
  String? _emergencyContact;

  final List<String> _bloodGroups = [
    'A+',
    'A-',
    'B+',
    'B-',
    'AB+',
    'AB-',
    'O+',
    'O-'
  ];

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final args =
        ModalRoute.of(context)!.settings.arguments as Map<String, dynamic>;
    final groupProvider = Provider.of<GroupProvider>(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Medical Information'),
        backgroundColor: Colors.transparent,
        elevation: 0,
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
                  'Set Up Your Medical Sheet',
                  style: theme.textTheme.headlineMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                    color: VsColors.ink,
                  ),
                ),
                Text(
                  'Only shared with your group leader and responders in an emergency.',
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: VsColors.rustLabel,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                const SizedBox(height: VsDimens.sectionGap),
                Row(
                  children: [
                    Expanded(
                      child: TextFormField(
                        decoration: const InputDecoration(
                          labelText: 'Age',
                          border: OutlineInputBorder(),
                        ),
                        keyboardType: TextInputType.number,
                        initialValue: '50',
                        validator: (value) {
                          if (value == null || int.tryParse(value) == null) {
                            return 'Enter valid age';
                          }
                          return null;
                        },
                        onSaved: (value) => _age = int.parse(value!),
                      ),
                    ),
                    const SizedBox(width: VsDimens.elementGap),
                    Expanded(
                      child: DropdownButtonFormField<Gender>(
                        decoration: const InputDecoration(
                          labelText: 'Gender',
                          border: OutlineInputBorder(),
                        ),
                        value: _gender,
                        items: Gender.values.map((g) {
                          return DropdownMenuItem(
                              value: g, child: Text(g.name.toUpperCase()));
                        }).toList(),
                        onChanged: (val) {
                          if (val != null) {
                            setState(() {
                              _gender = val;
                            });
                          }
                        },
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: VsDimens.elementGap),
                DropdownButtonFormField<String>(
                  decoration: const InputDecoration(
                    labelText: 'Blood Group',
                    border: OutlineInputBorder(),
                  ),
                  value: _bloodGroup,
                  items: _bloodGroups.map((bg) {
                    return DropdownMenuItem(value: bg, child: Text(bg));
                  }).toList(),
                  onChanged: (val) => setState(() => _bloodGroup = val),
                  validator: (value) =>
                      value == null ? 'Select blood group' : null,
                ),
                const SizedBox(height: VsDimens.elementGap),
                SwitchListTile(
                  title: const Text('Medical Conditions?'),
                  value: _hasConditions,
                  onChanged: (val) => setState(() => _hasConditions = val),
                ),
                if (_hasConditions)
                  TextFormField(
                    decoration: const InputDecoration(
                        labelText: 'Details (Diabetes, BP, Heart, etc.)',
                        border: OutlineInputBorder()),
                    onSaved: (value) => _conditionDetail = value,
                  ),
                const SizedBox(height: VsDimens.elementGap),
                SwitchListTile(
                  title: const Text('Allergies?'),
                  value: _hasAllergies,
                  onChanged: (val) => setState(() => _hasAllergies = val),
                ),
                if (_hasAllergies)
                  TextFormField(
                    decoration: const InputDecoration(
                        labelText: 'Allergy Details',
                        border: OutlineInputBorder()),
                    onSaved: (value) => _allergyDetail = value,
                  ),
                const SizedBox(height: VsDimens.elementGap),
                TextFormField(
                  decoration: const InputDecoration(
                      labelText: 'Current Medications',
                      border: OutlineInputBorder()),
                  onSaved: (value) => _medications = value,
                ),
                const SizedBox(height: VsDimens.elementGap),
                TextFormField(
                  decoration: const InputDecoration(
                      labelText: 'Emergency Contact Phone',
                      border: OutlineInputBorder()),
                  keyboardType: TextInputType.phone,
                  validator: (value) => (value == null || value.isEmpty)
                      ? 'Emergency contact required'
                      : null,
                  onSaved: (value) => _emergencyContact = value,
                ),
                const SizedBox(height: VsDimens.sectionGap),
                VsPrimaryButton(
                  text: 'Save & Continue',
                  onPressed: () async {
                    if (_formKey.currentState!.validate()) {
                      _formKey.currentState!.save();

                      final medical = MedicalProfile(
                        bloodGroup: _bloodGroup,
                        hasConditions: _hasConditions,
                        conditionDetail:
                            _hasConditions ? _conditionDetail : null,
                        hasAllergies: _hasAllergies,
                        allergyDetail: _hasAllergies ? _allergyDetail : null,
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
    );
  }
}

// ----------------------------------------------------------------------
// Group Gate Screen (Onboarding Step 3)
// ----------------------------------------------------------------------
class GroupGateScreen extends StatelessWidget {
  const GroupGateScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final groupProvider = Provider.of<GroupProvider>(context);

    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(VsDimens.screenPadding),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 40),
              Text(
                'Join or Create Dindi',
                style: theme.textTheme.headlineLarge?.copyWith(
                  fontWeight: FontWeight.bold,
                  color: VsColors.ink,
                ),
              ),
              Text(
                'Connect with your group of fellow pilgrims.',
                style: theme.textTheme.bodyMedium
                    ?.copyWith(color: VsColors.inkVariant),
              ),
              const SizedBox(height: 40),

              // Join Dindi Card
              VsCard(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Row(
                      children: [
                        Icon(Icons.group_add,
                            color: VsColors.terracotta, size: 28),
                        SizedBox(width: 8),
                        Text('Join a Dindi',
                            style: TextStyle(
                                fontWeight: FontWeight.bold, fontSize: 18)),
                      ],
                    ),
                    const SizedBox(height: 8),
                    const Text(
                        'Enter the 4-digit ID provided by your group leader to join.',
                        style: TextStyle(color: VsColors.inkVariant)),
                    const SizedBox(height: 16),
                    TextField(
                      decoration: const InputDecoration(
                        hintText: 'Enter 4-digit numeric ID',
                        border: OutlineInputBorder(),
                        counterText: '',
                      ),
                      maxLength: 4,
                      keyboardType: TextInputType.number,
                      onSubmitted: (value) async {
                        if (value.length == 4) {
                          try {
                            await groupProvider.joinGroup(value);
                            if (context.mounted) {
                              Navigator.pushReplacementNamed(context, '/main');
                            }
                          } catch (e) {
                            if (context.mounted) {
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(content: Text(e.toString())),
                              );
                            }
                          }
                        }
                      },
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 20),

              // Create Dindi Card
              VsCard(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Row(
                      children: [
                        Icon(Icons.create_new_folder,
                            color: VsColors.forestGreen, size: 28),
                        SizedBox(width: 8),
                        Text('Create a New Dindi',
                            style: TextStyle(
                                fontWeight: FontWeight.bold, fontSize: 18)),
                      ],
                    ),
                    const SizedBox(height: 8),
                    const Text(
                        'Start a new group, generate a 4-digit code, and manage your members\' safety.',
                        style: TextStyle(color: VsColors.inkVariant)),
                    const SizedBox(height: 16),
                    VsPrimaryButton(
                      text: 'Start a Group',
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
  String _start = 'Alandi';
  String _end = 'Pandharpur';

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final groupProvider = Provider.of<GroupProvider>(context);

    return Scaffold(
      appBar: AppBar(title: const Text('Create Dindi')),
      body: Padding(
        padding: const EdgeInsets.all(VsDimens.screenPadding),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              TextFormField(
                decoration: const InputDecoration(
                    labelText: 'Dindi Group Name',
                    border: OutlineInputBorder()),
                validator: (val) =>
                    (val == null || val.trim().isEmpty) ? 'Enter a name' : null,
                onSaved: (val) => _name = val!.trim(),
              ),
              const SizedBox(height: 16),
              TextFormField(
                decoration: const InputDecoration(
                    labelText: 'Start Point', border: OutlineInputBorder()),
                initialValue: 'Alandi',
                onSaved: (val) => _start = val!.trim(),
              ),
              const SizedBox(height: 16),
              TextFormField(
                decoration: const InputDecoration(
                    labelText: 'End Destination', border: OutlineInputBorder()),
                initialValue: 'Pandharpur',
                onSaved: (val) => _end = val!.trim(),
              ),
              const Spacer(),
              VsPrimaryButton(
                text: 'Create Dindi',
                onPressed: () async {
                  if (_formKey.currentState!.validate()) {
                    _formKey.currentState!.save();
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
    final dindiId = groupProvider.activeDindi?.id ?? '4827';

    return Scaffold(
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(VsDimens.screenPadding),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.check_circle,
                  color: VsColors.forestGreen, size: 80),
              const SizedBox(height: 24),
              Text(
                'Dindi Group Created!',
                style: theme.textTheme.headlineMedium
                    ?.copyWith(fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 16),
              const Text(
                  'Share this 4-digit code with your group members so they can join:',
                  textAlign: TextAlign.center),
              const SizedBox(height: 24),
              Container(
                decoration: BoxDecoration(
                  color: VsColors.goldContainer,
                  borderRadius: BorderRadius.circular(16),
                ),
                padding:
                    const EdgeInsets.symmetric(horizontal: 40, vertical: 20),
                child: Text(
                  dindiId,
                  style: theme.textTheme.headlineLarge?.copyWith(
                    color: VsColors.rustLabel,
                    fontWeight: FontWeight.bold,
                    fontSize: 48,
                    letterSpacing: 4,
                  ),
                ),
              ),
              const SizedBox(height: 24),
              OutlinedButton.icon(
                icon: const Icon(Icons.copy),
                label: const Text('Copy to Clipboard'),
                onPressed: () {
                  Clipboard.setData(ClipboardData(text: dindiId));
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Dindi ID copied!')),
                  );
                },
              ),
              const SizedBox(height: 40),
              VsPrimaryButton(
                text: 'Go to Dashboard',
                onPressed: () {
                  Navigator.pushReplacementNamed(context, '/main');
                },
              ),
            ],
          ),
        ),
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
  int _currentIndex = 3; // Defaults to Dindi Tab (Tab 4) for Aalok's validation

  @override
  Widget build(BuildContext context) {
    final List<Widget> tabs = [
      const Center(child: Text('Home (Meghana\'s Work)')),
      const Center(child: Text('Map (Aryan\'s Work)')),
      const SosTabWidget(), // Tab 3 (SOS Tab - Aalok's Smartphone SOS)
      const DindiTabWidget(), // Tab 4 (Dindi Tab - Aalok's Group Members)
      const Center(child: Text('Lost & Found (Ved\'s Work)')),
    ];

    return Scaffold(
      body: IndexedStack(
        index: _currentIndex,
        children: tabs,
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        type: BottomNavigationBarType.fixed,
        selectedItemColor: VsColors.terracotta,
        unselectedItemColor: VsColors.outline,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.map), label: 'Map'),
          BottomNavigationBarItem(
              icon: Icon(Icons.warning, color: VsColors.emergencyRed),
              label: 'SOS'),
          BottomNavigationBarItem(icon: Icon(Icons.groups), label: 'Dindi'),
          BottomNavigationBarItem(
              icon: Icon(Icons.search), label: 'Lost & Found'),
        ],
        onTap: (index) {
          setState(() {
            _currentIndex = index;
          });
        },
      ),
    );
  }
}

// ----------------------------------------------------------------------
// SOS Tab (Tab 3)
// ----------------------------------------------------------------------
class SosTabWidget extends StatelessWidget {
  const SosTabWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final groupProvider = Provider.of<GroupProvider>(context);
    final sosProvider = Provider.of<SosProvider>(context);

    return Scaffold(
      appBar: AppBar(title: const Text('SOS Center')),
      body: Padding(
        padding: const EdgeInsets.all(VsDimens.screenPadding),
        child: Column(
          children: [
            const SizedBox(height: 20),
            Center(
              child: GestureDetector(
                onTap: () async {
                  if (groupProvider.currentUser != null) {
                    final loc = await sosProvider.currentOrLastKnownLocation(
                      groupProvider.currentUser!.id,
                    );
                    await sosProvider.triggerSmartphoneSos(
                      subject: groupProvider.currentUser!,
                      raisedBy: groupProvider.currentUser!,
                      location: loc,
                    );
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                          content: Text('In-app SOS Triggered for Self!')),
                    );
                  }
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
                          blurRadius: 20,
                          spreadRadius: 5),
                    ],
                  ),
                  alignment: Alignment.center,
                  child: const Text(
                    'PRESS SOS',
                    style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        fontSize: 24),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 40),
            Text(
              'OR TRIGGER SOS FOR ANOTHER MEMBER',
              style: theme.textTheme.labelSmall?.copyWith(
                  color: VsColors.rustLabel, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            Expanded(
              child: ListView.builder(
                itemCount: groupProvider.members.length,
                itemBuilder: (context, index) {
                  final member = groupProvider.members[index];
                  if (member.id == groupProvider.currentUser?.id)
                    return const SizedBox.shrink();
                  return Card(
                    margin: const EdgeInsets.symmetric(vertical: 6),
                    child: ListTile(
                      title: Text(member.name),
                      trailing: const Icon(Icons.warning,
                          color: VsColors.emergencyRed),
                      onTap: () async {
                        final loc = sosProvider.lastKnownLocation(member.id);
                        await sosProvider.triggerSmartphoneSos(
                          subject: member,
                          raisedBy: groupProvider.currentUser,
                          location: loc,
                        );
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                              content: Text(
                                  'In-app SOS Triggered for ${member.name}!')),
                        );
                      },
                    ),
                  );
                },
              ),
            ),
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
    final sosProvider = Provider.of<SosProvider>(context);

    final dindiName = groupProvider.activeDindi?.name ?? "Dindi Group";
    final dindiId = groupProvider.activeDindi?.id ?? "4827";

    return Scaffold(
      appBar: AppBar(
        title: Text('$dindiName (ID: $dindiId)'),
        actions: [
          IconButton(
            icon: const Icon(Icons.exit_to_app),
            onPressed: () async {
              await groupProvider.leaveGroup();
              if (context.mounted) {
                Navigator.pushReplacementNamed(context, '/group-gate');
              }
            },
          )
        ],
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(
                horizontal: VsDimens.screenPadding, vertical: 10),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  '${groupProvider.members.length} / 10 Members',
                  style: theme.textTheme.titleMedium
                      ?.copyWith(fontWeight: FontWeight.bold),
                ),
                if (kDebugMode)
                  TextButton.icon(
                    icon: const Icon(Icons.bug_report, size: 16),
                    label: const Text('Simulate SMS SOS',
                        style: TextStyle(fontSize: 12)),
                    onPressed: () {
                      if (groupProvider.members.isNotEmpty) {
                        final testMember = groupProvider.members.firstWhere(
                          (m) => m.deviceType == DeviceType.keypad,
                          orElse: () => groupProvider.members.first,
                        );
                        final loc =
                            sosProvider.lastKnownLocation(testMember.id);
                        sosProvider.simulateIncomingSos(
                            subject: testMember, location: loc);
                      }
                    },
                  ),
              ],
            ),
          ),
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.symmetric(
                  horizontal: VsDimens.screenPadding),
              itemCount: groupProvider.members.length,
              itemBuilder: (context, index) {
                final member = groupProvider.members[index];
                return Padding(
                  padding: const EdgeInsets.only(bottom: 8.0),
                  child: VsCard(
                    onTap: () {
                      Navigator.pushNamed(context, '/member-detail',
                          arguments: member);
                    },
                    child: Row(
                      children: [
                        CircleAvatar(
                          backgroundColor: member.isLeader
                              ? VsColors.greenContainer
                              : VsColors.goldContainer,
                          child: Text(member.name[0].toUpperCase(),
                              style:
                                  const TextStyle(fontWeight: FontWeight.bold)),
                        ),
                        const SizedBox(width: 16),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                member.name,
                                style: const TextStyle(
                                    fontWeight: FontWeight.bold, fontSize: 16),
                              ),
                              Text(
                                '${member.deviceType.name.toUpperCase()} • Age ${member.age}',
                                style: const TextStyle(
                                    color: VsColors.outline, fontSize: 12),
                              ),
                            ],
                          ),
                        ),
                        const Icon(Icons.chevron_right,
                            color: VsColors.outline),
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
