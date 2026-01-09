import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../providers/notes_provider.dart';

class NotesAddScreen extends StatefulWidget {
  const NotesAddScreen({super.key});

  @override
  State<NotesAddScreen> createState() => _NotesAddScreenState();
}

class _NotesAddScreenState extends State<NotesAddScreen> {
  @override
  void initState() {
    super.initState();
    final provider = context.read<UserDataProvider>();
    provider.titleController.addListener(provider.validateInput);
    provider.descController.addListener(provider.validateInput);
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<UserDataProvider>();
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Add Note'),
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
                child: ElevatedButton.icon(
                  onPressed: provider.isButtonEnabled
                      ? () {
                    provider.addUserData();
                    provider.titleController.clear();
                    provider.descController.clear();
                    Navigator.pop(context);
                  }
                      : null,
                  icon: const Icon(Icons.note_add_rounded),
                  label: const Text('Add Note'),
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
      controller: provider.titleController,
      maxLines: 2,
      decoration: InputDecoration(
        hintText: 'Enter title',
        prefixIcon: const Icon(Icons.title),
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
      controller: provider.descController,
      keyboardType: TextInputType.multiline,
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
}
