import 'package:flutter/material.dart';

class AccountScreen extends StatelessWidget {
  const AccountScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Account')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _SectionHeader(title: 'Privacy'),
          _AccountTile(
            icon: Icons.lock_outline,
            title: 'Privacy Settings',
            subtitle: 'Last seen, profile photo, read receipts',
            onTap: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Privacy settings – coming soon')),
              );
            },
          ),
          _AccountTile(
            icon: Icons.block,
            title: 'Blocked Contacts',
            subtitle: 'Manage blocked users',
            onTap: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Blocked contacts – coming soon')),
              );
            },
          ),
          const SizedBox(height: 16),
          _SectionHeader(title: 'Security'),
          _AccountTile(
            icon: Icons.enhanced_encryption,
            title: 'End-to-end Encryption',
            subtitle: 'Messages and calls are encrypted',
            onTap: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Encryption info – coming soon')),
              );
            },
          ),
          _AccountTile(
            icon: Icons.phonelink_lock,
            title: 'Two-Step Verification',
            subtitle: 'Add extra security to your account',
            onTap: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('Two-step verification – coming soon'),
                ),
              );
            },
          ),
          const SizedBox(height: 16),
          _SectionHeader(title: 'Phone Number'),
          _AccountTile(
            icon: Icons.phone_android,
            title: 'Change Number',
            subtitle: 'Update your registered phone number',
            onTap: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Change number – coming soon')),
              );
            },
          ),
        ],
      ),
    );
  }
}

class _SectionHeader extends StatelessWidget {
  final String title;
  const _SectionHeader({required this.title});

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return Padding(
      padding: const EdgeInsets.only(bottom: 8, top: 4),
      child: Text(
        title,
        style: TextStyle(
          fontWeight: FontWeight.w600,
          color: colors.primary,
          fontSize: 14,
          letterSpacing: 0.5,
        ),
      ),
    );
  }
}

class _AccountTile extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  final VoidCallback onTap;

  const _AccountTile({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return Card(
      margin: const EdgeInsets.only(bottom: 4),
      elevation: 0,
      color: colors.surfaceContainerLowest,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: ListTile(
        leading: Icon(icon, color: colors.primary),
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.w600)),
        subtitle: Text(subtitle),
        trailing: const Icon(Icons.chevron_right),
        onTap: onTap,
      ),
    );
  }
}
