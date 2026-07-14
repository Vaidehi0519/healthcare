import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:healthcare/services/healthcare_activity_service.dart';
import 'package:healthcare/services/profile_service.dart';
import 'package:healthcare/ui/screens/home/article_detail_screen.dart';
import 'package:healthcare/ui/screens/home/health_article.dart';
import 'package:healthcare/ui/screens/home/health_articles_screen.dart';
import 'package:healthcare/ui/screens/pharmacy/pharmacy_cart_screen.dart';
import 'package:healthcare/ui/theme/app_text_styles.dart';
import 'package:healthcare/ui/widgets/app_bottom_navigation.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> with WidgetsBindingObserver {
  final TextEditingController _searchController = TextEditingController();
  late List<HealthArticle> _articles = List<HealthArticle>.from(
    kHealthArticles,
  );
  int _cartCount = 0;
  List<String> _appointments = <String>[];
  String _userName = 'Ruchita';

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _searchController.addListener(() => setState(() {}));
    _loadActivity();
    _loadProfile();
  }

  Future<void> _loadActivity() async {
    final cartCount = await HealthcareActivityService.getCartCount();
    final appointments = await HealthcareActivityService.getAppointments();
    if (!mounted) {
      return;
    }
    setState(() {
      _cartCount = cartCount;
      _appointments = appointments;
    });
  }

  Future<void> _loadProfile() async {
    final name = await ProfileService.getName();
    if (!mounted) {
      return;
    }
    setState(() {
      _userName = name;
    });
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _searchController.dispose();
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) {
      _loadActivity();
    }
  }

  String get _searchQuery => _searchController.text.trim().toLowerCase();

  List<HealthArticle> get _filteredArticles {
    if (_searchQuery.isEmpty) {
      return _articles.take(3).toList();
    }

    return _articles
        .where(
          (article) =>
              article.title.toLowerCase().contains(_searchQuery) ||
              article.body.toLowerCase().contains(_searchQuery),
        )
        .toList();
  }

  List<HomeSearchSuggestion> get _searchSuggestions {
    return kHomeSearchSuggestions
        .where((suggestion) => suggestion.matches(_searchQuery))
        .toList();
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

  Future<void> _openArticle(HealthArticle article) async {
    final toggledBookmark = await Navigator.of(context).push<bool>(
      MaterialPageRoute<bool>(
        builder: (context) => ArticleDetailScreen(article: article),
      ),
    );

    if (toggledBookmark == true) {
      _toggleBookmark(article.id);
    }
  }

  Future<void> _openAllArticles() async {
    final updatedArticles = await Navigator.of(context)
        .push<List<HealthArticle>>(
          MaterialPageRoute<List<HealthArticle>>(
            builder: (context) => HealthArticlesScreen(articles: _articles),
          ),
        );

    if (updatedArticles != null) {
      setState(() => _articles = updatedArticles);
    }
  }

  void _handleSuggestionTap(HomeSearchSuggestion suggestion) {
    if (suggestion.route != null) {
      Navigator.of(context).pushNamed(suggestion.route!);
      return;
    }

    _showAmbulanceSheet();
  }

  void _showAmbulanceSheet() {
    showModalBottomSheet<void>(
      context: context,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) {
        return Padding(
          padding: EdgeInsets.fromLTRB(
            30,
            28,
            30,
            MediaQuery.of(context).padding.bottom + 24,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Row(
                children: [
                  Container(
                    width: 48,
                    height: 48,
                    decoration: const BoxDecoration(
                      color: Color(0xFFFFE8E8),
                      shape: BoxShape.circle,
                    ),
                    child: Center(
                      child: Image.asset(
                        'assets/icons/Ambulance.png',
                        width: 28,
                        height: 28,
                      ),
                    ),
                  ),
                  const SizedBox(width: 14),
                  const Expanded(
                    child: Text(
                      'Emergency Ambulance',
                      style: AppTextStyles.pharmacyDetailSection,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 18),
              const Text(
                'For life-threatening emergencies, call your local emergency '
                'number immediately.',
                style: AppTextStyles.detailBody,
              ),
              const SizedBox(height: 24),
              _EmergencyActionButton(
                label: 'Call 911',
                icon: Icons.phone,
                onPressed: () {
                  Navigator.of(context).pop();
                  ScaffoldMessenger.of(this.context).showSnackBar(
                    const SnackBar(
                      content: Text('Connecting to emergency services...'),
                    ),
                  );
                },
              ),
              const SizedBox(height: 12),
              _EmergencyActionButton(
                label: 'Request Ambulance',
                icon: Icons.local_hospital_outlined,
                filled: false,
                onPressed: () {
                  Navigator.of(context).pop();
                  ScaffoldMessenger.of(this.context).showSnackBar(
                    const SnackBar(
                      content: Text(
                        'Ambulance request sent. Help is on the way.',
                      ),
                    ),
                  );
                },
              ),
            ],
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final filteredArticles = _filteredArticles;
    final suggestions = _searchSuggestions;
    final isSearching = _searchQuery.isNotEmpty;

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.dark.copyWith(
        statusBarColor: const Color(0xFFE1F6FA),
        systemNavigationBarColor: Colors.white,
      ),
      child: Scaffold(
        backgroundColor: const Color(0xFFE1F6FA),
        body: Stack(
          children: [
            Column(
              children: [
                _HomeHero(
                  userName: _userName,
                  cartCount: _cartCount,
                  onCartTap: () async {
                    await Navigator.of(context).push(
                      MaterialPageRoute<void>(
                        builder: (context) => const PharmacyCartScreen(),
                      ),
                    );
                    await _loadActivity();
                  },
                  onProfileTap: () {
                    Navigator.of(context).pushReplacementNamed('/profile');
                  },
                ),
                Expanded(
                  child: _HomeContent(
                    bottomPadding: MediaQuery.of(context).padding.bottom + 92,
                    searchController: _searchController,
                    suggestions: suggestions,
                    articles: filteredArticles,
                    isSearching: isSearching,
                    onSuggestionTap: _handleSuggestionTap,
                    onSeeAllTap: _openAllArticles,
                    onArticleTap: _openArticle,
                    onBookmarkTap: _toggleBookmark,
                    onAmbulanceTap: _showAmbulanceSheet,
                    cartCount: _cartCount,
                    appointments: _appointments,
                  ),
                ),
              ],
            ),
            const Positioned(
              left: 0,
              right: 0,
              bottom: 0,
              child: AppBottomNavigation(activeTab: AppBottomNavTab.home),
            ),
          ],
        ),
      ),
    );
  }
}

class _HomeHero extends StatelessWidget {
  const _HomeHero({
    required this.userName,
    required this.onProfileTap,
    required this.onCartTap,
    required this.cartCount,
  });

  final String userName;
  final VoidCallback onProfileTap;
  final VoidCallback onCartTap;
  final int cartCount;

  @override
  Widget build(BuildContext context) {
    final topPadding = MediaQuery.of(context).padding.top;

    return SizedBox(
      height: 274 + topPadding,
      child: Stack(
        fit: StackFit.expand,
        children: [
          Container(color: const Color(0xFFE1F6FA)),
          Positioned(
            right: -4,
            bottom: -2,
            child: Image.asset(
              'assets/young-woman-doctor-white-coat-with-stethoscope-pointing-with-index-finger-side-with-serious-face-standing-orange-wall-removebg-preview 1.png',
              width: 208,
              fit: BoxFit.contain,
            ),
          ),
          Positioned(
            left: 30,
            top: topPadding + 73,
            child: _ProfileAvatar(onTap: onProfileTap),
          ),
          Positioned(
            left: 30,
            top: topPadding + 149,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('welcome !', style: AppTextStyles.homeWelcome),
                const SizedBox(height: 4),
                Text(userName, style: AppTextStyles.homeName),
                const SizedBox(height: 24),
                const Text(
                  'How is it going today ?',
                  style: AppTextStyles.homeQuestion,
                ),
                const SizedBox(height: 12),
                Material(
                  color: Colors.white.withValues(alpha: 0.9),
                  borderRadius: BorderRadius.circular(999),
                  child: InkWell(
                    onTap: onCartTap,
                    borderRadius: BorderRadius.circular(999),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 6,
                      ),
                      child: Text(
                        '$cartCount items in cart',
                        style: const TextStyle(
                          color: Color(0xFF3F82F6),
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _ProfileAvatar extends StatelessWidget {
  const _ProfileAvatar({required this.onTap});

  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        customBorder: const CircleBorder(),
        child: Container(
          width: 48,
          height: 48,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            border: Border.all(color: Colors.white, width: 2),
            gradient: const LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [Color(0xFFF8C7B2), Color(0xFF9BC7E8)],
            ),
          ),
          child: const Icon(Icons.person, color: Colors.white, size: 30),
        ),
      ),
    );
  }
}

class _HomeContent extends StatelessWidget {
  const _HomeContent({
    required this.bottomPadding,
    required this.searchController,
    required this.suggestions,
    required this.articles,
    required this.isSearching,
    required this.onSuggestionTap,
    required this.onSeeAllTap,
    required this.onArticleTap,
    required this.onBookmarkTap,
    required this.onAmbulanceTap,
    required this.cartCount,
    required this.appointments,
  });

  final double bottomPadding;
  final TextEditingController searchController;
  final List<HomeSearchSuggestion> suggestions;
  final List<HealthArticle> articles;
  final bool isSearching;
  final ValueChanged<HomeSearchSuggestion> onSuggestionTap;
  final VoidCallback onSeeAllTap;
  final ValueChanged<HealthArticle> onArticleTap;
  final ValueChanged<String> onBookmarkTap;
  final VoidCallback onAmbulanceTap;
  final int cartCount;
  final List<String> appointments;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(30)),
      ),
      child: SingleChildScrollView(
        padding: EdgeInsets.fromLTRB(30, 40, 30, bottomPadding),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            _SearchBox(controller: searchController),
            if (suggestions.isNotEmpty) ...[
              const SizedBox(height: 18),
              _SearchSuggestions(
                suggestions: suggestions,
                onSuggestionTap: onSuggestionTap,
              ),
            ],
            const SizedBox(height: 41),
            _CategoryRow(onAmbulanceTap: onAmbulanceTap),
            const SizedBox(height: 24),
            if (appointments.isNotEmpty) ...[
              _AppointmentHistory(appointments: appointments),
              const SizedBox(height: 24),
            ],
            const SizedBox(height: 19),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  isSearching ? 'Search results' : 'Health article',
                  style: AppTextStyles.homeSectionTitle,
                ),
                if (!isSearching)
                  TextButton(
                    onPressed: onSeeAllTap,
                    style: TextButton.styleFrom(
                      padding: EdgeInsets.zero,
                      minimumSize: const Size(0, 28),
                      tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                    ),
                    child: const Text(
                      'See all',
                      style: AppTextStyles.homeSeeAll,
                    ),
                  ),
              ],
            ),
            const SizedBox(height: 26),
            if (articles.isEmpty)
              const _EmptySearchState()
            else
              ...articles.asMap().entries.map((entry) {
                final index = entry.key;
                final article = entry.value;

                return Padding(
                  padding: EdgeInsets.only(top: index == 0 ? 0 : 32),
                  child: _ArticleCard(
                    article: article,
                    onTap: () => onArticleTap(article),
                    onBookmarkTap: () => onBookmarkTap(article.id),
                  ),
                );
              }),
          ],
        ),
      ),
    );
  }
}

