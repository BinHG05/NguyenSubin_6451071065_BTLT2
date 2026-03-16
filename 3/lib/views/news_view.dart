import 'package:flutter/material.dart';
import '../models/article.dart';
import '../utils/constants.dart';

class NewsView extends StatelessWidget {
  const NewsView({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Article> articles = [
      Article(
        title: 'Article Title 1: Flutter is awesome!',
        description:
            'Learn about cross-platform development with the latest news on Flutter framework updates and community tutorials.',
        imageUrl: 'asset/images/news1.png',
      ),
      Article(
        title: 'Article Title 2: Local Coffee Shop Opens',
        description:
            'The cozy new cafe, "The Daily Grind," offers local brews and a relaxing atmosphere for customers.',
        imageUrl: 'asset/images/news2.png',
      ),
      Article(
        title: 'Article Title 3: New Tech Gadgets',
        description:
            'Discover the newest smartphones, smartwatches, and innovative devices hitting the market this week.',
        imageUrl: 'asset/images/news3.png',
      ),
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('News'),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            children: [
              Text(
                Constants.mssv,
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                  color: Colors.red,
                ),
              ),
              const SizedBox(height: 16),
              ...articles.map((article) => _buildNewsCard(article)),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildNewsCard(Article article) {
    return Card(
      margin: const EdgeInsets.only(bottom: 16),
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      clipBehavior: Clip.antiAlias,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Image.asset(
            article.imageUrl,
            height: 150,
            width: double.infinity,
            fit: BoxFit.cover,
            errorBuilder: (context, error, stackTrace) {
              return Container(
                height: 150,
                color: Colors.grey[300],
                child: const Icon(Icons.image, size: 50, color: Colors.grey),
              );
            },
          ),
          Padding(
            padding: const EdgeInsets.all(12.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  article.title,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  article.description,
                  style: const TextStyle(fontSize: 14, color: Colors.black87),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
