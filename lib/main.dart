import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'l10n/app_localizations.dart';
import 'l10n/locale_controller.dart';
import 'repositories/local_lost_found_repository.dart';
import 'repositories/lost_found_repository.dart';
import 'screens/main_screen.dart';
import 'utils/app_theme.dart';
import 'widgets/lost_found_scope.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final repository = LocalLostFoundRepository();
  final localeController = await LocaleController.load();

  runApp(VaariSarthiApp(
    lostFoundRepository: repository,
    localeController: localeController,
  ));
}

class VaariSarthiApp extends StatelessWidget {
  final LostFoundRepository? lostFoundRepository;
  final LocaleController? localeController;

  const VaariSarthiApp({
    super.key,
    this.lostFoundRepository,
    this.localeController,
  });

  @override
  Widget build(BuildContext context) {
    final repo = lostFoundRepository ?? LocalLostFoundRepository();
    final locController = localeController ?? LocaleController();

    return LostFoundScope(
      repository: repo,
      child: LocaleScope(
        controller: locController,
        child: ListenableBuilder(
          listenable: locController,
          builder: (context, _) {
            return MaterialApp(
              title: 'VaariSarthi',
              debugShowCheckedModeBanner: false,
              theme: AppTheme.lightTheme,
              locale: locController.locale,
              localizationsDelegates: const [
                AppLocalizations.delegate,
                GlobalMaterialLocalizations.delegate,
                GlobalWidgetsLocalizations.delegate,
                GlobalCupertinoLocalizations.delegate,
              ],
              supportedLocales: const [
                Locale('en'),
                Locale('mr'),
              ],
              home: const MainScreen(),
            );
          },
        ),
      ),
    );
  }
}
