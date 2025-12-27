import 'package:flutter/material.dart';
import 'package:api/core/app_router.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  Widget _buildNavigationButton(
    BuildContext context,
    String text,
    String routeName,
  ) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: ElevatedButton(
        onPressed: () => Navigator.pushNamed(context, routeName),
        child: Text(text),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Center(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Icon(Icons.home, size: 50, color: Colors.grey),
            const SizedBox(height: 16),
            const Text(
              'HomePage',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 24),

            _buildNavigationButton(context, 'Posts', postsRoute),
            _buildNavigationButton(context, 'Profile', profileRoute),
            _buildNavigationButton(context, 'Settings', settingsRoute),
          ],
        ),
      ),
    );
  }
}
