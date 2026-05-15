import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../config/theme.dart';
import '../../../services/auth_service.dart';
import '../../../services/local_bookmarks_service.dart';
import '../../../services/local_application_tracker.dart';

/// 👤 Profile Screen — Auth-integrated with real data
class ProfileScreen extends ConsumerStatefulWidget {
  final bool embedded;
  const ProfileScreen({Key? key, this.embedded = false}) : super(key: key);

  @override
  ConsumerState<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends ConsumerState<ProfileScreen> {
  bool _notificationsEnabled = true;
  String _selectedLanguage = 'English';
  String _selectedUserType = 'Student';

  @override
  Widget build(BuildContext context) {
    final user = ref.watch(currentUserProvider);
    final bookmarks = ref.watch(bookmarkedIdsProvider);
    final tracker = ref.read(applicationTrackerProvider);
    final applied = tracker.getAllApplications();
    final approved =
        applied.where((a) => a.status == ApplicationStatus.approved).length;

    return Scaffold(
      appBar: widget.embedded
          ? null
          : AppBar(title: const Text('My Profile')),
      body: SingleChildScrollView(
        child: Column(
          children: [
            // Profile Header
            Container(
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  colors: [AppColors.primary, AppColors.secondary],
                ),
              ),
              padding: const EdgeInsets.all(24),
              child: Column(
                children: [
                  if (widget.embedded) const SizedBox(height: 40),
                  Container(
                    width: 90,
                    height: 90,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      shape: BoxShape.circle,
                      boxShadow: [AppShadow.large],
                    ),
                    child: Center(
                      child: Text(
                        (user?.firstName ?? 'U')[0].toUpperCase(),
                        style: const TextStyle(
                          fontSize: 36,
                          fontWeight: FontWeight.w700,
                          color: AppColors.primary,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 14),
                  Text(
                    '${user?.firstName ?? ''} ${user?.lastName ?? ''}'.trim().isEmpty
                        ? 'User'
                        : '${user?.firstName ?? ''} ${user?.lastName ?? ''}'.trim(),
                    style: Theme.of(context)
                        .textTheme
                        .displaySmall
                        ?.copyWith(color: Colors.white),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    user?.email ?? 'Not signed in',
                    style: Theme.of(context)
                        .textTheme
                        .bodyMedium
                        ?.copyWith(color: Colors.white70),
                  ),
                ],
              ),
            ),

            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Stats
                  Row(
                    children: [
                      _StatTile(
                          icon: Icons.bookmark_rounded,
                          label: 'Saved',
                          value: '${bookmarks.length}'),
                      const SizedBox(width: 12),
                      _StatTile(
                          icon: Icons.check_circle_rounded,
                          label: 'Applied',
                          value: '${applied.length}'),
                      const SizedBox(width: 12),
                      _StatTile(
                          icon: Icons.trending_up_rounded,
                          label: 'Approved',
                          value: '$approved'),
                    ],
                  ),
                  const SizedBox(height: 28),

                  // User Type
                  Text('Your Role',
                      style: Theme.of(context).textTheme.titleLarge),
                  const SizedBox(height: 10),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: ['Student', 'Farmer', 'Job Seeker', 'Self-Employed']
                        .map((t) => ChoiceChip(
                              label: Text(t),
                              selected: _selectedUserType == t,
                              onSelected: (_) =>
                                  setState(() => _selectedUserType = t),
                            ))
                        .toList(),
                  ),
                  const SizedBox(height: 28),

                  // Preferences
                  Text('Preferences',
                      style: Theme.of(context).textTheme.titleLarge),
                  const SizedBox(height: 10),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text('Push Notifications',
                          style: Theme.of(context).textTheme.bodyMedium),
                      Switch(
                        value: _notificationsEnabled,
                        onChanged: (v) =>
                            setState(() => _notificationsEnabled = v),
                        activeColor: AppColors.primary,
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Text('Language',
                      style: Theme.of(context).textTheme.bodyMedium),
                  const SizedBox(height: 6),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 14),
                    decoration: BoxDecoration(
                      color: AppColors.lightBackground,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: DropdownButton<String>(
                      value: _selectedLanguage,
                      isExpanded: true,
                      underline: const SizedBox(),
                      onChanged: (v) =>
                          setState(() => _selectedLanguage = v ?? 'English'),
                      items: ['English', 'हिन्दी', 'मराठी', 'বাংলা', 'தமிழ்']
                          .map((l) =>
                              DropdownMenuItem(value: l, child: Text(l)))
                          .toList(),
                    ),
                  ),
                  const SizedBox(height: 28),

                  // Actions
                  Text('Account',
                      style: Theme.of(context).textTheme.titleLarge),
                  const SizedBox(height: 10),
                  _ActionButton(
                    icon: Icons.track_changes_rounded,
                    label: 'Track Applications',
                    onTap: () => context.push('/tracker'),
                  ),
                  _ActionButton(
                    icon: Icons.help_rounded,
                    label: 'Help & Support',
                    onTap: () {},
                  ),
                  _ActionButton(
                    icon: Icons.info_rounded,
                    label: 'About GovConnect',
                    onTap: () {},
                  ),
                  _ActionButton(
                    icon: Icons.logout_rounded,
                    label: 'Logout',
                    color: AppColors.error,
                    onTap: () => _showLogoutDialog(context),
                  ),
                  const SizedBox(height: 32),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _showLogoutDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Logout'),
        content: const Text('Are you sure you want to logout?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () async {
              Navigator.pop(ctx);
              final auth = ref.read(authServiceProvider);
              await auth.signOut();
              ref.read(currentUserProvider.notifier).state = null;
              if (mounted) context.go('/login');
            },
            style: ElevatedButton.styleFrom(backgroundColor: AppColors.error),
            child: const Text('Logout'),
          ),
        ],
      ),
    );
  }
}

class _StatTile extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;
  const _StatTile(
      {required this.icon, required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: AppColors.lightBackground,
          borderRadius: BorderRadius.circular(10),
        ),
        child: Column(
          children: [
            Icon(icon, color: AppColors.primary, size: 24),
            const SizedBox(height: 6),
            Text(value, style: Theme.of(context).textTheme.titleLarge),
            Text(label, style: Theme.of(context).textTheme.labelSmall),
          ],
        ),
      ),
    );
  }
}

class _ActionButton extends StatelessWidget {
  final IconData icon;
  final String label;
  final Color color;
  final VoidCallback onTap;
  const _ActionButton({
    required this.icon,
    required this.label,
    this.color = AppColors.primary,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Material(
        color: color.withAlpha(15),
        borderRadius: BorderRadius.circular(10),
        child: InkWell(
          borderRadius: BorderRadius.circular(10),
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.all(14),
            child: Row(
              children: [
                Icon(icon, color: color),
                const SizedBox(width: 14),
                Text(label, style: Theme.of(context).textTheme.bodyMedium),
                const Spacer(),
                Icon(Icons.arrow_forward_ios_rounded,
                    size: 14, color: color),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
