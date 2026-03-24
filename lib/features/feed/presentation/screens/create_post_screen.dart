import 'package:flutter/material.dart';
import 'package:myapp/core/app_theme.dart';

class CreatePostScreen extends StatefulWidget {
  const CreatePostScreen({super.key});

  @override
  State<CreatePostScreen> createState() => _CreatePostScreenState();
}

class _CreatePostScreenState extends State<CreatePostScreen> {
  final _titleController = TextEditingController();
  final _bodyController = TextEditingController();
  String? _selectedCommunity;
  String _selectedFlair = 'Discussion';
  
  final List<String> _communities = ['r/WebDevelopment', 'r/Photography', 'r/Fitness'];
  final List<String> _flairs = ['Question', 'Discussion', 'Help', 'Project', 'Meetup'];

  @override
  void dispose() {
    _titleController.dispose();
    _bodyController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.close),
          onPressed: () {
            if (_titleController.text.isNotEmpty || _bodyController.text.isNotEmpty) {
              _showDiscardDialog();
            } else {
              Navigator.pop(context);
            }
          },
        ),
        title: const Text('Create Post'),
        actions: [
          TextButton(
            onPressed: (_titleController.text.isNotEmpty && _selectedCommunity != null) 
              ? () {
                // TODO: Submit post
                Navigator.pop(context);
              }
              : null,
            child: Text(
              'Post',
              style: TextStyle(
                fontWeight: FontWeight.bold,
                color: (_titleController.text.isNotEmpty && _selectedCommunity != null)
                    ? AppTheme.primaryBlue
                    : Colors.grey,
              ),
            ),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Select Community', style: TextStyle(fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            DropdownButtonFormField<String>(
              value: _selectedCommunity,
              hint: const Text('Choose a community'),
              items: _communities.map((c) => DropdownMenuItem(value: c, child: Text(c))).toList(),
              onChanged: (val) => setState(() => _selectedCommunity = val),
              decoration: const InputDecoration(contentPadding: EdgeInsets.symmetric(horizontal: 12)),
            ),
            const SizedBox(height: 24),
            const Text('Select Flair', style: TextStyle(fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            SizedBox(
              height: 40,
              child: ListView(
                scrollDirection: Axis.horizontal,
                children: _flairs.map((flair) {
                  final isSelected = _selectedFlair == flair;
                  return Padding(
                    padding: const EdgeInsets.only(right: 8.0),
                    child: ChoiceChip(
                      label: Text(flair),
                      selected: isSelected,
                      onSelected: (selected) {
                        if (selected) setState(() => _selectedFlair = flair);
                      },
                    ),
                  );
                }).toList(),
              ),
            ),
            const SizedBox(height: 24),
            TextField(
              controller: _titleController,
              onChanged: (_) => setState(() {}),
              maxLength: 300,
              decoration: const InputDecoration(
                hintText: 'Enter post title...',
                labelText: 'Title',
                alignLabelWithHint: true,
              ),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: _bodyController,
              maxLines: 8,
              minLines: 5,
              decoration: const InputDecoration(
                hintText: 'What would you like to discuss? (supports markdown)',
                labelText: 'Body (Optional)',
                alignLabelWithHint: true,
              ),
            ),
            const SizedBox(height: 24),
            Row(
              children: [
                _buildAttachmentButton(Icons.camera_alt_outlined, 'Add Image'),
                const SizedBox(width: 16),
                _buildAttachmentButton(Icons.location_on_outlined, 'Add Location'),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildAttachmentButton(IconData icon, String label) {
    return InkWell(
      onTap: () {},
      child: Row(
        children: [
          Icon(icon, color: AppTheme.primaryBlue),
          const SizedBox(width: 4),
          Text(label, style: const TextStyle(color: AppTheme.primaryBlue, fontWeight: FontWeight.bold)),
        ],
      ),
    );
  }

  void _showDiscardDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Discard post?'),
        content: const Text('You will lose the content you have entered.'),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text('Keep Editing')),
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              Navigator.pop(context);
            },
            child: const Text('Discard', style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );
  }
}
