import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:healthcare/ui/screens/home/article_detail_screen.dart';
import 'package:healthcare/ui/screens/home/health_article.dart';
import 'package:healthcare/ui/theme/app_text_styles.dart';

class HealthArticlesScreen extends StatefulWidget {
  const HealthArticlesScreen({super.key, required this.articles});

  final List<HealthArticle> articles;

  @override
  State<HealthArticlesScreen> createState() => _HealthArticlesScreenState();
}

class _HealthArticlesScreenState extends State<HealthArticlesScreen> {
  late List<HealthArticle> _articles = List<HealthArticle>.from(widget.articles);

  Future<void> _openArticle(HealthArticle article) async {
    final toggledBookmark = await Navigator.of(context).push<bool>(
      MaterialPageRoute<bool>(
        builder: (context) => ArticleDetailScreen(article: article),
      ),
    );

    if (toggledBookmark == true) {
      setState(() {
        _articles = _articles
            .map(
              (item) => item.id == article.id
                  ? item.copyWith(bookmarked: !item.bookmarked)
                  : item,
            )
            .toList();
      });
    }
  }

  void _toggleBookmark(String id) {
    setState(() {
      _articles = _articles
          .map(
            (article) => article.id == id
                ? article.copyWith(bookmarked: !article.bookmarked)
                : article,
          )
          .toList();
    });
  }

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.dark.copyWith(
        statusBarColor: Colors.white,
        systemNavigationBarColor: Colors.white,
      ),
      child: PopScope(
        canPop: false,
        onPopInvokedWithResult: (didPop, result) {
          if (!didPop) {
            Navigator.of(context).pop(_articles);
          }
        },
        child: Scaffold(
          backgroundColor: Colors.white,
          body: SafeArea(
            child: Column(
              children: [
                const SizedBox(height: 42),
                _ArticlesHeader(
                  onBack: () => Navigator.of(context).pop(_articles),
                ),
                Expanded(
                  child: ListView.separated(
                    padding: const EdgeInsets.fromLTRB(30, 34, 30, 30),
                    itemCount: _articles.length,
                    separatorBuilder: (context, index) =>
                        const SizedBox(height: 32),
                    itemBuilder: (context, index) {
                      final article = _articles[index];
                      return _ArticleListCard(
                        article: article,
                        onTap: () => _openArticle(article),
                        onBookmarkTap: () => _toggleBookmark(article.id),
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _ArticlesHeader extends StatelessWidget {
  const _ArticlesHeader({required this.onBack});

  final VoidCallback onBack;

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
              onPressed: onBack,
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
                child: Text(
                  'Health Articles',
                  style: AppTextStyles.screenTitle,
                ),
              ),
            ),
            const SizedBox(width: 40),
          ],
        ),
      ),
    );
  }
}

class _ArticleListCard extends StatelessWidget {
  const _ArticleListCard({
    required this.article,
    required this.onTap,
    required this.onBookmarkTap,
  });

  final HealthArticle article;
  final VoidCallback onTap;
  final VoidCallback onBookmarkTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.white,
      borderRadius: BorderRadius.circular(5),
      child: InkWell(
        borderRadius: BorderRadius.circular(5),
        onTap: onTap,
        child: Container(
          height: 74,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(5),
            border: Border.all(color: const Color(0xFFE1E1E1)),
          ),
          padding: const EdgeInsets.fromLTRB(10, 7, 11, 7),
          child: Row(
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(6),
                child: Image.asset(
                  article.imageAsset,
                  width: 58,
                  height: 58,
                  fit: BoxFit.cover,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(article.title, style: AppTextStyles.articleTitle),
                    const SizedBox(height: 11),
                    Text(
                      '${article.date}    ${article.readMinutes}min read',
                      style: AppTextStyles.articleMeta,
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              InkWell(
                onTap: onBookmarkTap,
                borderRadius: BorderRadius.circular(12),
                child: Padding(
                  padding: const EdgeInsets.all(4),
                  child: Icon(
                    article.bookmarked
                        ? Icons.bookmark
                        : Icons.bookmark_border,
                    color: const Color(0xFF3F82F6),
                    size: 15,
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
