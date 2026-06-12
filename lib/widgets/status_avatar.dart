import 'package:flutter/material.dart';
import '../models/status_item.dart';
import 'initials_avatar.dart';

class StatusAvatar extends StatelessWidget {
  final StatusItem status;
  const StatusAvatar({super.key, required this.status});

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final ringColor = status.isViewed
        ? colors.outlineVariant
        : colors.secondary; // green gradient ring

    return Container(
      padding: const EdgeInsets.all(3),
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        border: Border.all(
          color: ringColor,
          width: 2.5,
        ),
      ),
      child: _buildAvatar(colors),
    );
  }

  Widget _buildAvatar(ColorScheme colors) {
    if (status.avatarUrl != null && status.avatarUrl!.isNotEmpty) {
      return ClipOval(
        child: Image.network(
          status.avatarUrl!,
          width: 46, // avatar-size minus padding
          height: 46,
          fit: BoxFit.cover,
          errorBuilder: (_, _, _) =>
              InitialsAvatar(text: status.avatar, radius: 23),
          loadingBuilder: (_, child, loadingProgress) {
            if (loadingProgress == null) return child;
            return InitialsAvatar(text: status.avatar, radius: 23);
          },
        ),
      );
    }
    return InitialsAvatar(text: status.avatar, radius: 23);
  }
}