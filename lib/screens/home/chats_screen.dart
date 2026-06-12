import 'package:flutter/material.dart';
import '../../widgets/chat_tile.dart';
import '../../constants/mock_data.dart' as mock;
import '../../models/chat_item.dart';
import 'new_chat_screen.dart';

class ChatsScreen extends StatefulWidget {
  const ChatsScreen({super.key});

  @override
  State<ChatsScreen> createState() => _ChatsScreenState();
}

class _ChatsScreenState extends State<ChatsScreen> {
  String _activeFilter = 'All';
  bool _isSearching = false;
  String _searchQuery = '';
  late TextEditingController _searchController;
  late List<ChatItem> _chats; // mutable list

  @override
  void initState() {
    super.initState();
    _searchController = TextEditingController();
    _chats = List.from(mock.chats); // make a copy
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  List<ChatItem> get filteredChats {
    var filtered = _chats;
    // Apply tab filter (chats vs groups)
    // We’ll handle tabs separately later if needed, for now just return all.
    if (_activeFilter == 'Unread') {
      filtered = filtered.where((c) => c.unreadCount > 0).toList();
    } else if (_activeFilter == 'Official') {
      filtered = filtered.where((c) => c.isOfficial).toList();
    }
    if (_searchQuery.isNotEmpty) {
      filtered = filtered
          .where((c) =>
              c.name.toLowerCase().contains(_searchQuery.toLowerCase()) ||
              c.lastMessage.toLowerCase().contains(_searchQuery.toLowerCase()))
          .toList();
    }
    return filtered;
  }

  void _toggleSearch() {
    setState(() {
      _isSearching = !_isSearching;
      _searchQuery = '';
      _searchController.clear();
    });
  }

  void _markAllAsRead() {
    setState(() {
      for (int i = 0; i < _chats.length; i++) {
        _chats[i] = ChatItem(
          id: _chats[i].id,
          name: _chats[i].name,
          lastMessage: _chats[i].lastMessage,
          time: _chats[i].time,
          avatar: _chats[i].avatar,
          avatarUrl: _chats[i].avatarUrl,
          unreadCount: 0,
          isGroup: _chats[i].isGroup,
          isPinned: _chats[i].isPinned,
          isTyping: _chats[i].isTyping,
          readStatus: _chats[i].readStatus,
          isOfficial: _chats[i].isOfficial,
        );
      }
    });
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('All chats marked as read')),
    );
  }

  void _selectChats() {
    // For now just show a snackbar – you can implement checkboxes later
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Select chats – coming soon!')),
    );
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return DefaultTabController(
      length: 2,
      child: Scaffold(
        appBar: AppBar(
          leading: _isSearching
              ? null
              : IconButton(
                  icon: const Icon(Icons.menu),
                  onPressed: () {},
                ),
          title: _isSearching
              ? TextField(
                  autofocus: true,
                  controller: _searchController,
                  onChanged: (value) => setState(() => _searchQuery = value),
                  decoration: InputDecoration(
                    hintText: 'Search or start new chat',
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    filled: true,
                    fillColor: colors.surface,
                    contentPadding: const EdgeInsets.symmetric(horizontal: 12),
                  ),
                )
              : const Text('Uni-Chat'),
          actions: _isSearching
              ? [
                  IconButton(
                    icon: const Icon(Icons.close),
                    onPressed: _toggleSearch,
                  ),
                ]
              : [
                  IconButton(
                    icon: const Icon(Icons.search),
                    onPressed: _toggleSearch,
                  ),
                  PopupMenuButton<String>(
                    tooltip: 'More options',
                    onSelected: (value) {
                      if (value == 'select') _selectChats();
                      if (value == 'read') _markAllAsRead();
                    },
                    itemBuilder: (context) => [
                      const PopupMenuItem(
                        value: 'select',
                        child: Row(
                          children: [
                            Icon(Icons.checklist, size: 20),
                            SizedBox(width: 8),
                            Text('Select chats'),
                          ],
                        ),
                      ),
                      const PopupMenuItem(
                        value: 'read',
                        child: Row(
                          children: [
                            Icon(Icons.done_all, size: 20),
                            SizedBox(width: 8),
                            Text('Read all'),
                          ],
                        ),
                      ),
                    ],
                  ),
                ],
        ),
        body: Column(
          children: [
            // Tab bar and filter chips (same as before)
            TabBar(
              tabs: const [
                Tab(text: 'Chats'),
                Tab(text: 'Groups'),
              ],
              labelColor: colors.primary,
              unselectedLabelColor: colors.onSurfaceVariant,
              indicatorColor: colors.primary,
              indicatorWeight: 3,
            ),
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 12),
              child: Row(
                children: [
                  _FilterChip(
                    label: 'All',
                    selected: _activeFilter == 'All',
                    onSelected: (val) => setState(() => _activeFilter = 'All'),
                  ),
                  const SizedBox(width: 8),
                  _FilterChip(
                    label: 'Unread',
                    selected: _activeFilter == 'Unread',
                    onSelected: (val) =>
                        setState(() => _activeFilter = 'Unread'),
                  ),
                  const SizedBox(width: 8),
                  _FilterChip(
                    label: 'Official',
                    selected: _activeFilter == 'Official',
                    onSelected: (val) =>
                        setState(() => _activeFilter = 'Official'),
                  ),
                ],
              ),
            ),
            Expanded(
              child: TabBarView(
                children: [
                  _buildChatList(isGroup: false),
                  _buildChatList(isGroup: true),
                ],
              ),
            ),
          ],
        ),
        floatingActionButton: FloatingActionButton(
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const NewChatScreen()),
            );
          },
          backgroundColor: colors.primary,
          child: const Icon(Icons.chat_rounded, color: Colors.white),
        ),
      ),
    );
  }

  Widget _buildChatList({required bool isGroup}) {
    final chats = filteredChats.where((c) => c.isGroup == isGroup).toList();
    return ListView.builder(
      padding: const EdgeInsets.only(bottom: 88),
      itemCount: chats.length,
      itemBuilder: (context, index) => ChatTile(chat: chats[index]),
    );
  }
}

// FilterChip widget (unchanged from before)
class _FilterChip extends StatelessWidget {
  final String label;
  final bool selected;
  final ValueChanged<bool> onSelected;

  const _FilterChip({
    required this.label,
    required this.selected,
    required this.onSelected,
  });

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return FilterChip(
      label: Text(label),
      selected: selected,
      onSelected: onSelected,
      selectedColor: colors.primaryContainer,
      checkmarkColor: colors.primary,
      backgroundColor: colors.surfaceContainer,
      side: BorderSide(color: colors.outlineVariant),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
    );
  }
}