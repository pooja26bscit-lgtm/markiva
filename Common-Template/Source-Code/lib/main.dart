import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import 'core/theme/app_theme.dart';
import 'state/auth_controller.dart';
import 'ui/auth/auth_gate.dart';
import 'ui/theme_notifier.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown,
  ]);
  runApp(const MarkivaApp());
}

class MarkivaApp extends StatelessWidget {
  const MarkivaApp({super.key, this.authController});

  final AuthController? authController;

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => authController ?? AuthController()),
        ChangeNotifierProvider(create: (_) => ThemeNotifier()),
      ],
      child: Consumer2<AuthController, ThemeNotifier>(
        builder: (context, auth, theme, _) {
          return MaterialApp(
            title: 'Markiva',
            debugShowCheckedModeBanner: false,
            theme: AppTheme.light(),
            darkTheme: AppTheme.dark(),
            themeMode: theme.mode,
            home: const AuthGate(),
          );
        },
      ),
    );
  }
}
