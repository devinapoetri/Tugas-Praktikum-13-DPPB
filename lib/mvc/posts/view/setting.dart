import 'package:flutter/material.dart';

class SettingsPage extends StatelessWidget {
  final bool isTab;

  const SettingsPage({super.key, this.isTab = true});

  Widget buildSettingItem(String title, IconData icon) {
    return Column(
      children: [
        Row(
          children: [
            Icon(icon, size: 26),
            const SizedBox(width: 16),
            Text(title, style: const TextStyle(fontSize: 18)),
          ],
        ),
        const SizedBox(height: 16),
        const Divider(thickness: 1),
        const SizedBox(height: 16),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(32.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          buildSettingItem("Notifications", Icons.notifications),
          buildSettingItem("Privacy & Security", Icons.lock),
          buildSettingItem("Help & Support", Icons.help),
          buildSettingItem("About", Icons.info),
        ],
      ),
    );
  }
}

class SettingsPageRoute extends StatelessWidget {
  const SettingsPageRoute({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Setting'),
        backgroundColor: const Color.fromARGB(166, 240, 125, 255),
      ),

      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          const SettingsPage(isTab: false),
          const SizedBox(height: 40),
          Padding(
            padding: const EdgeInsets.all(32.0),
            child: ElevatedButton.icon(
              icon: const Icon(Icons.arrow_back),
              label: const Text('Kembali ke Halaman Utama'),
              onPressed: () {
                Navigator.pop(context);
              },
            ),
          ),
        ],
      ),
    );
  }
}
