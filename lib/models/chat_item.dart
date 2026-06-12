class ChatItem {
  final String id;
  final String name;
  final String lastMessage;
  final String time;
  final String avatar; // initials fallback
  final String? avatarUrl; // optional network image
  final int unreadCount;
  final bool isGroup;
  final bool isPinned;
  final bool isTyping;
  final String? readStatus; // 'sent', 'delivered', 'read', null for groups / no receipt
  final bool isOfficial; // for university announcements

  const ChatItem({
    required this.id,
    required this.name,
    required this.lastMessage,
    required this.time,
    required this.avatar,
    this.avatarUrl,
    required this.unreadCount,
    required this.isGroup,
    this.isPinned = false,
    this.isTyping = false,
    this.readStatus,
    this.isOfficial = false,
  });
}