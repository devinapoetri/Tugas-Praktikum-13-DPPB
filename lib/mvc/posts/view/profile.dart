  import 'package:flutter/material.dart';

  class ProfilePage extends StatelessWidget {
    final bool isTab;

    const ProfilePage({super.key, this.isTab = true});

    @override
    Widget build(BuildContext context) {
      Widget textSection = Container(
        padding: const EdgeInsets.all(48.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: const [
            Center(
              child: CircleAvatar(
                radius: 60,
                backgroundImage: AssetImage('assets/images/profil.jpg'),
              ),
            ),
            SizedBox(height: 20),
            Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    "@dipiniy",
                    style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                  ),
                  Text(
                    "devineyyyyyyyy@gmail.com",
                    style: TextStyle(fontSize: 16),
                  ),
                  SizedBox(height: 14),
                  Text(
                    "lorem ipsum dolor sit amet, consectetur adipiscing elit.",
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            ),
          ],
        ),
      );

      return textSection; 
    }
  }

  // Halaman Profil yang diakses melalui Named Route
  class ProfilePageRoute extends StatelessWidget {
    const ProfilePageRoute({super.key});

    @override
    Widget build(BuildContext context) {
      return Scaffold(
        appBar: AppBar(
          title: const Text('Profil'),
          backgroundColor: const Color.fromARGB(166, 240, 125, 255),
        ),

        body: Padding(
          padding: const EdgeInsets.all(0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            children: <Widget>[
              const ProfilePage(isTab: false),
              const SizedBox(height: 40),

              ElevatedButton.icon(
                icon: const Icon(Icons.arrow_back),
                label: const Text('Kembali ke Homepage'),
                onPressed: () {
                  Navigator.pop(context);
                },
              ),
            ],
          ),
        ),
      );
    }
  }
