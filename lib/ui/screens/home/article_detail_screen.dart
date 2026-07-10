import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:healthcare/ui/screens/home/health_article.dart';
import 'package:healthcare/ui/theme/app_text_styles.dart';

class ArticleDetailScreen extends StatelessWidget {
  const ArticleDetailScreen({super.key, required this.article});

  final HealthArticle article;

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.dark.copyWith(
        statusBarColor: Colors.white,
        systemNavigationBarColor: Colors.white,
      ),
      child: Scaffold(
        backgroundColor: Colors.white,
        body: SafeArea(
          child: Column(
            children: [
              const SizedBox(height: 42),
              _ArticleDetailHeader(
                bookmarked: article.bookmarked,
                onBookmarkTap: () => Navigator.of(context).pop(true),
              ),
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.fromLTRB(30, 28, 30, 30),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      ClipRRect(
                        borderRadius: BorderRadius.circular(8),
                        child: Image.asset(
                          article.imageAsset,
                          height: 180,
                          width: double.infinity,
                          fit: BoxFit.cover,
                        ),
                      ),
                      const SizedBox(height: 24),
                      Text(article.title, style: AppTextStyles.articleTitle),
                      const SizedBox(height: 12),
                      Text(
                        '${article.date}    ${article.readMinutes}min read',
                        style: AppTextStyles.articleMeta,
                      ),
                      const SizedBox(height: 24),
                      Text(article.body, style: AppTextStyles.detailBody),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _ArticleDetailHeader extends StatelessWidget {
  const _ArticleDetailHeader({
    required this.bookmarked,
    required this.onBookmarkTap,
  });

  final bool bookmarked;
  final VoidCallback onBookmarkTap;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 30),
      child: SizedBox(
        height: 40,
        child: Row(
          children: [
            IconButton(
              tooltip: 'Back',
              onPressed: () => Navigator.of(context).maybePop(),
              padding: EdgeInsets.zero,
              constraints: const BoxConstraints.tightFor(width: 40, height: 40),
              icon: const Icon(
                Icons.arrow_back_ios_new,
                color: Color(0xFF18191E),
                size: 26,
              ),
            ),
            const Expanded(
              child: Center(
                child: Text('Article', style: AppTextStyles.screenTitle),
              ),
            ),
            IconButton(
              tooltip: bookmarked ? 'Remove bookmark' : 'Bookmark',
              onPressed: onBookmarkTap,
              padding: EdgeInsets.zero,
              constraints: const BoxConstraints.tightFor(width: 40, height: 40),
              icon: Icon(
                bookmarked ? Icons.bookmark : Icons.bookmark_border,
                color: const Color(0xFF3F82F6),
                size: 24,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
