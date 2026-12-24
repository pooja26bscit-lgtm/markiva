import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../../models/user_profile.dart';
import '../../state/auth_controller.dart';
import '../../state/markiva_controller.dart';
import '../theme_notifier.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({required this.user, super.key});

  final UserProfile user;

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  String? _error;

  @override
  Widget build(BuildContext context) {
    final auth = context.watch<AuthController>();
    final controller = context.watch<MarkivaController>();
    final scheme = Theme.of(context).colorScheme;
    final user = auth.currentUser ?? widget.user;
    final settings = controller.settings;
    final booksStarted = controller.books
        .where((book) => controller.readPagesFor(book.id).isNotEmpty)
        .length;

    return ListView(
      padding: const EdgeInsets.fromLTRB(18, 10, 18, 96),
      children: [
        Text(
          'Your profile',
          style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                fontWeight: FontWeight.w800,
              ),
        ),
        const SizedBox(height: 16),
        Card(
          child: Padding(
            padding: const EdgeInsets.all(18),
            child: Column(
              children: [
                CircleAvatar(
                  radius: 38,
                  backgroundColor: user.avatarColor,
                  child: Text(
                    user.initials,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 26,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
                const SizedBox(height: 12),
                Text(
                  user.displayName,
                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                        fontWeight: FontWeight.w800,
                      ),
                ),
                const SizedBox(height: 4),
                Text(
                  user.email,
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: scheme.onSurface.withValues(alpha: 0.7),
                      ),
                ),
                const SizedBox(height: 10),
                Chip(
                  visualDensity: VisualDensity.compact,
                  avatar: Icon(
                    user.isGoogleAccount
                        ? Icons.g_mobiledata_rounded
                        : Icons.lock_outline_rounded,
                    size: 16,
                  ),
                  label: Text(
                    user.isGoogleAccount
                        ? 'Google account'
                        : 'Email & password account',
                  ),
                ),
                const SizedBox(height: 14),
                Wrap(
                  spacing: 10,
                  runSpacing: 10,
                  alignment: WrapAlignment.center,
                  children: List.generate(
                    UserProfile.avatarColors.length,
                    (index) => GestureDetector(
                      onTap: () =>
                          auth.updateProfile(avatarColorIndex: index),
                      child: Container(
                        width: 26,
                        height: 26,
                        decoration: BoxDecoration(
                          color: UserProfile.avatarColors[index],
                          shape: BoxShape.circle,
                          border: index == user.avatarColorIndex
                              ? Border.all(color: scheme.onSurface, width: 2.5)
                              : null,
                        ),
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 10),
                TextButton.icon(
                  onPressed: auth.busy ? null : _editDisplayName,
                  icon: const Icon(Icons.edit_outlined, size: 18),
                  label: const Text('Edit display name'),
                ),
              ],
            ),
          ),
        ),
        if (_error != null) ...[
          const SizedBox(height: 12),
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: scheme.errorContainer,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Text(
              _error!,
              style: TextStyle(color: scheme.onErrorContainer, fontSize: 13),
            ),
          ),
        ],
        const SizedBox(height: 18),
        Row(
          children: [
            Expanded(
              child: _StatCard(
                icon: Icons.bookmark_rounded,
                value: '${controller.bookmarks.length}',
                label: 'Bookmarks',
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: _StatCard(
                icon: Icons.auto_stories_rounded,
                value: '${controller.totalPagesRead}',
                label: 'Pages read',
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: _StatCard(
                icon: Icons.library_books_rounded,
                value: '$booksStarted',
                label: 'Books opened',
              ),
            ),
          ],
        ),
        const SizedBox(height: 20),
        Text(
          'Reading appearance',
          style: Theme.of(context).textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.w700,
              ),
        ),
        const SizedBox(height: 10),
        Card(
          child: Padding(
            padding: const EdgeInsets.all(14),
            child: Column(
              children: [
                SegmentedButton<ThemeMode>(
                  segments: const [
                    ButtonSegment(
                      value: ThemeMode.system,
                      icon: Icon(Icons.brightness_auto_rounded),
                      label: Text('System'),
                    ),
                    ButtonSegment(
                      value: ThemeMode.light,
                      icon: Icon(Icons.light_mode_rounded),
                      label: Text('Light'),
                    ),
                    ButtonSegment(
                      value: ThemeMode.dark,
                      icon: Icon(Icons.dark_mode_rounded),
                      label: Text('Dark'),
                    ),
                  ],
                  selected: {settings.themeMode},
                  onSelectionChanged: (modes) {
                    final mode = modes.first;
                    controller.updateSettings(
                      settings.copyWith(themeMode: mode),
                    );
                    context.read<ThemeNotifier>().setMode(mode);
                  },
                ),
                const SizedBox(height: 10),
                SwitchListTile(
                  contentPadding: EdgeInsets.zero,
                  title: const Text('Auto-save featured topics'),
                  subtitle: const Text(
                      'Bookmark illustrated heritage pages as you read'),
                  value: settings.autoBookmarkKeyPages,
                  onChanged: (value) => controller.updateSettings(
                    settings.copyWith(autoBookmarkKeyPages: value),
                  ),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 20),
        Text(
          'Account security',
          style: Theme.of(context).textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.w700,
              ),
        ),
        const SizedBox(height: 10),
        Card(
          child: Column(
            children: [
              if (!user.isGoogleAccount)
                ListTile(
                  leading: const Icon(Icons.key_rounded),
                  title: const Text('Change password'),
                  subtitle: const Text('Update your Markiva sign-in password'),
                  trailing: const Icon(Icons.chevron_right_rounded),
                  onTap: auth.busy ? null : _changePassword,
                ),
              ListTile(
                leading: const Icon(Icons.shield_outlined),
                title: const Text('Private by design'),
                subtitle: const Text(
                  'Your profile, notes, and progress are stored only on this '
                  'device and separated from other profiles.',
                ),
              ),
              const Divider(height: 1),
              ListTile(
                leading: Icon(Icons.logout_rounded,
                    color: scheme.error.withValues(alpha: 0.85)),
                title: Text(
                  'Sign out',
                  style: TextStyle(color: scheme.error),
                ),
                onTap: auth.busy ? null : auth.signOut,
              ),
              ListTile(
                leading: Icon(Icons.delete_forever_outlined,
                    color: scheme.error),
                title: Text(
                  'Delete profile and data',
                  style: TextStyle(color: scheme.error),
                ),
                subtitle: const Text('Permanently remove this profile and shelf'),
                onTap: auth.busy ? null : _confirmDelete,
              ),
            ],
          ),
        ),
        const SizedBox(height: 14),
        Center(
          child: Text(
            'Member since ${_formatDate(user.createdAt)}',
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  color: scheme.onSurface.withValues(alpha: 0.55),
                ),
          ),
        ),
      ],
    );
  }

  String _formatDate(DateTime date) {
    const months = [
      'Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun',
      'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec',
    ];
    return '${months[date.month - 1]} ${date.day}, ${date.year}';
  }

  Future<void> _guard(Future<void> Function() action) async {
    setState(() => _error = null);
    try {
      await action();
    } on AuthException catch (e) {
      if (mounted) setState(() => _error = e.message);
    } catch (_) {
      if (mounted) setState(() => _error = 'Something went wrong.');
    }
  }

  Future<void> _editDisplayName() async {
    final auth = context.read<AuthController>();
    final controller = TextEditingController(text: auth.currentUser?.displayName ?? '');
    final saved = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Edit display name'),
        content: TextField(
          controller: controller,
          autofocus: true,
          decoration: const InputDecoration(labelText: 'Display name'),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext, false),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(dialogContext, true),
            child: const Text('Save'),
          ),
        ],
      ),
    );
    if (saved == true) {
      await _guard(() => auth.updateProfile(displayName: controller.text));
    }
    controller.dispose();
  }

  Future<void> _changePassword() async {
    final auth = context.read<AuthController>();
    final current = TextEditingController();
    final next = TextEditingController();
    final changed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Change password'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: current,
              obscureText: true,
              decoration: const InputDecoration(labelText: 'Current password'),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: next,
              obscureText: true,
              decoration: const InputDecoration(
                labelText: 'New password',
                helperText: 'At least 8 characters with a letter and a number',
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext, false),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(dialogContext, true),
            child: const Text('Update'),
          ),
        ],
      ),
    );
    if (changed == true) {
      await _guard(
        () => auth.changePassword(
          currentPassword: current.text,
          nextPassword: next.text,
        ),
      );
    }
    current.dispose();
    next.dispose();
  }

  Future<void> _confirmDelete() async {
    final auth = context.read<AuthController>();
    final isPassword = auth.currentUser?.provider == AuthProvider.password;
    final password = TextEditingController();
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Delete profile?'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'This permanently deletes your profile, bookmarks, notes, and '
              'reading progress. This cannot be undone.',
            ),
            if (isPassword) ...[
              const SizedBox(height: 12),
              TextField(
                controller: password,
                obscureText: true,
                decoration: const InputDecoration(labelText: 'Confirm password'),
              ),
            ],
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext, false),
            child: const Text('Cancel'),
          ),
          FilledButton(
            style: FilledButton.styleFrom(
              backgroundColor: Theme.of(dialogContext).colorScheme.error,
            ),
            onPressed: () => Navigator.pop(dialogContext, true),
            child: const Text('Delete'),
          ),
        ],
      ),
    );
    if (confirmed == true) {
      await _guard(
        () => auth.deleteAccount(
          password: isPassword ? password.text : null,
        ),
      );
    }
    password.dispose();
  }
}

class _StatCard extends StatelessWidget {
  const _StatCard({
    required this.icon,
    required this.value,
    required this.label,
  });

  final IconData icon;
  final String value;
  final String label;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Card(
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 8),
        child: Column(
          children: [
            Icon(icon, color: scheme.primary, size: 20),
            const SizedBox(height: 6),
            Text(
              value,
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.w800,
                    color: scheme.primary,
                  ),
            ),
            Text(
              label,
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.labelSmall?.copyWith(
                    color: scheme.onSurface.withValues(alpha: 0.68),
                  ),
            ),
          ],
        ),
      ),
    );
  }
}
