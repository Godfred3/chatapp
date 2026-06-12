import 'package:flutter/material.dart';
import '../../models/user.dart';
import '../../widgets/initials_avatar.dart';
import '../../constants/mock_data.dart';
import '../profile/edit_profile_screen.dart';
import '../profile/account_screen.dart';
import '../profile/notifications_screen.dart';
import '../profile/security_screen.dart';
import '../profile/help_screen.dart';
import '../admin/admin_dashboard_screen.dart';



class ProfileScreen extends StatefulWidget {
  final ThemeMode themeMode;
  final ValueChanged<ThemeMode> onThemeChanged;

  const ProfileScreen({
    super.key,
    required this.themeMode,
    required this.onThemeChanged,
  });

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  // We'll allow editing the user data locally for demo
  late AppUser _user;

  @override
  void initState() {
    super.initState();
    _user = currentUser;
  }

  void _openEditProfile() async {
    final result = await Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => const EditProfileScreen()),
    );
    // In a real app, we'd refresh data; here we just setState if needed
    if (result != null && result is Map) {
      setState(() {
        // Update mock user fields locally (not persisted)
        _user = AppUser(
          name: result['name'] ?? _user.name,
          email: _user.email,
          about: _user.about,
          avatar: _user.avatar,
          avatarUrl: result['avatarUrl'] ?? _user.avatarUrl,
          department: result['department'] ?? _user.department,
          role: _user.role,
          isAdmin: _user.isAdmin,
        );
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final isDark = widget.themeMode == ThemeMode.dark;

    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.maybePop(context),
        ),
        title: const Text(
          'Profile',
          style: TextStyle(fontWeight: FontWeight.w700),
        ),
        actions: [IconButton(icon: const Icon(Icons.search), onPressed: () {})],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(16, 24, 16, 120),
        child: Column(
          children: [
            // ─── Profile Header ───
            Center(
              child: Column(
                children: [
                  // Avatar with edit button
                  Stack(
                    children: [
                      _buildAvatar(colors),
                      Positioned(
                        bottom: 0,
                        right: 0,
                        child: Container(
                          padding: const EdgeInsets.all(4),
                          decoration: BoxDecoration(
                            color: colors.primary,
                            shape: BoxShape.circle,
                            border: Border.all(color: colors.surface, width: 2),
                          ),
                          child: GestureDetector(
                            onTap: _openEditProfile,
                            child: const Icon(
                              Icons.edit,
                              size: 16,
                              color: Colors.white,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  Text(
                    _user.name,
                    style: textTheme.headlineSmall?.copyWith(
                      fontWeight: FontWeight.w700,
                      color: colors.primary,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    _user.department ?? '',
                    style: textTheme.bodyMedium?.copyWith(
                      color: colors.onSurfaceVariant,
                    ),
                  ),
                  const SizedBox(height: 12),
                  // Faculty verified chip
                  if (_user.role != null)
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 6,
                      ),
                      decoration: BoxDecoration(
                        color: colors.tertiaryFixed,
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(
                            Icons.verified,
                            size: 16,
                            color: colors.onTertiaryFixedVariant,
                          ),
                          const SizedBox(width: 6),
                          Text(
                            _user.role!,
                            style: textTheme.labelMedium?.copyWith(
                              color: colors.onTertiaryFixedVariant,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ],
                      ),
                    ),
                ],
              ),
            ),
            const SizedBox(height: 32),

            // ─── Settings List ───
            _SettingsCard(
              icon: Icons.manage_accounts,
              title: 'Account',
              subtitle: 'Privacy, security, change number',
              onTap: () => Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const AccountScreen()),
              ),
            ),
            _SettingsCard(
              icon: Icons.notifications,
              title: 'Notifications',
              subtitle: 'Message, group & call tones',
              onTap: () => Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const NotificationsScreen()),
              ),
              
            ),

if (_user.isAdmin)
  _SettingsCard(
    icon: Icons.admin_panel_settings,
    title: 'Admin Dashboard',
    subtitle: 'Post updates, manage users, controls',
    iconColor: colors.error,
    iconBgColor: colors.errorContainer,
    onTap: () => Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => const AdminDashboardScreen()),
    ),
  ),

            _SettingsCard(
  icon: Icons.lock,
  title: 'Security',
  subtitle: 'End-to-end encryption details',
  iconColor: colors.tertiary,
  iconBgColor: colors.tertiaryContainer,
  onTap: () => Navigator.push(
    context,
    MaterialPageRoute(builder: (_) => const SecurityScreen()),
  ),
),

            // Dark Mode toggle
            Container(
              margin: const EdgeInsets.only(bottom: 8),
              decoration: BoxDecoration(
                color: colors.surfaceContainerLowest,
                borderRadius: BorderRadius.circular(12),
                boxShadow: [
                  BoxShadow(
                    color: colors.shadow.withOpacity(0.05),
                    blurRadius: 4,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        color: colors.surfaceContainerLow,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Icon(
                        Icons.dark_mode,
                        color: colors.primary,
                        size: 24,
                      ),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Dark Mode',
                            style: textTheme.titleMedium?.copyWith(
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          Text(
                            'Toggle app appearance',
                            style: textTheme.bodyMedium?.copyWith(
                              color: colors.onSurfaceVariant,
                            ),
                          ),
                        ],
                      ),
                    ),
                    Switch(
                      value: isDark,
                      onChanged: (value) {
                        widget.onThemeChanged(
                          value ? ThemeMode.dark : ThemeMode.light,
                        );
                      },
                      activeThumbColor: colors.primary,
                    ),
                  ],
                ),
              ),
            ),

            
            _SettingsCard(
  icon: Icons.help,
  title: 'Help',
  subtitle: 'Help center, contact us, privacy policy',
  onTap: () => Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => const HelpScreen())),
),

            const SizedBox(height: 8),

            // Logout button
            Container(
              width: double.infinity,
              margin: const EdgeInsets.only(top: 4),
              decoration: BoxDecoration(
                color: colors.errorContainer,
                borderRadius: BorderRadius.circular(12),
              ),
              child: ListTile(
                leading: Icon(Icons.logout, color: colors.onErrorContainer),
                title: Text(
                  'Log out',
                  style: TextStyle(
                    color: colors.onErrorContainer,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                onTap: () {
                  Navigator.pushNamedAndRemoveUntil(
                    context,
                    '/auth',
                    (_) => false,
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildAvatar(ColorScheme colors) {
    if (_user.avatarUrl != null && _user.avatarUrl!.isNotEmpty) {
      return ClipOval(
        child: Image.network(
          _user.avatarUrl!,
          width: 96,
          height: 96,
          fit: BoxFit.cover,
          errorBuilder: (_, _, _) =>
              InitialsAvatar(text: _user.avatar, radius: 48),
        ),
      );
    }
    return InitialsAvatar(text: _user.avatar, radius: 48);
  }
}

class _SettingsCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  final Color? iconColor;
  final Color? iconBgColor;
  final VoidCallback? onTap;

  const _SettingsCard({
    required this.icon,
    required this.title,
    required this.subtitle,
    this.iconColor,
    this.iconBgColor,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Card(
      elevation: 0,
      margin: const EdgeInsets.only(bottom: 8),
      color: colors.surfaceContainerLowest,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        leading: Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: iconBgColor ?? colors.surfaceContainerLow,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Icon(icon, color: iconColor ?? colors.primary, size: 24),
        ),
        title: Text(
          title,
          style: textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w600),
        ),
        subtitle: Text(
          subtitle,
          style: textTheme.bodyMedium?.copyWith(color: colors.onSurfaceVariant),
        ),
        trailing: Icon(Icons.chevron_right, color: colors.onSurfaceVariant),
        onTap: onTap,
      ),
    );
  }
}
