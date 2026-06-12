import 'package:flutter/material.dart';
import '../models/chat_item.dart';
import 'initials_avatar.dart';
import '../screens/chat_room/chat_room_screen.dart';

class ChatTile extends StatelessWidget {
  final ChatItem chat;
  const ChatTile({super.key, required this.chat});

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final isUnread = chat.unreadCount > 0;

    return ListTile(
      leading: _buildAvatar(colors),
      title: Row(
        children: [
          Expanded(
            child: Text(
              chat.name,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                fontWeight: isUnread ? FontWeight.w700 : FontWeight.w500,
              ),
            ),
          ),
          if (chat.isPinned)
            Icon(Icons.push_pin_rounded,
                size: 14, color: colors.onSurfaceVariant),
        ],
      ),
      subtitle: Row(
        children: [
          if (!chat.isGroup) _buildReceiptIcon(colors),
          if (!chat.isGroup) const SizedBox(width: 2),
          Expanded(
            child: chat.isTyping
                ? Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        'Typing',
                        style: TextStyle(
                          color: colors.secondary,
                          fontStyle: FontStyle.italic,
                        ),
                      ),
                      const SizedBox(width: 4),
                      SizedBox(
                        width: 20,
                        height: 12,
                        child: _TypingDots(color: colors.secondary),
                      ),
                    ],
                  )
                : Text(
                    chat.lastMessage,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
          ),
        ],
      ),
      trailing: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          Text(
            chat.time,
            style: Theme.of(context).textTheme.labelSmall?.copyWith(
                  color:
                      isUnread ? colors.primary : colors.onSurfaceVariant,
                ),
          ),
          const SizedBox(height: 6),
          if (isUnread)
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
              decoration: BoxDecoration(
                color: colors.primary,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Text(
                '${chat.unreadCount}',
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                ),
              ),
            )
          else
            const SizedBox.shrink(),
        ],
      ),
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => ChatRoomScreen(chat: chat)),
        );
      },
    );
  }

  Widget _buildAvatar(ColorScheme colors) {
    if (chat.isOfficial) {
      // Official announcements – use campaign icon
      return CircleAvatar(
        radius: 24,
        backgroundColor: colors.surfaceTint,
        child: Icon(Icons.campaign, color: colors.onPrimary, size: 24),
      );
    }
    if (chat.avatarUrl != null && chat.avatarUrl!.isNotEmpty) {
      return ClipOval(
        child: Image.network(
          chat.avatarUrl!,
          width: 48,
          height: 48,
          fit: BoxFit.cover,
          errorBuilder: (_, _, _) =>
              InitialsAvatar(text: chat.avatar, isGroup: chat.isGroup),
          loadingBuilder: (_, child, loadingProgress) {
            if (loadingProgress == null) return child;
            return InitialsAvatar(text: chat.avatar, isGroup: chat.isGroup);
          },
        ),
      );
    }
    return InitialsAvatar(text: chat.avatar, isGroup: chat.isGroup);
  }

  Widget _buildReceiptIcon(ColorScheme colors) {
    switch (chat.readStatus) {
      case 'read':
        return const Icon(Icons.done_all_rounded,
            size: 16, color: Color(0xFF00A884)); // WhatsApp blue
      case 'delivered':
        return const Icon(Icons.done_all_rounded,
            size: 16, color: Colors.grey);
      case 'sent':
        return const Icon(Icons.done_rounded, size: 16, color: Colors.grey);
      default:
        return const SizedBox.shrink();
    }
  }
}

// Simple animated typing dots
class _TypingDots extends StatefulWidget {
  final Color color;
  const _TypingDots({required this.color});

  @override
  State<_TypingDots> createState() => _TypingDotsState();
}

class _TypingDotsState extends State<_TypingDots>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 600),
    )..repeat(reverse: true);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, _) {
        return Row(
          mainAxisSize: MainAxisSize.min,
          children: List.generate(3, (index) {
            final delay = index * 0.2;
            final dotOpacity =
                ((_controller.value - delay).clamp(0.0, 1.0) * 2).clamp(0.0, 1.0);
            return Opacity(
              opacity: dotOpacity,
              child: Container(
                width: 4,
                height: 4,
                margin: const EdgeInsets.symmetric(horizontal: 1),
                decoration: BoxDecoration(
                  color: widget.color,
                  shape: BoxShape.circle,
                ),
              ),
            );
          }),
        );
      },
    );
  }
}