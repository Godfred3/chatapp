import 'package:flutter/material.dart';
import '../../models/chat_item.dart';
import '../../widgets/initials_avatar.dart';
import '../../widgets/message_bubble.dart';

class ChatRoomScreen extends StatelessWidget {
  final ChatItem chat;
  const ChatRoomScreen({super.key, required this.chat});

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(
        titleSpacing: 0,
        title: Row(
          children: [
            InitialsAvatar(
              text: chat.avatar,
              isGroup: chat.isGroup,
              radius: 18,
            ),
            const SizedBox(width: 10),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(chat.name,
                      maxLines: 1, overflow: TextOverflow.ellipsis),
                  Text(
                    chat.isGroup ? '12 members, 4 online' : 'online',
                    style: Theme.of(context).textTheme.labelSmall,
                  ),
                ],
              ),
            ),
          ],
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.videocam_outlined),
            onPressed: () {},
          ),
          IconButton(
            icon: const Icon(Icons.call_outlined),
            onPressed: () {},
          ),
          PopupMenuButton<String>(
            itemBuilder: (context) => const [
              PopupMenuItem(value: 'view', child: Text('View contact')),
              PopupMenuItem(
                  value: 'media', child: Text('Media, links, and docs')),
              PopupMenuItem(
                  value: 'mute', child: Text('Mute notifications')),
            ],
          ),
        ],
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView(
              reverse: true,
              padding: const EdgeInsets.all(16),
              children: [
                MessageBubble(
                  text: 'Sure, I will send it after class.',
                  isMine: true,
                  time: '10:42',
                ),
                MessageBubble(
                  text: chat.lastMessage,
                  isMine: false,
                  time: '10:40',
                ),
                Center(
                  child: Container(
                    margin: const EdgeInsets.symmetric(vertical: 12),
                    padding: const EdgeInsets.symmetric(
                        horizontal: 12, vertical: 8),
                    decoration: BoxDecoration(
                      color: colors.surfaceContainerHighest,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Text(
                      'Messages and calls are end-to-end encrypted.',
                      style: Theme.of(context).textTheme.labelSmall,
                    ),
                  ),
                ),
              ],
            ),
          ),
          SafeArea(
            top: false,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 6),
              child: Row(
                children: [
                  IconButton(
                    icon: const Icon(Icons.attach_file_rounded),
                    onPressed: () {},
                    color: colors.onSurfaceVariant,
                  ),
                  Expanded(
                    child: TextField(
                      minLines: 1,
                      maxLines: 4,
                      style: const TextStyle(fontSize: 15),
                      decoration: InputDecoration(
                        hintText: 'Message',
                        filled: true,
                        fillColor: colors.surfaceContainerHighest,
                        contentPadding: const EdgeInsets.symmetric(
                            horizontal: 16, vertical: 10),
                        prefixIcon: const Icon(Icons.emoji_emotions_outlined,
                            color: Color(0xFF667781)),
                        suffixIcon: const Icon(Icons.camera_alt_outlined,
                            color: Color(0xFF667781)),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(24),
                          borderSide: BorderSide.none,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 4),
                  FloatingActionButton.small(
                    onPressed: () {},
                    backgroundColor: const Color(0xFF00A884),
                    child:
                        const Icon(Icons.mic_rounded, color: Colors.white),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}