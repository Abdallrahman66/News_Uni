import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../core/utils/app_colors.dart';
import '../../core/widgets/cache_networkImage_widget.dart';
import '../main_screen/domain/entities/news_article.dart';

class DetailsScreen extends StatelessWidget {
  const DetailsScreen({super.key, required this.article});

  final NewsArticle article;

  Future<void> _openArticle(BuildContext context) async {
    final uri = Uri.tryParse(article.url);
    final opened =
        uri != null &&
        uri.hasScheme &&
        await launchUrl(uri, mode: LaunchMode.externalApplication);

    if (!opened && context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Could not open the article')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final body = article.content?.replaceAll(RegExp(r'\s*\[\+\d+ chars\]'), '');

    return Scaffold(
      backgroundColor: AppColors.backgroundColor,
      appBar: AppBar(
        backgroundColor: AppColors.backgroundColor,
        scrolledUnderElevation: 0,
        centerTitle: true,
        title: Text(
          '-- Details --',
          style: GoogleFonts.newsreader(
            fontSize: 22,
            fontStyle: FontStyle.italic,
            fontWeight: FontWeight.w700,
            color: AppColors.primaryTextColor,
          ),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(20, 12, 20, 32),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            CacheNetworkImage(
              imageUrl: article.imageUrl,
              width: double.infinity,
              height: 196,
              borderRadius: BorderRadius.circular(14),
            ),
            SizedBox(height: 20),
            _MetaInfo(article: article),
            Divider(height: 32, color: Colors.black12),
            Text(
              article.title,
              style: GoogleFonts.newsreader(
                fontSize: 24,
                height: 1.25,
                fontWeight: FontWeight.w700,
                color: AppColors.primaryTextColor,
              ),
            ),
            if (article.description?.isNotEmpty ?? false) ...[
              SizedBox(height: 18),
              _QuoteBlock(text: article.description!),
            ],
            if (body?.isNotEmpty ?? false) ...[
              SizedBox(height: 24),
              Text(
                body!,
                style: GoogleFonts.newsreader(
                  fontSize: 17,
                  height: 1.9,
                  color: Colors.black87,
                ),
              ),
            ],
            SizedBox(height: 40),
            _ReadButton(onTap: () => _openArticle(context)),
          ],
        ),
      ),
    );
  }
}

class _MetaInfo extends StatelessWidget {
  const _MetaInfo({required this.article});

  final NewsArticle article;

  @override
  Widget build(BuildContext context) {
    final source = article.sourceName;
    final author = article.author;
    final publishedAt = article.publishedAt;
    final style = GoogleFonts.inter(fontSize: 12, color: Colors.black54);
    final date = publishedAt == null
        ? null
        : '${DateFormat('MMM d, y • HH:mm').format(publishedAt.toUtc())} UTC';

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Wrap(
          crossAxisAlignment: WrapCrossAlignment.center,
          spacing: 8,
          children: [
            Icon(Icons.circle, size: 6, color: AppColors.secondaryTextColor),
            if (source != null)
              Text(
                source.toUpperCase(),
                style: style.copyWith(
                  color: AppColors.primaryTextColor,
                  fontWeight: FontWeight.w700,
                ),
              ),
            if (date != null) Text(date, style: style),
          ],
        ),
        if (author?.isNotEmpty ?? false) ...[
          SizedBox(height: 6),
          Text('By $author', style: style),
        ],
      ],
    );
  }
}

class _QuoteBlock extends StatelessWidget {
  const _QuoteBlock({required this.text});

  final String text;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.only(left: 14),
      decoration: BoxDecoration(
        border: Border(
          left: BorderSide(
            color: AppColors.secondaryTextColor.withValues(alpha: 0.4),
            width: 3,
          ),
        ),
      ),
      child: Text(
        text,
        style: GoogleFonts.inter(
          fontSize: 14,
          height: 1.6,
          color: Colors.black54,
        ),
      ),
    );
  }
}

class _ReadButton extends StatelessWidget {
  const _ReadButton({required this.onTap});

  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.white,
      elevation: 1,
      borderRadius: BorderRadius.circular(12),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: EdgeInsets.all(16),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Read Original Article',
                style: GoogleFonts.inter(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: AppColors.primaryTextColor,
                ),
              ),
              Icon(
                Icons.arrow_forward,
                size: 18,
                color: AppColors.primaryTextColor,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
