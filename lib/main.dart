import 'package:flutter/material.dart';
import 'repositories/local_lost_found_repository.dart';
import 'repositories/lost_found_repository.dart';
import 'screens/main_screen.dart';
import 'utils/app_theme.dart';
import 'widgets/lost_found_scope.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  final repository = LocalLostFoundRepository();
  runApp(VaariSarthiApp(lostFoundRepository: repository));
}

class VaariSarthiApp extends StatelessWidget {
  final LostFoundRepository? lostFoundRepository;

  const VaariSarthiApp({super.key, this.lostFoundRepository});

  @override
  Widget build(BuildContext context) {
    return LostFoundScope(
      repository: lostFoundRepository ?? LocalLostFoundRepository(),
      child: MaterialApp(
        title: 'VaariSarthi',
        debugShowCheckedModeBanner: false,
        theme: AppTheme.lightTheme,
        home: const MainScreen(),
      ),
    );
  }
}