class _AppointmentHistory extends StatelessWidget {
  const _AppointmentHistory({required this.appointments});

  final List<String> appointments;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: const Color(0xFFF7FAFF),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Recent appointments',
            style: AppTextStyles.pharmacyDetailSection,
          ),
          const SizedBox(height: 10),
          ...appointments.map(
            (entry) => Padding(
              padding: const EdgeInsets.only(bottom: 6),
              child: Row(
                children: [
                  const Icon(
                    Icons.calendar_today,
                    size: 16,
                    color: Color(0xFF3F82F6),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(entry, style: AppTextStyles.pharmacyDetailMeta),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _SearchBox extends StatelessWidget {
  const _SearchBox({required this.controller});

  final TextEditingController controller;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 40,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: const Color(0xFFE0EEEE), width: 1.2),
      ),
      padding: const EdgeInsets.symmetric(horizontal: 18),
      child: Row(
        children: [
          const Icon(Icons.search, color: Color(0xFFA0A0A0), size: 24),
          const SizedBox(width: 10),
          Expanded(
            child: TextField(
              controller: controller,
              style: AppTextStyles.homeSearchHint.copyWith(
                color: const Color(0xFF18191E),
              ),
              decoration: const InputDecoration(
                isDense: true,
                border: InputBorder.none,
                hintText: 'Search doctor, drugs, articles...',
                hintStyle: AppTextStyles.homeSearchHint,
              ),
            ),
          ),
          if (controller.text.isNotEmpty)
            IconButton(
              onPressed: controller.clear,
              padding: EdgeInsets.zero,
              constraints: const BoxConstraints.tightFor(width: 28, height: 28),
              icon: const Icon(Icons.close, color: Color(0xFFA0A0A0), size: 18),
            ),
        ],
      ),
    );
  }
}

class _SearchSuggestions extends StatelessWidget {
  const _SearchSuggestions({
    required this.suggestions,
    required this.onSuggestionTap,
  });

  final List<HomeSearchSuggestion> suggestions;
  final ValueChanged<HomeSearchSuggestion> onSuggestionTap;

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 10,
      runSpacing: 10,
      children: suggestions.map((suggestion) {
        return ActionChip(
          label: Text(suggestion.label, style: AppTextStyles.homeCategory),
          avatar: Image.asset(suggestion.icon, width: 18, height: 18),
          backgroundColor: const Color(0xFFEFF4FC),
          side: const BorderSide(color: Color(0xFFBDD2FF)),
          onPressed: () => onSuggestionTap(suggestion),
        );
      }).toList(),
    );
  }
}

