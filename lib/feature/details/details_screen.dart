import 'package:flutter/material.dart';
import 'package:news_uni/feature/main_screen/presentation/view/widgets/news_app_bar.dart';

import '../main_screen/domain/entities/news_article.dart';

class DetailsScreen extends StatelessWidget {
  final NewsArticle article;

  const DetailsScreen({super.key, required this.article});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(child: NewsAppBar(sectionTitle: "Article Details")),

            if (article.imageUrl != null && article.imageUrl!.isNotEmpty)
              ClipRRect(
                borderRadius: BorderRadius.circular(16),
                child: Image.network(
                  article.imageUrl!,
                  width: double.infinity,
                  height: 230,
                  fit: BoxFit.cover,
                ),
              ),

            const SizedBox(height: 20),

            Text(
              article.sourceName ?? 'Unknown Source',
              style: Theme.of(context).textTheme.labelLarge,
            ),

            const SizedBox(height: 12),

            Text(
              article.title,
              style: Theme.of(
                context,
              ).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 16),

            if (article.publishedAt != null)
              Text(
                article.publishedAt!.toLocal().toString(),
                style: Theme.of(context).textTheme.bodySmall,
              ),

            const SizedBox(height: 20),

            Text(
              article.description ?? 'No description available.',
              style: Theme.of(context).textTheme.bodyLarge,
            ),
          ],
        ),
      ),
    );
  }
}
