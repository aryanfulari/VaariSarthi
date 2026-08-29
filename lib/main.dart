import 'package:flutter/material.dart';
import 'theme/theme.dart';
import 'screens/onboarding/splash_login_screen.dart';
import 'screens/onboarding/medical_info_screen.dart';
import 'screens/onboarding/join_create_gate_screen.dart';
import 'screens/dindi/create_dindi_screen.dart';
import 'screens/dindi/dindi_id_screen.dart';
import 'screens/home/home_screen.dart';
import 'screens/sos/sos_picker_screen.dart';
import 'screens/sos/sos_profile_screen.dart';
import 'screens/sos/sos_active_screen.dart';
import 'screens/sos/incoming_sms_screen.dart';
import 'screens/lost_found/lost_found_feed_screen.dart';

void main() {
  runApp(const VaariSarthiApp());
}

class VaariSarthiApp extends StatelessWidget {
  const VaariSarthiApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'VaariSarthi',
      theme: vsTheme,
      initialRoute: '/',
      routes: {
        '/': (context) => const SplashLoginScreen(),
        '/medical': (context) => const MedicalInfoScreen(),
        '/group-gate': (context) => const JoinCreateGateScreen(),
        '/create-dindi': (context) => const CreateDindiScreen(),
        '/dindi-id': (context) => const DindiIdScreen(),
        '/main': (context) => const HomeScreen(),
        '/sos-picker': (context) => const SosPickerScreen(),
        '/sos-profile': (context) => const SosProfileScreen(),
        '/sos-active': (context) => const SosActiveScreen(),
        '/incoming-sms': (context) => const IncomingSmsScreen(),
        '/lost-found': (context) => const LostFoundFeedScreen(),
      },
    );
  }
}
