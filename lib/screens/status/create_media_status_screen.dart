import 'package:flutter/material.dart';

class CreateMediaStatusScreen extends StatefulWidget {
  const CreateMediaStatusScreen({super.key});

  @override
  State<CreateMediaStatusScreen> createState() => _CreateMediaStatusScreenState();
}

class _CreateMediaStatusScreenState extends State<CreateMediaStatusScreen> {
  String? _mediaPath; // in real app this would be a file path
  bool _isVideo = false;

  void _pickFromCamera() {
    // TODO: Integrate image_picker
    setState(() {
      _mediaPath = 'camera_image'; // placeholder
      _isVideo = false;
    });
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Camera picked – placeholder')),
    );
  }

  void _pickFromGallery() {
    // TODO: Integrate image_picker
    setState(() {
      _mediaPath = 'gallery_image'; // placeholder
      _isVideo = false;
    });
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Gallery picked – placeholder')),
    );
  }

  void _postStatus() {
    if (_mediaPath != null) {
      // TODO: Upload media and post status
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Media status posted!')),
      );
      Navigator.pop(context);
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please select an image or video')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text('New Media Status'),
        leading: IconButton(
          icon: const Icon(Icons.close),
          onPressed: () => Navigator.pop(context),
        ),
        actions: [
          TextButton(
            onPressed: _postStatus,
            child: const Text('Post'),
          ),
        ],
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            if (_mediaPath != null) ...[
              // Preview placeholder
              Container(
                width: 200,
                height: 200,
                decoration: BoxDecoration(
                  color: colors.surfaceContainerHighest,
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Icon(
                  _isVideo ? Icons.videocam : Icons.image,
                  size: 64,
                  color: colors.onSurfaceVariant,
                ),
              ),
              const SizedBox(height: 16),
              Text('Preview'),
            ] else ...[
              Icon(
                Icons.add_photo_alternate,
                size: 64,
                color: colors.onSurfaceVariant,
              ),
              const SizedBox(height: 16),
              Text(
                'Tap a button below to add media',
                style: textTheme.bodyLarge?.copyWith(
                  color: colors.onSurfaceVariant,
                ),
              ),
            ],
            const SizedBox(height: 32),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ElevatedButton.icon(
                  onPressed: _pickFromCamera,
                  icon: const Icon(Icons.camera_alt),
                  label: const Text('Camera'),
                ),
                const SizedBox(width: 16),
                ElevatedButton.icon(
                  onPressed: _pickFromGallery,
                  icon: const Icon(Icons.photo_library),
                  label: const Text('Gallery'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}