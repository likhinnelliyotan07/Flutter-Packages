import 'package:flutter/material.dart';
import '../../../core/config/fire_chat_settings.dart';

class SettingsPage extends StatelessWidget {
  const SettingsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final settings = FireChatSettings.instance;
    return Scaffold(
      backgroundColor: settings.backgroundColor,
      appBar: AppBar(
        backgroundColor: settings.primaryColor,
        foregroundColor: settings.onPrimaryColor,
        title: Text('Settings', style: settings.appBarTitleStyle),
      ),
      body: ListView(
        children: [
          ListTile(
            leading: Icon(settings.settingsIcon),
            title: const Text('Use Default Settings'),
            trailing: Switch(
              value: settings.useDefaultSettings,
              onChanged: (value) {
                settings.useDefaultSettings = value;
                Navigator.pop(context);
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(builder: (context) => const SettingsPage()),
                );
              },
            ),
          ),
          const Divider(),
          ListTile(
            leading: Icon(settings.settingsIcon),
            title: const Text('Theme Colors'),
            subtitle: const Text('Customize app colors'),
            onTap: () {
              // TODO: Implement theme color picker
            },
          ),
          ListTile(
            leading: Icon(settings.settingsIcon),
            title: const Text('Text Styles'),
            subtitle: const Text('Customize text styles'),
            onTap: () {
              // TODO: Implement text style customization
            },
          ),
          ListTile(
            leading: Icon(settings.settingsIcon),
            title: const Text('Icons'),
            subtitle: const Text('Customize icons'),
            onTap: () {
              // TODO: Implement icon customization
            },
          ),
          ListTile(
            leading: Icon(settings.settingsIcon),
            title: const Text('Loaders'),
            subtitle: const Text('Customize loaders'),
            onTap: () {
              // TODO: Implement loader customization
            },
          ),
        ],
      ),
    );
  }
}
