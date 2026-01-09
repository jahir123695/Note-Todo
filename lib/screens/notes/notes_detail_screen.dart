import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../providers/notes_provider.dart';

class NotesDetailsScreen extends StatefulWidget {
  final int getIndex;

  const NotesDetailsScreen({super.key, required this.getIndex});

  @override
  State<NotesDetailsScreen> createState() => _NotesDetailsScreenState();
}

class _NotesDetailsScreenState extends State<NotesDetailsScreen> {
  @override
  void initState() {
    super.initState();
    final provider = context.read<UserDataProvider>();
    provider.editTitleController.addListener(provider.validateDetailsInput);
    provider.editDescController.addListener(provider.validateDetailsInput);
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<UserDataProvider>();
    final theme = Theme.of(context);
    final note = provider.allDataList[widget.getIndex];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Edit Note'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () {
            provider.editUserData(note['id'], context);
          },
        ),
        actions: [
          IconButton(
            icon: const Icon(CupertinoIcons.clear),
            onPressed: () => _showClearDialog(context, provider),
          ),
        ],
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _sectionTitle('Title', theme),
              const SizedBox(height: 6),
              _titleField(provider, theme),

              const SizedBox(height: 20),

              _sectionTitle('Description', theme),
              const SizedBox(height: 6),
              _descriptionField(provider, theme),

              const SizedBox(height: 30),

              SizedBox(
                width: double.infinity,
                height: 48,
                child: ElevatedButton(
                  onPressed: provider.isDetailsScreenButtonEnabled
                      ? () {
                          provider.editUserData(note['id'], context);
                        }
                      : null,
                  child: const Text('Save Changes'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _sectionTitle(String text, ThemeData theme) {
    return Text(
      text,
      style: theme.textTheme.labelLarge?.copyWith(
        color: theme.colorScheme.primary,
      ),
    );
  }

  Widget _titleField(UserDataProvider provider, ThemeData theme) {
    return TextFormField(
      controller: provider.editTitleController,
      maxLines: 2,
      decoration: InputDecoration(
        hintText: 'Enter title',
        filled: true,
        fillColor: theme.colorScheme.surfaceVariant,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide.none,
        ),
      ),
    );
  }

  Widget _descriptionField(UserDataProvider provider, ThemeData theme) {
    return TextFormField(
      controller: provider.editDescController,
      maxLines: 8,
      decoration: InputDecoration(
        hintText: 'Write your note here...',
        filled: true,
        fillColor: theme.colorScheme.surfaceVariant,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide.none,
        ),
      ),
    );
  }

  void _showClearDialog(BuildContext context, UserDataProvider provider) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('Clear note?'),
        content: const Text('This will remove all text from this note.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () {
              provider.editTitleController.clear();
              provider.editDescController.clear();
              Navigator.pop(context);
            },
            child: const Text('Clear', style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );
  }
}
