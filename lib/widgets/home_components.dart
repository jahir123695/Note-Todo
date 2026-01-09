import 'package:animated_hint_textfield/animated_hint_textfield.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../providers/notes_provider.dart';
import '../screens/notes/add_notes_screen.dart';

Widget _buildSearchBar(
    BuildContext context, UserDataProvider provider) {
  return Padding(
    padding: const EdgeInsets.all(12),
    child: AnimatedTextField(
      controller: provider.searchbarController,
      cursorColor: Theme.of(context).colorScheme.primary,
      decoration: InputDecoration(
        prefixIcon: const Icon(CupertinoIcons.search),
        filled: true,
        fillColor: Theme.of(context).colorScheme.surfaceVariant,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(30),
          borderSide: BorderSide.none,
        ),
      ),
      hintTexts: const [
        'Search notes',
        'Search by title',
      ],
      onChanged: provider.updateSearchData,
    ),
  );
}

PreferredSizeWidget _buildAppBar(
    BuildContext context, UserDataProvider provider) {
  return AppBar(
    title: const Text('NoteCraft'),
    leading: provider.isItemSelected
        ? IconButton(
      icon: const Icon(Icons.arrow_back),
      onPressed: provider.clearSelection,
    )
        : null,
    actions: const [
      Icon(Icons.more_vert),
      SizedBox(width: 8),
    ],
  );
}

Widget _buildFAB(BuildContext context) {
  return FloatingActionButton(
    onPressed: () {
      Navigator.push(
        context,
        MaterialPageRoute(builder: (_) => const NotesAddScreen()),
      );
    },
    child: const Icon(Icons.note_add_rounded),
  );
}
