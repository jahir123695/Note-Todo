import 'package:flutter/material.dart';
import 'package:notecraft/providers/theme_provider.dart';
import 'package:provider/provider.dart';

import '../core/utils/app_info.dart';
import '../providers/setting_provider.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final isTablet = MediaQuery.of(context).size.width > 600;
    final settings = context.watch<SettingsProvider>();
    final themeProvider = context.watch<ThemeProvider>();

    return Scaffold(
      appBar: AppBar(title: const Text('Settings'), centerTitle: true),
      body: SafeArea(
        child: ListView(
          padding: EdgeInsets.symmetric(
            horizontal: isTablet ? 24 : 16,
            vertical: 12,
          ),
          children: [
            _sectionTitle(context, 'Appearance'),
            _card(
              context,
              children: [
                _switchTile(
                  context,
                  icon: Icons.dark_mode_outlined,
                  title: 'Dark Mode',
                  value: themeProvider.isDark,
                  onChanged: (v) {
                    themeProvider.setDarkMode(v);
                  },
                ),
                _switchTile(
                  context,
                  icon: Icons.phone_android_outlined,
                  title: 'Use system theme',
                  value: settings.useSystemTheme,
                  onChanged: settings.toggleSystemTheme,
                ),
              ],
            ),

            const SizedBox(height: 24),

            _sectionTitle(context, 'Notes'),
            _card(
              context,
              children: [
                _listTile(
                  context,
                  icon: Icons.sort,
                  title: 'Sort notes by',
                  subtitle: 'Latest first',
                  onTap: () {},
                ),
                _listTile(
                  context,
                  icon: Icons.text_fields,
                  title: 'Font size',
                  subtitle: 'Medium',
                  onTap: () {},
                ),
                _listTile(
                  context,
                  icon: Icons.date_range_outlined,
                  title: 'Date format',
                  subtitle: '12 Jan 2025',
                  onTap: () {},
                ),
              ],
            ),

            const SizedBox(height: 24),

            _sectionTitle(context, 'Privacy'),
            _card(
              context,
              children: [
                _switchTile(
                  context,
                  icon: Icons.lock_outline,
                  title: 'App lock',
                  value: settings.appLock,
                  onChanged: settings.toggleAppLock,
                ),
                _switchTile(
                  context,
                  icon: Icons.visibility_off_outlined,
                  title: 'Hide note preview',
                  value: settings.hidePreview,
                  onChanged: settings.toggleHidePreview,
                ),
              ],
            ),

            const SizedBox(height: 24),

            _sectionTitle(context, 'Data'),
            _card(
              context,
              children: [
                _listTile(
                  context,
                  icon: Icons.file_upload_outlined,
                  title: 'Export notes',
                  onTap: () {},
                ),
                _listTile(
                  context,
                  icon: Icons.delete_outline,
                  title: 'Clear all notes',
                  iconColor: Colors.red,
                  titleColor: Colors.red,
                  onTap: () {
                    _showClearDialog(context);
                  },
                ),
              ],
            ),

            const SizedBox(height: 24),

            _sectionTitle(context, 'About'),
            _card(
              context,
              children: [
                ListTile(
                  leading: const Icon(Icons.info_outline),
                  title: const Text('App version'),
                  subtitle: FutureBuilder<List<String>>(
                    future: Future.wait([
                      AppInfo.getVersion(),
                      AppInfo.getBuildNumber(),
                    ]),
                    builder: (context, snapshot) {
                      if (snapshot.connectionState == ConnectionState.waiting) {
                        return const Text('Loading...');
                      }

                      if (snapshot.hasError) {
                        return const Text('Error loading version');
                      }

                      final version = snapshot.data![0];
                      final build = snapshot.data![1];

                      return Text('v$version ($build)');
                    },
                  ),
                ),

                _listTile(
                  context,
                  icon: Icons.code,
                  title: 'Built with Flutter',
                ),
                _listTile(
                  context,
                  icon: Icons.description_outlined,
                  title: 'Open source licenses',
                  onTap: () {
                    _openLicense(context);
                  },
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _sectionTitle(BuildContext context, String title) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Text(
        title,
        style: Theme.of(
          context,
        ).textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w600),
      ),
    );
  }

  Widget _card(BuildContext context, {required List<Widget> children}) {
    return Card(
      elevation: 0,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Column(children: children),
    );
  }

  Widget _listTile(
    BuildContext context, {
    required IconData icon,
    required String title,
    String? subtitle,
    VoidCallback? onTap,
    Color? iconColor,
    Color? titleColor,
  }) {
    return ListTile(
      leading: Icon(icon, color: iconColor),
      title: Text(title, style: TextStyle(color: titleColor)),
      subtitle: subtitle != null ? Text(subtitle) : null,
      trailing: onTap != null ? const Icon(Icons.chevron_right_rounded) : null,
      onTap: onTap,
    );
  }

  Widget _switchTile(
    BuildContext context, {
    required IconData icon,
    required String title,
    required bool value,
    required ValueChanged<bool> onChanged,
  }) {
    return SwitchListTile(
      secondary: Icon(icon),
      title: Text(title),
      value: value,
      onChanged: onChanged,
    );
  }

  void _showClearDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('Clear all notes?'),
        content: const Text(
          'This action cannot be undone. All your notes will be permanently deleted.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          FilledButton(
            style: FilledButton.styleFrom(backgroundColor: Colors.red),
            onPressed: () {
              Navigator.pop(context);
              // clear notes logic
            },
            child: const Text('Clear'),
          ),
        ],
      ),
    );
  }

  Future<void> _openLicense(BuildContext context) async {
    final version = await AppInfo.getVersion();
    final build = await AppInfo.getBuildNumber();

    showLicensePage(
      context: context,
      applicationName: 'NoteCraft',
      applicationVersion: 'v$version ($build)',
    );
  }
}
