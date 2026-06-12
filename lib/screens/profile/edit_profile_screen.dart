import 'package:flutter/material.dart';
import '../../constants/mock_data.dart';

class EditProfileScreen extends StatefulWidget {
  const EditProfileScreen({super.key});

  @override
  State<EditProfileScreen> createState() => _EditProfileScreenState();
}

class _EditProfileScreenState extends State<EditProfileScreen> {
  final _formKey = GlobalKey<FormState>();
  late TextEditingController _nameController;
  late TextEditingController _departmentController;
  String? _profileImage; // placeholder for selected image path

  @override
  void initState() {
    super.initState();
    _nameController = TextEditingController(text: currentUser.name);
    _departmentController = TextEditingController(text: currentUser.department ?? '');
    _profileImage = currentUser.avatarUrl;
  }

  @override
  void dispose() {
    _nameController.dispose();
    _departmentController.dispose();
    super.dispose();
  }

  void _pickImage() {
    // TODO: integrate image_picker
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Profile photo change – placeholder')),
    );
    // For now, just toggle a dummy change to show interaction
    setState(() {
      _profileImage = _profileImage == null
          ? 'https://lh3.googleusercontent.com/aida-public/AB6AXuBrLdgdAeJ29KBEXqhJERgAXo0RjyovdnS05bFGutTNp2N2JpEx7a3elij5iZ8SG4fDAFcj7WHe5MsHqt1E5JHOoCwc1nMVswE91Jbbg3Vqt3aDvb1zBSGLmNN0ksO_q7yVdVOJUPzTCkUJFJpUIgCOmSDxG_9bGWc_K59Xmul4NqiMxPOUqKiX3YQRxCRo-t3klIcyvpcRlgupKToaM9-T2VHHdrLI9vI5ZoyTESAAWx_sB9-Avl2aX5lsSDupLIZvqhk1SWljLvxf'
          : null;
    });
  }

  void _save() {
    if (_formKey.currentState!.validate()) {
      // TODO: Save to backend / mock data
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Profile updated')),
      );
      Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Edit Profile'),
        actions: [
          TextButton(
            onPressed: _save,
            child: const Text('Save'),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              // Profile photo
              Center(
                child: Stack(
                  children: [
                    CircleAvatar(
                      radius: 60,
                      backgroundColor: colors.surfaceContainerHighest,
                      backgroundImage: _profileImage != null
                          ? NetworkImage(_profileImage!)
                          : null,
                      child: _profileImage == null
                          ? Icon(Icons.person, size: 60, color: colors.onSurfaceVariant)
                          : null,
                    ),
                    Positioned(
                      bottom: 0,
                      right: 0,
                      child: Container(
                        decoration: BoxDecoration(
                          color: colors.primary,
                          shape: BoxShape.circle,
                        ),
                        child: IconButton(
                          icon: const Icon(Icons.camera_alt, color: Colors.white, size: 20),
                          onPressed: _pickImage,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 24),
              TextFormField(
                controller: _nameController,
                decoration: InputDecoration(
                  labelText: 'Full Name',
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                validator: (v) =>
                    v == null || v.trim().isEmpty ? 'Name is required' : null,
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _departmentController,
                decoration: InputDecoration(
                  labelText: 'Faculty / Department',
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}