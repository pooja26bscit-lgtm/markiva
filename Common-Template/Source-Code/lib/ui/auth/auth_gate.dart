import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../../core/storage/local_store.dart';
import '../../models/user_profile.dart';
import '../../state/auth_controller.dart';
import '../../state/markiva_controller.dart';
import '../home/markiva_shell.dart';
import '../theme_notifier.dart';
import 'auth_screen.dart';

class AuthGate extends StatelessWidget {
  const AuthGate({super.key});

  @override
  Widget build(BuildContext context) {
    final auth = context.watch<AuthController>();
    if (!auth.initialized) {
      return const _SplashScreen();
    }
    final user = auth.currentUser;
    if (user == null) {
      return const AuthScreen();
    }
    return ChangeNotifierProvider<MarkivaController>(
      create: (_) => MarkivaController(store: LocalStore(userId: user.id)),
      child: _ProfileSession(user: user),
    );
  }
}

class _ProfileSession extends StatefulWidget {
  const _ProfileSession({required this.user});

  final UserProfile user;

  @override
  State<_ProfileSession> createState() => _ProfileSessionState();
}

class _ProfileSessionState extends State<_ProfileSession> {
  MarkivaController? _controller;
  ThemeNotifier? _themeNotifier;
  bool _loadStarted = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _controller ??= context.read<MarkivaController>();
    _themeNotifier ??= context.read<ThemeNotifier>();
    if (_loadStarted) return;
    _loadStarted = true;
    _controller!.addListener(_syncTheme);
    _controller!.load().then((_) => _syncTheme());
  }

  void _syncTheme() {
    if (!mounted) return;
    _themeNotifier?.setMode(_controller!.settings.themeMode);
  }

  @override
  void dispose() {
    _controller?.removeListener(_syncTheme);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final controller = context.watch<MarkivaController>();
    if (!controller.initialized) {
      return const _SplashScreen();
    }
    return MarkivaShell(user: widget.user);
  }
}

class _SplashScreen extends StatelessWidget {
  const _SplashScreen();

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 84,
              height: 84,
              decoration: BoxDecoration(
                color: scheme.primary,
                borderRadius: BorderRadius.circular(26),
              ),
              child: Icon(
                Icons.menu_book_rounded,
                size: 42,
                color: scheme.onPrimary,
              ),
            ),
            const SizedBox(height: 20),
            Text(
              'Markiva',
              style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                    fontWeight: FontWeight.w800,
                    color: scheme.primary,
                  ),
            ),
            const SizedBox(height: 18),
            SizedBox(
              width: 28,
              height: 28,
              child: CircularProgressIndicator(
                strokeWidth: 2.5,
                color: scheme.primary,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