class _CategoryRow extends StatelessWidget {
  const _CategoryRow({required this.onAmbulanceTap});

  final VoidCallback onAmbulanceTap;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        _CategoryItem(
          iconAsset: 'assets/icons/Doctor.png',
          label: 'Top Doctors',
          onTap: () {
            Navigator.of(context).pushNamed('/top-doctors');
          },
        ),
        _CategoryItem(
          iconAsset: 'assets/icons/Pharmacy.png',
          label: 'Pharmacy',
          onTap: () {
            Navigator.of(context).pushNamed('/pharmacy');
          },
        ),
        _CategoryItem(
          iconAsset: 'assets/icons/Ambulance.png',
          label: 'Ambulance',
          onTap: onAmbulanceTap,
        ),
      ],
    );
  }
}

class _CategoryItem extends StatelessWidget {
  const _CategoryItem({
    required this.iconAsset,
    required this.label,
    this.onTap,
  });

  final String iconAsset;
  final String label;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        borderRadius: BorderRadius.circular(8),
        onTap: onTap,
        child: SizedBox(
          width: 92,
          child: Column(
            children: [
              Container(
                width: 46,
                height: 46,
                decoration: const BoxDecoration(
                  color: Color(0xFF3F82F6),
                  shape: BoxShape.circle,
                ),
                child: Center(
                  child: Image.asset(
                    iconAsset,
                    width: 30,
                    height: 30,
                    fit: BoxFit.contain,
                  ),
                ),
              ),
              const SizedBox(height: 15),
              Text(
                label,
                textAlign: TextAlign.center,
                maxLines: 1,
                overflow: TextOverflow.visible,
                style: AppTextStyles.homeCategory,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _ArticleCard extends StatelessWidget {
  const _ArticleCard({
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
          width: 300,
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
                    article.bookmarked ? Icons.bookmark : Icons.bookmark_border,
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

class _EmptySearchState extends StatelessWidget {
  const _EmptySearchState();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 28),
      alignment: Alignment.center,
      child: const Text(
        'No articles found. Try a category suggestion above.',
        textAlign: TextAlign.center,
        style: AppTextStyles.articleMeta,
      ),
    );
  }
}

class _EmergencyActionButton extends StatelessWidget {
  const _EmergencyActionButton({
    required this.label,
    required this.icon,
    required this.onPressed,
    this.filled = true,
  });

  final String label;
  final IconData icon;
  final VoidCallback onPressed;
  final bool filled;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 52,
      child: filled
          ? FilledButton.icon(
              onPressed: onPressed,
              icon: Icon(icon, size: 20),
              label: Text(label, style: AppTextStyles.primaryButton),
              style: FilledButton.styleFrom(
                backgroundColor: const Color(0xFFE04B4B),
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(9),
                ),
              ),
            )
          : OutlinedButton.icon(
              onPressed: onPressed,
              icon: Icon(icon, size: 20, color: const Color(0xFF3F82F6)),
              label: Text(
                label,
                style: AppTextStyles.primaryButton.copyWith(
                  color: const Color(0xFF3F82F6),
                ),
              ),
              style: OutlinedButton.styleFrom(
                side: const BorderSide(color: Color(0xFF3F82F6)),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(9),
                ),
              ),
            ),
    );
  }
}
