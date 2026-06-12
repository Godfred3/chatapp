import 'package:flutter/material.dart';
import '../../models/status_item.dart';
import '../../widgets/status_avatar.dart';
import '../../constants/mock_data.dart';
import '../status/create_text_status_screen.dart';
import '../status/create_media_status_screen.dart';

class StatusScreen extends StatelessWidget {
  const StatusScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    // Separate recent (unviewed) and viewed statuses
    final myStatus = statuses.first; // "My Status"
    final recent = statuses.skip(1).where((s) => !s.isViewed).toList();
    final viewed = statuses.where((s) => s.isViewed).toList();

    return Scaffold(
      appBar: AppBar(
        leading: IconButton(icon: const Icon(Icons.menu), onPressed: () {}),
        title: const Text(
          'Uni-Chat',
          style: TextStyle(fontWeight: FontWeight.w700),
        ),
        actions: [IconButton(icon: const Icon(Icons.search), onPressed: () {})],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 120),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // My Status
            _MyStatusTile(status: myStatus),
            const Divider(height: 24),

            // Recent updates
            if (recent.isNotEmpty) ...[
              Padding(
                padding: const EdgeInsets.only(left: 4, bottom: 8),
                child: Text(
                  'Recent updates',
                  style: textTheme.labelMedium?.copyWith(
                    color: colors.onSurfaceVariant,
                    letterSpacing: 1.2,
                  ),
                ),
              ),
              ...recent.map((status) => _StatusTile(status: status)),
            ],

            // Viewed updates
            if (viewed.isNotEmpty) ...[
              const SizedBox(height: 8),
              Padding(
                padding: const EdgeInsets.only(left: 4, bottom: 8),
                child: Text(
                  'Viewed updates',
                  style: textTheme.labelMedium?.copyWith(
                    color: colors.onSurfaceVariant,
                    letterSpacing: 1.2,
                  ),
                ),
              ),
              ...viewed.map((status) => _StatusTile(status: status)),
            ],
          ],
        ),
      ),
      // Stacked FABs
      floatingActionButton: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Small text status button
          FloatingActionButton.small(
            heroTag: 'text_status',
            backgroundColor: colors.surfaceContainerHighest,
            foregroundColor: colors.onSurfaceVariant,
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => const CreateTextStatusScreen(),
                ),
              );
            },
            child: const Icon(Icons.edit_rounded, size: 20),
          ),
          const SizedBox(height: 16),
          // Large camera status button
          FloatingActionButton(
            heroTag: 'camera_status',
            backgroundColor: colors.primary,
            foregroundColor: colors.onPrimary,
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => const CreateMediaStatusScreen(),
                ),
              );
            },
            child: const Icon(Icons.photo_camera_rounded, size: 28),
          ),
        ],
      ),
    );
  }
}

// ... _MyStatusTile and _StatusTile remain unchanged
class _MyStatusTile extends StatelessWidget {
  final StatusItem status;
  const _MyStatusTile({required this.status});

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return ListTile(
      contentPadding: EdgeInsets.zero,
      leading: Stack(
        children: [
          StatusAvatar(status: status),
          Positioned(
            bottom: 0,
            right: 0,
            child: Container(
              width: 20,
              height: 20,
              decoration: BoxDecoration(
                color: colors.primary,
                shape: BoxShape.circle,
                border: Border.all(color: colors.surface, width: 2),
              ),
              child: const Icon(Icons.add, size: 14, color: Colors.white),
            ),
          ),
        ],
      ),
      title: const Text(
        'My Status',
        style: TextStyle(fontWeight: FontWeight.w600),
      ),
      subtitle: Text(
        status.time,
        style: TextStyle(color: colors.onSurfaceVariant),
      ),
      onTap: () {
        // Add status
      },
    );
  }
}

class _StatusTile extends StatelessWidget {
  final StatusItem status;
  const _StatusTile({required this.status});

  @override
  Widget build(BuildContext context) {
    return ListTile(
      contentPadding: EdgeInsets.zero,
      leading: StatusAvatar(status: status),
      title: Text(
        status.name,
        style: const TextStyle(fontWeight: FontWeight.w600),
      ),
      subtitle: Text(status.time),
      onTap: () {
        // View status
      },
    );
  }
}
