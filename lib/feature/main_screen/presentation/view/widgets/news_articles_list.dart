import 'package:flutter/material.dart';

import '../../../domain/entities/news_article.dart';
import '../../view_model/news_state.dart';
import 'news_article_card.dart';

class NewsArticlesList extends StatelessWidget {
  final NewsSectionState section;
  final VoidCallback onRetry;
  final ValueChanged<NewsArticle> onArticleTap;

  const NewsArticlesList({
    super.key,
    required this.section,
    required this.onRetry,
    required this.onArticleTap,
  });

  @override
  Widget build(BuildContext context) {
    switch (section.status) {
      case NewsStatus.initial:
      case NewsStatus.loading:
        if (section.articles.isNotEmpty) {
          return _buildArticles();
        }

        return const Center(child: CircularProgressIndicator());

      case NewsStatus.success:
        if (section.articles.isEmpty) {
          return const Center(child: Text('No news available right now.'));
        }

        return _buildArticles();

      case NewsStatus.failure:
        if (section.articles.isNotEmpty) {
          return _buildArticles();
        }

        return Center(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(Icons.wifi_off_rounded, size: 48),
                const SizedBox(height: 12),
                Text(
                  section.errorMessage ?? 'Something went wrong.',
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 16),
                ElevatedButton(
                  onPressed: onRetry,
                  child: const Text('Try Again'),
                ),
              ],
            ),
          ),
        );
    }
  }

  Widget _buildArticles() {
    return ListView.builder(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 110),
      itemCount: section.articles.length,
      itemBuilder: (context, index) {
        final article = section.articles[index];

        return NewsArticleCard(
          article: article,
          onTap: () => onArticleTap(article),
        );
      },
    );
  }
}
