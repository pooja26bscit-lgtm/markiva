import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../../state/auth_controller.dart';

class AuthScreen extends StatefulWidget {
  const AuthScreen({super.key});

  @override
  State<AuthScreen> createState() => _AuthScreenState();
}

class _AuthScreenState extends State<AuthScreen>
    with SingleTickerProviderStateMixin {
  late final TabController _tabController;
  final _signInFormKey = GlobalKey<FormState>();
  final _signUpFormKey = GlobalKey<FormState>();
  final _signInEmail = TextEditingController();
  final _signInPassword = TextEditingController();
  final _signUpName = TextEditingController();
  final _signUpEmail = TextEditingController();
  final _signUpPassword = TextEditingController();

  String? _error;
  bool _obscureSignIn = true;
  bool _obscureSignUp = true;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
    _tabController.addListener(() {
      if (!_tabController.indexIsChanging) setState(() => _error = null);
    });
  }

  @override
  void dispose() {
    _tabController.dispose();
    _signInEmail.dispose();
    _signInPassword.dispose();
    _signUpName.dispose();
    _signUpEmail.dispose();
    _signUpPassword.dispose();
    super.dispose();
  }

  Future<void> _submitSignIn() async {
    if (!_signInFormKey.currentState!.validate()) return;
    await _perform(
      () => context.read<AuthController>().signIn(
            email: _signInEmail.text,
            password: _signInPassword.text,
          ),
    );
  }

  Future<void> _submitSignUp() async {
    if (!_signUpFormKey.currentState!.validate()) return;
    await _perform(
      () => context.read<AuthController>().signUp(
            email: _signUpEmail.text,
            displayName: _signUpName.text,
            password: _signUpPassword.text,
          ),
    );
  }

  Future<void> _submitGoogle() async {
    await _perform(() => context.read<AuthController>().signInWithGoogle());
  }

  Future<void> _perform(Future<dynamic> Function() action) async {
    setState(() => _error = null);
    try {
      await action();
    } on AuthException catch (e) {
      if (mounted) setState(() => _error = e.message);
    } catch (_) {
      if (mounted) {
        setState(() => _error = 'Something went wrong. Please try again.');
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final auth = context.watch<AuthController>();
    final scheme = Theme.of(context).colorScheme;
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 28),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 460),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  const SizedBox(height: 12),
                  Container(
                    width: 68,
                    height: 68,
                    decoration: BoxDecoration(
                      color: scheme.primary,
                      borderRadius: BorderRadius.circular(22),
                    ),
                    child: Icon(
                      Icons.menu_book_rounded,
                      size: 34,
                      color: scheme.onPrimary,
                    ),
                  ),
                  const SizedBox(height: 18),
                  Text(
                    'Markiva',
                    style: Theme.of(context).textTheme.displaySmall?.copyWith(
                          fontWeight: FontWeight.w800,
                          letterSpacing: -0.5,
                          color: scheme.primary,
                        ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    'Your private shelf of living cultural heritage.',
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          color: scheme.onSurface.withValues(alpha: 0.72),
                        ),
                  ),
                  const SizedBox(height: 26),
                  if (auth.profiles.isNotEmpty) _buildProfileHints(auth),
                  if (auth.profiles.isNotEmpty) const SizedBox(height: 18),
                  TabBar(
                    controller: _tabController,
                    labelColor: scheme.primary,
                    unselectedLabelColor:
                        scheme.onSurface.withValues(alpha: 0.6),
                    indicatorColor: scheme.primary,
                    tabs: const [
                      Tab(text: 'Sign in'),
                      Tab(text: 'Create profile'),
                    ],
                  ),
                  const SizedBox(height: 18),
                  if (_error != null) ...[
                    _buildError(_error!, scheme),
                    const SizedBox(height: 14),
                  ],
                  IndexedStack(
                    index: _tabController.index,
                    children: [
                      _buildSignInForm(auth, scheme),
                      _buildSignUpForm(auth, scheme),
                    ],
                  ),
                  const SizedBox(height: 22),
                  _buildDivider(scheme),
                  const SizedBox(height: 18),
                  OutlinedButton.icon(
                    onPressed: auth.busy ? null : _submitGoogle,
                    icon: const _GoogleBadge(),
                    label: const Text('Continue with Google'),
                    style: OutlinedButton.styleFrom(
                      minimumSize: const Size.fromHeight(50),
                      side: BorderSide(color: scheme.outline),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(14),
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
                  _buildSecurityNotice(scheme),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildProfileHints(AuthController auth) {
    final scheme = Theme.of(context).colorScheme;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Profiles on this device',
          style: Theme.of(context).textTheme.labelLarge?.copyWith(
                color: scheme.onSurface.withValues(alpha: 0.75),
              ),
        ),
        const SizedBox(height: 10),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: auth.profiles.map((profile) {
            return ActionChip(
              avatar: CircleAvatar(
                backgroundColor: profile.avatarColor,
                radius: 11,
                child: Text(
                  profile.initials,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 10,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              label: Text(profile.displayName),
              onPressed: () {
                _tabController.animateTo(0);
                _signInEmail.text = profile.email;
                _signInPassword.clear();
                setState(() => _error = null);
              },
            );
          }).toList(),
        ),
      ],
    );
  }

  Widget _buildSignInForm(AuthController auth, ColorScheme scheme) {
    return Form(
      key: _signInFormKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          TextFormField(
            controller: _signInEmail,
            keyboardType: TextInputType.emailAddress,
            textInputAction: TextInputAction.next,
            autocorrect: false,
            decoration: const InputDecoration(
              labelText: 'Email address',
              hintText: 'you@gmail.com',
              prefixIcon: Icon(Icons.alternate_email_rounded),
            ),
            validator: (value) =>
                auth.busy ? null : _validateEmail(value ?? ''),
          ),
          const SizedBox(height: 14),
          TextFormField(
            controller: _signInPassword,
            obscureText: _obscureSignIn,
            textInputAction: TextInputAction.done,
            onFieldSubmitted: (_) => _submitSignIn(),
            decoration: InputDecoration(
              labelText: 'Markiva password',
              prefixIcon: const Icon(Icons.lock_outline_rounded),
              suffixIcon: IconButton(
                tooltip: _obscureSignIn ? 'Show password' : 'Hide password',
                icon: Icon(
                  _obscureSignIn
                      ? Icons.visibility_outlined
                      : Icons.visibility_off_outlined,
                ),
                onPressed: () =>
                    setState(() => _obscureSignIn = !_obscureSignIn),
              ),
            ),
            validator: (value) => (value ?? '').isEmpty
                ? 'Enter your password.'
                : null,
          ),
          const SizedBox(height: 20),
          FilledButton.icon(
            onPressed: auth.busy ? null : _submitSignIn,
            icon: auth.busy
                ? const SizedBox(
                    width: 18,
                    height: 18,
                    child: CircularProgressIndicator(strokeWidth: 2),
                  )
                : const Icon(Icons.login_rounded),
            label: Text(auth.busy ? 'Signing in...' : 'Sign in'),
            style: FilledButton.styleFrom(
              minimumSize: const Size.fromHeight(52),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(14),
              ),
            ),
          ),
          const SizedBox(height: 10),
          Align(
            alignment: Alignment.centerLeft,
            child: Text(
              'New here? Choose "Create profile" above to set up your shelf.',
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: scheme.onSurface.withValues(alpha: 0.65),
                  ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSignUpForm(AuthController auth, ColorScheme scheme) {
    return Form(
      key: _signUpFormKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          TextFormField(
            controller: _signUpName,
            textInputAction: TextInputAction.next,
            decoration: const InputDecoration(
              labelText: 'Display name',
              hintText: 'How should Markiva greet you?',
              prefixIcon: Icon(Icons.person_outline_rounded),
            ),
            validator: (value) => (value ?? '').trim().length < 2
                ? 'Enter at least 2 characters.'
                : null,
          ),
          const SizedBox(height: 14),
          TextFormField(
            controller: _signUpEmail,
            keyboardType: TextInputType.emailAddress,
            textInputAction: TextInputAction.next,
            autocorrect: false,
            decoration: const InputDecoration(
              labelText: 'Google or other email',
              hintText: 'you@gmail.com',
              prefixIcon: Icon(Icons.alternate_email_rounded),
            ),
            validator: (value) => _validateEmail(value ?? ''),
          ),
          const SizedBox(height: 14),
          TextFormField(
            controller: _signUpPassword,
            obscureText: _obscureSignUp,
            textInputAction: TextInputAction.done,
            onFieldSubmitted: (_) => _submitSignUp(),
            decoration: InputDecoration(
              labelText: 'Create a Markiva password',
              helperText: 'At least 8 characters with a letter and a number',
              prefixIcon: const Icon(Icons.lock_outline_rounded),
              suffixIcon: IconButton(
                tooltip: _obscureSignUp ? 'Show password' : 'Hide password',
                icon: Icon(
                  _obscureSignUp
                      ? Icons.visibility_outlined
                      : Icons.visibility_off_outlined,
                ),
                onPressed: () =>
                    setState(() => _obscureSignUp = !_obscureSignUp),
              ),
            ),
            validator: (value) => _validateNewPassword(value ?? ''),
          ),
          const SizedBox(height: 20),
          FilledButton.icon(
            onPressed: auth.busy ? null : _submitSignUp,
            icon: auth.busy
                ? const SizedBox(
                    width: 18,
                    height: 18,
                    child: CircularProgressIndicator(strokeWidth: 2),
                  )
                : const Icon(Icons.person_add_alt_1_rounded),
            label: Text(auth.busy ? 'Creating profile...' : 'Create profile'),
            style: FilledButton.styleFrom(
              minimumSize: const Size.fromHeight(52),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(14),
              ),
            ),
          ),
          const SizedBox(height: 10),
          Text(
            'Your bookmarks, notes, and reading progress stay private to this profile.',
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  color: scheme.onSurface.withValues(alpha: 0.65),
                ),
          ),
        ],
      ),
    );
  }

  Widget _buildError(String message, ColorScheme scheme) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: scheme.errorContainer,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          Icon(Icons.error_outline_rounded,
              size: 18, color: scheme.onErrorContainer),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              message,
              style: TextStyle(color: scheme.onErrorContainer, fontSize: 13),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDivider(ColorScheme scheme) {
    return Row(
      children: [
        Expanded(
            child: Divider(color: scheme.outline.withValues(alpha: 0.6))),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12),
          child: Text(
            'or',
            style: Theme.of(context)
                .textTheme
                .bodySmall
                ?.copyWith(color: scheme.onSurface.withValues(alpha: 0.55)),
          ),
        ),
        Expanded(
            child: Divider(color: scheme.outline.withValues(alpha: 0.6))),
      ],
    );
  }

  Widget _buildSecurityNotice(ColorScheme scheme) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: scheme.surfaceContainerHighest.withValues(alpha: 0.55),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(Icons.shield_outlined, size: 18, color: scheme.primary),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              'Never enter your Google password here. Use "Continue with Google" '
              'for Google sign-in, or create a unique Markiva password for your '
              'Google email. Passwords are salted and hashed on your device.',
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: scheme.onSurface.withValues(alpha: 0.75),
                    height: 1.45,
                  ),
            ),
          ),
        ],
      ),
    );
  }

  String? _validateEmail(String value) {
    final normalized = value.trim().toLowerCase();
    if (normalized.isEmpty) return 'Enter your email address.';
    final regex = RegExp(
      r'^[a-z0-9.!#$%&’*+/=?^_`{|}~-]+@[a-z0-9-]+(?:\.[a-z0-9-]+)+$',
    );
    if (!regex.hasMatch(normalized)) return 'Enter a valid email address.';
    return null;
  }

  String? _validateNewPassword(String value) {
    if (value.length < 8) return 'Use at least 8 characters.';
    if (!RegExp(r'[A-Za-z]').hasMatch(value) ||
        !RegExp(r'[0-9]').hasMatch(value)) {
      return 'Include at least one letter and one number.';
    }
    return null;
  }
}

class _GoogleBadge extends StatelessWidget {
  const _GoogleBadge();

  @override
  Widget build(BuildContext context) {
    return const SizedBox(
      width: 20,
      height: 20,
      child: Center(
        child: Text(
          'G',
          style: TextStyle(
            color: Color(0xFF4285F4),
            fontSize: 19,
            fontWeight: FontWeight.w800,
          ),
        ),
      ),
    );
  }
}
