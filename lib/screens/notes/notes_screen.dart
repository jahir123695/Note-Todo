import 'package:animated_hint_textfield/animated_hint_textfield.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:notecraft/screens/about_screen.dart';
import 'package:notecraft/screens/setting_screen.dart';
import 'package:provider/provider.dart';

import '../../providers/notes_provider.dart';
import 'add_notes_screen.dart';

class NotesScreen extends StatefulWidget {
  const NotesScreen({super.key});

  @override
  State<NotesScreen> createState() => _NotesScreenState();
}

class _NotesScreenState extends State<NotesScreen> {
  @override
  void initState() {
    super.initState();
    context.read<UserDataProvider>().getUserData();
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<UserDataProvider>();
    final theme = Theme.of(context);

    final displayedList = provider.searchedData.isEmpty
        ? provider.allDataList
        : provider.searchFilteredList;

    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (_, __) => provider.clearSelection(),
      child: Scaffold(
        drawer: Drawer(
          child: Column(
            children: [
              const SizedBox(height: 40),
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 16),
                child: Column(
                  children: [
                    Icon(
                      Icons.note_alt_rounded,
                      size: 48,
                      color: Theme.of(context).colorScheme.primary,
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'NoteCraft',
                      style: Theme.of(context).textTheme.titleLarge,
                    ),
                    Text(
                      'Simple & Secure Notes',
                      style: Theme.of(context).textTheme.bodySmall,
                    ),
                  ],
                ),
              ),

              const Divider(),
              Expanded(
                child: ListView(
                  padding: EdgeInsets.zero,
                  children: [
                    _drawerItem(
                      context,
                      icon: Icons.notes_rounded,
                      title: 'All Notes',
                      onTap: () => Navigator.pop(context),
                    ),

                    _drawerItem(
                      context,
                      icon: Icons.favorite_border,
                      title: 'Favorites',
                      onTap: () {},
                    ),

                    const Divider(),

                    _drawerItem(
                      context,
                      icon: Icons.settings_outlined,
                      title: 'Settings',
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => SettingsScreen(),
                          ),
                        );
                      },
                    ),

                    _drawerItem(
                      context,
                      icon: Icons.info_outline,
                      title: 'About',
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => AboutScreen(),
                          ),
                        );
                      },
                    ),
                  ],
                ),
              ),

              Padding(
                padding: const EdgeInsets.all(12),
                child: Text(
                  'Made with ❤️ in Flutter',
                  style: Theme.of(context).textTheme.bodySmall,
                ),
              ),
            ],
          ),
        ),

        appBar: _buildAppBar(provider),
        floatingActionButton: _buildFAB(context),
        body: SafeArea(
          child: CustomScrollView(
            slivers: [
              SliverToBoxAdapter(child: _buildSearchBar(provider)),
              SliverPadding(
                padding: const EdgeInsets.all(12),
                sliver: displayedList.isEmpty
                    ? SliverFillRemaining(
                        hasScrollBody: false,
                        child: _emptyState(theme),
                      )
                    : SliverList(
                        delegate: SliverChildBuilderDelegate(
                          (context, index) => _noteCard(
                            context,
                            provider,
                            displayedList,
                            index,
                          ),
                          childCount: displayedList.length,
                        ),
                      ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  PreferredSizeWidget _buildAppBar(UserDataProvider provider) {
    return AppBar(
      centerTitle: true,
      title: Text(
        provider.isSelectionMode
            ? '${provider.selectedIndexes.length} Selected'
            : 'NoteCraft',
          style: TextStyle(fontSize: 24)
      ),
      leading: provider.isSelectionMode
          ? IconButton(
              icon: const Icon(Icons.close),
              onPressed: provider.clearSelection,
            )
          : null,
      actions: provider.isSelectionMode
          ? [
              IconButton(
                icon: const Icon(Icons.delete),
                onPressed: provider.deleteSelectedNotes,
              ),
            ]
          : [],
    );
  }

  Widget _buildSearchBar(UserDataProvider provider) {
    return Padding(
      padding: const EdgeInsets.all(12),
      child: AnimatedTextField(
        controller: provider.searchbarController,
        cursorColor: Colors.teal,
        decoration: InputDecoration(
          prefixIcon: const Icon(CupertinoIcons.search),
          suffixIcon: IconButton(
            onPressed: () {
              provider.searchbarClear();
            },
            icon: Icon(provider.isSearched ? CupertinoIcons.multiply : null),
          ),
          filled: true,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(30),
            borderSide: BorderSide.none,
          ),
        ),
        hintTexts: const ['Search notes', 'Search by title'],
        onChanged: provider.updateSearchData,
      ),
    );
  }

  Widget _noteCard(
    BuildContext context,
    UserDataProvider provider,
    List list,
    int index,
  ) {
    final data = list[index];
    final isSelected = provider.selectedIndexes.contains(index);

    return InkWell(
      onTap: () {
        final noteId = data['id'];

        if (provider.isSelectionMode) {
          provider.toggleSelection(index);
        } else {
          provider.openDetailsById(context, noteId);
        }
      },

      onLongPress: () => provider.toggleSelection(index),

      child: Card(
        elevation: isSelected ? 4 : 1,
        color: isSelected
            ? Theme.of(context).colorScheme.primaryContainer
            : null,

        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                data['title'],
                style: Theme.of(context).textTheme.titleMedium,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
              const SizedBox(height: 8),
              Text(
                data['content'],
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
              const SizedBox(height: 12),
              Align(
                alignment: Alignment.bottomRight,
                child: Text(
                  data['createdAt'],
                  style: Theme.of(context).textTheme.labelSmall,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildFAB(BuildContext context) {
    return FloatingActionButton(
      shape: OutlineInputBorder(
        borderRadius: BorderRadius.circular(40),
        borderSide: BorderSide.none,
      ),
      onPressed: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => const NotesAddScreen()),
        );
      },
      child: const Icon(CupertinoIcons.add),
    );
  }

  Widget _emptyState(ThemeData theme) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.notes_rounded, size: 64, color: theme.colorScheme.outline),
          const SizedBox(height: 12),
          Text('No notes yet', style: theme.textTheme.titleMedium),
          const SizedBox(height: 4),
          Text(
            'Tap + to add your first note',
            style: theme.textTheme.bodySmall,
          ),
        ],
      ),
    );
  }

  Widget _drawerItem(
    BuildContext context, {
    required IconData icon,
    required String title,
    Widget? trailing,
    VoidCallback? onTap,
  }) {
    return ListTile(
      leading: Icon(icon, size: 22),
      title: Text(title),
      trailing: trailing,
      onTap: onTap,
    );
  }
}
