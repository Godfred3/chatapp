import 'package:flutter/material.dart';
import '../../constants/mock_data.dart' as mock;
import '../../models/uni_update.dart';

class AdminDashboardScreen extends StatefulWidget {
  const AdminDashboardScreen({super.key});

  @override
  State<AdminDashboardScreen> createState() => _AdminDashboardScreenState();
}

class _AdminDashboardScreenState extends State<AdminDashboardScreen> {
  final _formKey = GlobalKey<FormState>();
  final _titleController = TextEditingController();
  final _bodyController = TextEditingController();
  String _selectedTag = 'Academic';
  String? _imageUrl;
  late List<UniUpdate> _updates; // local mutable copy

  @override
  void initState() {
    super.initState();
    // Copy mock data so changes are session‑only
    _updates = mock.updates.map((u) => u).toList();
  }

  @override
  void dispose() {
    _titleController.dispose();
    _bodyController.dispose();
    super.dispose();
  }

  void _postUpdate() {
    if (_formKey.currentState!.validate()) {
      final newUpdate = UniUpdate(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        title: _titleController.text.trim(),
        body: _bodyController.text.trim(),
        time: 'Just now',
        tag: _selectedTag,
        imageUrl: _imageUrl,
        isTextOnly: _imageUrl == null || _imageUrl!.isEmpty,
      );
      setState(() {
        _updates.insert(0, newUpdate);
      });
      _clearForm();
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Update posted successfully')),
      );
    }
  }

  void _editUpdate(UniUpdate update) {
    final titleCtrl = TextEditingController(text: update.title);
    final bodyCtrl = TextEditingController(text: update.body);
    String tag = update.tag;
    String? imageUrl = update.imageUrl;

    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Edit Update'),
        content: SingleChildScrollView(
          child: Column(
            children: [
              TextField(
                controller: titleCtrl,
                decoration: const InputDecoration(labelText: 'Title'),
              ),
              TextField(
                controller: bodyCtrl,
                decoration: const InputDecoration(labelText: 'Body'),
                maxLines: 3,
              ),
              DropdownButtonFormField<String>(
                initialValue: tag,
                items: ['Academic', 'Campus', 'Finance', 'Event', 'Other']
                    .map((t) => DropdownMenuItem(value: t, child: Text(t)))
                    .toList(),
                onChanged: (val) => tag = val!,
                decoration: const InputDecoration(labelText: 'Tag'),
              ),
              TextField(
                decoration: const InputDecoration(
                  labelText: 'Image URL (optional)',
                  hintText: 'https://...',
                ),
                controller: TextEditingController(text: imageUrl ?? ''),
                onChanged: (val) => imageUrl = val.isEmpty ? null : val,
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () {
              setState(() {
                final index = _updates.indexWhere((u) => u.id == update.id);
                if (index != -1) {
                  _updates[index] = UniUpdate(
                    id: update.id,
                    title: titleCtrl.text,
                    body: bodyCtrl.text,
                    time: update.time,
                    tag: tag,
                    imageUrl: imageUrl,
                    isTextOnly: imageUrl?.isEmpty ?? true,
                  );
                }
              });
              Navigator.pop(ctx);
            },
            child: const Text('Save'),
          ),
        ],
      ),
    );
  }

  void _deleteUpdate(UniUpdate update) {
    setState(() {
      _updates.removeWhere((u) => u.id == update.id);
    });
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(const SnackBar(content: Text('Update deleted')));
  }

  void _clearForm() {
    _titleController.clear();
    _bodyController.clear();
    _imageUrl = null;
    setState(() {}); // refresh form
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Admin Dashboard'),
        actions: [
          IconButton(
            icon: const Icon(Icons.person),
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Manage Users – coming soon')),
              );
            },
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ─── Post New Update Section ───
            Text(
              'Post New Update',
              style: textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.w600,
                color: colors.primary,
              ),
            ),
            const SizedBox(height: 16),
            Card(
              elevation: 0,
              color: colors.surfaceContainerLowest,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
                side: BorderSide(color: colors.outlineVariant),
              ),
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Form(
                  key: _formKey,
                  child: Column(
                    children: [
                      TextFormField(
                        controller: _titleController,
                        decoration: const InputDecoration(
                          labelText: 'Title',
                          border: OutlineInputBorder(),
                        ),
                        validator: (v) =>
                            v == null || v.trim().isEmpty ? 'Required' : null,
                      ),
                      const SizedBox(height: 12),
                      TextFormField(
                        controller: _bodyController,
                        maxLines: 4,
                        decoration: const InputDecoration(
                          labelText: 'Body',
                          border: OutlineInputBorder(),
                        ),
                        validator: (v) =>
                            v == null || v.trim().isEmpty ? 'Required' : null,
                      ),
                      const SizedBox(height: 12),
                      Row(
                        children: [
                          Expanded(
                            child: DropdownButtonFormField<String>(
                              initialValue: _selectedTag,
                              items:
                                  [
                                        'Academic',
                                        'Campus',
                                        'Finance',
                                        'Event',
                                        'Other',
                                      ]
                                      .map(
                                        (t) => DropdownMenuItem(
                                          value: t,
                                          child: Text(t),
                                        ),
                                      )
                                      .toList(),
                              onChanged: (val) =>
                                  setState(() => _selectedTag = val!),
                              decoration: const InputDecoration(
                                labelText: 'Tag',
                                border: OutlineInputBorder(),
                              ),
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: TextFormField(
                              decoration: const InputDecoration(
                                labelText: 'Image URL (optional)',
                                hintText: 'https://...',
                                border: OutlineInputBorder(),
                              ),
                              onChanged: (val) =>
                                  _imageUrl = val.isEmpty ? null : val,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 16),
                      SizedBox(
                        width: double.infinity,
                        child: FilledButton.icon(
                          onPressed: _postUpdate,
                          icon: const Icon(Icons.post_add),
                          label: const Text('Post Update'),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            const SizedBox(height: 24),

            // ─── Manage Updates Section ───
            Text(
              'Manage Updates',
              style: textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.w600,
                color: colors.primary,
              ),
            ),
            const SizedBox(height: 12),
            if (_updates.isEmpty)
              Card(
                elevation: 0,
                color: colors.surfaceContainerLowest,
                child: const Padding(
                  padding: EdgeInsets.all(16),
                  child: Text('No updates yet.'),
                ),
              )
            else
              ..._updates.map(
                (update) => Card(
                  elevation: 0,
                  margin: const EdgeInsets.only(bottom: 8),
                  color: colors.surfaceContainerLowest,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: ListTile(
                    leading: update.imageUrl != null
                        ? ClipRRect(
                            borderRadius: BorderRadius.circular(8),
                            child: Image.network(
                              update.imageUrl!,
                              width: 48,
                              height: 48,
                              fit: BoxFit.cover,
                            ),
                          )
                        : Icon(Icons.article, color: colors.primary),
                    title: Text(
                      update.title,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    subtitle: Text('${update.tag} · ${update.time}'),
                    trailing: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        IconButton(
                          icon: const Icon(Icons.edit, size: 20),
                          onPressed: () => _editUpdate(update),
                        ),
                        IconButton(
                          icon: const Icon(Icons.delete, size: 20),
                          onPressed: () => _deleteUpdate(update),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            const SizedBox(height: 24),

            // ─── App Controls Section ───
            Text(
              'App Controls',
              style: textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.w600,
                color: colors.primary,
              ),
            ),
            const SizedBox(height: 12),
            _ControlButton(
              icon: Icons.people,
              label: 'Manage Users',
              onTap: () => ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('User management – coming soon')),
              ),
            ),
            _ControlButton(
              icon: Icons.campaign,
              label: 'Broadcast Message',
              onTap: () => ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Broadcast – coming soon')),
              ),
            ),
            _ControlButton(
              icon: Icons.analytics,
              label: 'View Reports',
              onTap: () => ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Reports – coming soon')),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ControlButton extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback onTap;

  const _ControlButton({
    required this.icon,
    required this.label,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return Card(
      elevation: 0,
      margin: const EdgeInsets.only(bottom: 8),
      color: colors.surfaceContainerLowest,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: ListTile(
        leading: Icon(icon, color: colors.primary),
        title: Text(label),
        trailing: const Icon(Icons.chevron_right),
        onTap: onTap,
      ),
    );
  }
}
