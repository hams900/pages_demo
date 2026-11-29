import 'package:flutter/material.dart';

class HomePage extends StatelessWidget {
  final VoidCallback onNext;

  const HomePage({super.key, required this.onNext});

  // Swap this for your own image URL if you like.
  static const String _imageUrl = 'https://picsum.photos/600/300';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Home')),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                'Home Page',
                style: Theme.of(context).textTheme.headlineMedium,
              ),
              const SizedBox(height: 24),
              ClipRRect(
                borderRadius: BorderRadius.circular(16),
                child: SizedBox(
                  height: 200,
                  width: double.infinity,
                  child: Image.network(
                    _imageUrl,
                    // To use a local asset instead, replace Image.network(...)
                    // with: Image.asset('assets/images/home.jpg', fit: BoxFit.cover)
                    fit: BoxFit.cover,
                    // Loading state
                    loadingBuilder: (context, child, progress) {
                      if (progress == null) return child;
                      final total = progress.expectedTotalBytes;
                      return Center(
                        child: CircularProgressIndicator(
                          value: total != null
                              ? progress.cumulativeBytesLoaded / total
                              : null,
                        ),
                      );
                    },
                    // Error / offline fallback
                    errorBuilder: (context, error, stackTrace) {
                      return Container(
                        color: Colors.grey.shade300,
                        child: const Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(
                              Icons.broken_image,
                              size: 48,
                              color: Colors.grey,
                            ),
                            SizedBox(height: 8),
                            Text('Image could not be loaded'),
                          ],
                        ),
                      );
                    },
                  ),
                ),
              ),
              const SizedBox(height: 32),
              ElevatedButton.icon(
                onPressed: onNext,
                icon: const Icon(Icons.arrow_forward),
                label: const Text('Go to About Page'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
