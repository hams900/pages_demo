import 'package:flutter/material.dart';

class AboutPage extends StatelessWidget {
  final VoidCallback onNext;

  const AboutPage({super.key, required this.onNext});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('About')),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                'About Page',
                style: Theme.of(context).textTheme.headlineMedium,
              ),
              const SizedBox(height: 16),
              const Text(
                'This is a simple Flutter app demonstrating pages, '
                'navigation, images, icons, and theming.',
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 32),
              ElevatedButton.icon(
                onPressed: onNext,
                icon: const Icon(Icons.arrow_forward),
                label: const Text('Go to Contact Page'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
