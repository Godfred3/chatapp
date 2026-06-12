import 'package:flutter/material.dart';
import '../../widgets/update_card.dart';
import '../../constants/mock_data.dart';

class UniUpdatesScreen extends StatelessWidget {
  const UniUpdatesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final isDesktop = MediaQuery.sizeOf(context).width >= 768;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Uni-Chat'),
        leading: IconButton(icon: const Icon(Icons.menu), onPressed: () {}),
        actions: [IconButton(icon: const Icon(Icons.search), onPressed: () {})],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 120),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header only visible on desktop
            if (isDesktop) ...[
              Text(
                'University Updates',
                style: textTheme.headlineMedium?.copyWith(
                  fontWeight: FontWeight.w700,
                  color: Theme.of(context).colorScheme.primary,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                'Official announcements and news from the administration.',
                style: textTheme.bodyLarge?.copyWith(
                  color: Theme.of(context).colorScheme.onSurfaceVariant,
                ),
              ),
              const SizedBox(height: 24),
            ],
            // List of update cards
            ...updates.asMap().entries.map((entry) {
              final index = entry.key;
              final update = entry.value;
              // Alternate image side for image cards
              final isReversed = index % 2 == 1;
              return Padding(
                padding: const EdgeInsets.only(bottom: 16),
                child: UpdateCard(update: update, isReversed: isReversed),
              );
            }),
          ],
        ),
      ),
      // Admin FAB – only show if user is admin (hardcoded for now)
      floatingActionButton: currentUser.isAdmin
          ? FloatingActionButton.extended(
              onPressed: () {
                // TODO: Post new update
              },
              icon: const Icon(Icons.post_add_rounded),
              label: const Text('Post update'),
            )
          : null,
    );
  }
}
