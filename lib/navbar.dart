import 'package:flutter/material.dart';
import 'package:api/mvc/posts/view/home.dart';
import 'package:api/mvc/posts/view/setting.dart';
import 'package:api/mvc/posts/view/profile.dart';

class TabBasePage extends StatelessWidget {
  const TabBasePage({super.key});
  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('dipiniyApp'),
          backgroundColor: const Color.fromARGB(166, 240, 125, 255),
        ),
        body: const TabBarView(
          children: [
            HomePage(),
            ProfilePage(isTab: true),
            SettingsPage(isTab: true),
          ],
        ),
        bottomNavigationBar: const TabBar(
          indicatorColor: Color.fromARGB(166, 240, 125, 255),
          labelColor: Color.fromARGB(166, 240, 125, 255),
          unselectedLabelColor: Colors.grey,
          tabs: [
            Tab(icon: Icon(Icons.home), text: 'Utama'),
            Tab(icon: Icon(Icons.person), text: 'Profil'),
            Tab(icon: Icon(Icons.settings), text: 'Pengaturan'),
          ],
        ),
      ),
    );
  }
}
