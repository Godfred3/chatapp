import 'package:flutter/material.dart';

class SecurityScreen extends StatelessWidget {
  const SecurityScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Security'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Title icon
            Center(
              child: Icon(
                Icons.enhanced_encryption_rounded,
                size: 64,
                color: colors.primary,
              ),
            ),
            const SizedBox(height: 24),
            Text(
              'End‑to‑End Encryption',
              style: textTheme.headlineSmall?.copyWith(
                fontWeight: FontWeight.w700,
                color: colors.primary,
              ),
            ),
            const SizedBox(height: 12),
            Text(
              'Uni‑Chat protects your personal messages, group chats, status updates, and calls with end‑to‑end encryption. '
              'Only you and the person you’re communicating with can read or listen to what is sent. '
              'Nobody in between, not even Uni‑Chat, can access the content.',
              style: textTheme.bodyLarge,
            ),
            const SizedBox(height: 16),
            Divider(color: colors.outlineVariant),
            const SizedBox(height: 16),
            _DetailRow(
              icon: Icons.message,
              title: 'Messages',
              subtitle:
                  'Every text message is encrypted with a unique lock and key pair. Only the sender and receiver have the keys.',
            ),
            const SizedBox(height: 16),
            _DetailRow(
              icon: Icons.call,
              title: 'Voice & Video Calls',
              subtitle:
                  'Calls are encrypted in transit using the same strong encryption protocol, ensuring your conversations stay private.',
            ),
            const SizedBox(height: 16),
            _DetailRow(
              icon: Icons.lock_clock,
              title: 'Status Updates',
              subtitle:
                  'Your status (text, photo, video) is stored encrypted and only shared with your selected contacts for the duration you choose.',
            ),
            const SizedBox(height: 24),
            Text(
              'How It Works',
              style: textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.w600,
                color: colors.primary,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              'When you install Uni‑Chat, your device generates a public/private key pair. '
              'Your public key is shared with your contacts when you start a conversation. '
              'Messages are encrypted using the recipient’s public key and can only be decrypted with the matching private key. '
              'Your private key never leaves your device, ensuring complete privacy.',
              style: textTheme.bodyMedium,
            ),
            const SizedBox(height: 16),
            Text(
              'Security tips: Always keep your app updated, use a strong device lock screen, and verify security codes with important contacts.',
              style: textTheme.bodyMedium?.copyWith(
                fontStyle: FontStyle.italic,
                color: colors.onSurfaceVariant,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _DetailRow extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  const _DetailRow({
    required this.icon,
    required this.title,
    required this.subtitle,
  });

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(icon, size: 28, color: colors.primary),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: const TextStyle(
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                subtitle,
                style: TextStyle(
                  color: colors.onSurfaceVariant,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}