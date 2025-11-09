import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../provider/settings_provider.dart';

class SettingsScreen extends ConsumerWidget {
  const SettingsScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final themeMode = ref.watch(settingsProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Settings'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: ListView(
          children: [
            ListTile(
              title: const Text(
                'Theme',
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              subtitle: Text(
                themeMode == ThemeMode.dark ? 'Dark Mode' : 'Light Mode',
              ),
              trailing: Switch(
                value: themeMode == ThemeMode.dark,
                onChanged: (value) {
                  ref.read(settingsProvider.notifier).toggle();
                },
              ),
            ),
            const Divider(),
            ListTile(
              title: const Text(
                'About App',
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              subtitle: const Text(
                'MechTask is a simple offline Task Management app built using Flutter, Riverpod, and SQLite.',
              ),
            ),
            const Divider(),
            const SizedBox(height: 12),
            Center(
              child: Text(
                'Version 1.0.0',
                style: TextStyle(color: Colors.grey[600]),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
