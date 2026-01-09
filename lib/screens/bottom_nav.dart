import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:notecraft/screens/notes/notes_screen.dart';
import 'package:notecraft/screens/todo/todo_screen.dart';
import 'package:notecraft/providers/notes_provider.dart';

class BottomNav extends StatefulWidget {
  const BottomNav({super.key});

  @override
  State<BottomNav> createState() => _BottomNavState();
}

class _BottomNavState extends State<BottomNav> {
  late PageController _pageController;

  static const List<Widget> _screens = [NotesScreen(), TodoScreen()];

  @override
  void initState() {
    super.initState();
    final currentIndex = 0;
    _pageController = PageController(initialPage: currentIndex);
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Consumer<UserDataProvider>(
      builder: (context, navProvider, _) {
        return Scaffold(
          bottomNavigationBar: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(height: 0.3, color: theme.dividerColor),

              BottomNavigationBar(
                currentIndex: navProvider.currentIndex,
                onTap: (index) {
                  navProvider.changeIndex(index);
                  _pageController.animateToPage(
                    index,
                    duration: const Duration(milliseconds: 300),
                    curve: Curves.easeInOut,
                  );
                },
                items: [
                  BottomNavigationBarItem(
                    icon: navProvider.currentIndex == 0
                        ? const Icon(Icons.sticky_note_2)
                        : const Icon(Icons.sticky_note_2_outlined),
                    label: 'Notes',
                  ),
                  BottomNavigationBarItem(
                    icon: navProvider.currentIndex == 1
                        ? const Icon(Icons.check_circle_rounded)
                        : const Icon(Icons.check_circle_outline),
                    label: 'To-do',
                  ),
                ],
                selectedItemColor: theme.colorScheme.primary,
                unselectedItemColor: theme.colorScheme.onSurface.withOpacity(
                  0.5,
                ),
                backgroundColor: theme.colorScheme.surface,
                type: BottomNavigationBarType.fixed,
                elevation: 0,
              ),
            ],
          ),

          body: PageView(
            controller: _pageController,
            physics: const BouncingScrollPhysics(
              parent: AlwaysScrollableScrollPhysics(),
            ),
            onPageChanged: (index) {
              navProvider.changeIndex(index);
            },
            children: _screens,
          ),
        );
      },
    );
  }
}
