import 'package:flutter/material.dart';
import 'package:healthcare/ui/screens/home/article_detail_screen.dart';
import 'package:healthcare/ui/screens/profile/profile_data.dart';
import 'package:healthcare/ui/screens/profile/profile_sub_screen.dart';
import 'package:healthcare/ui/screens/top_doctors/doctor_detail_screen.dart';
import 'package:healthcare/ui/theme/app_text_styles.dart';

class ProfileSavedScreen extends StatelessWidget {
  const ProfileSavedScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final savedArticles = kSavedArticles;
    final savedDoctors = kSavedDoctors;

    return ProfileSubScreen(
      title: 'My Saved',
      child: savedArticles.isEmpty && savedDoctors.isEmpty
          ? const ProfileEmptyState(
              message: 'Nothing saved yet. Bookmark articles or doctors to see them here.',
            )
          : ListView(
              padding: const EdgeInsets.fromLTRB(30, 34, 30, 30),
              children: [
                if (savedDoctors.isNotEmpty) ...[
                  const Text(
                    'Saved doctors',
                    style: AppTextStyles.pharmacyDetailSection,
                  ),
                  const SizedBox(height: 16),
                  ...savedDoctors.map(
                    (doctor) => Padding(
                      padding: const EdgeInsets.only(bottom: 16),
                      child: _SavedDoctorCard(doctor: doctor),
                    ),
                  ),
                  const SizedBox(height: 18),
                ],
                if (savedArticles.isNotEmpty) ...[
                  const Text(
                    'Saved articles',
                    style: AppTextStyles.pharmacyDetailSection,
                  ),
                  const SizedBox(height: 16),
                  ...savedArticles.map(
                    (article) => Padding(
                      padding: const EdgeInsets.only(bottom: 16),
                      child: _SavedArticleCard(article: article),
                    ),
                  ),
                ],
              ],
            ),
    );
  }
}

class _SavedDoctorCard extends StatelessWidget {
  const _SavedDoctorCard({required this.doctor});

  final dynamic doctor;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.white,
      borderRadius: BorderRadius.circular(9),
      child: InkWell(
        borderRadius: BorderRadius.circular(9),
        onTap: () {
          Navigator.of(context).push(
            MaterialPageRoute<void>(
              builder: (context) => DoctorDetailScreen(doctor: doctor),
            ),
          );
        },
        child: Container(
          height: 88,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(9),
            border: Border.all(color: const Color(0xFFE0EAFF), width: 1.2),
          ),
          padding: const EdgeInsets.all(12),
          child: Row(
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(6),
                child: Container(
                  width: 64,
                  height: 64,
                  color: doctor.backgroundColor,
                  alignment: Alignment.bottomCenter,
                  child: Image.asset(
                    doctor.imageAsset,
                    height: 72,
                    fit: BoxFit.contain,
                  ),
                ),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(doctor.name, style: AppTextStyles.doctorName),
                    const SizedBox(height: 8),
                    Text(
                      doctor.specialty,
                      style: AppTextStyles.pharmacyDetailMeta,
                    ),
                  ],
                ),
              ),
              const Icon(Icons.chevron_right, color: Color(0xFF777777), size: 28),
            ],
          ),
        ),
      ),
    );
  }
}

class _SavedArticleCard extends StatelessWidget {
  const _SavedArticleCard({required this.article});

  final dynamic article;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.white,
      borderRadius: BorderRadius.circular(9),
      child: InkWell(
        borderRadius: BorderRadius.circular(9),
        onTap: () {
          Navigator.of(context).push(
            MaterialPageRoute<void>(
              builder: (context) => ArticleDetailScreen(article: article),
            ),
          );
        },
        child: Container(
          height: 74,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(9),
            border: Border.all(color: const Color(0xFFE0EAFF), width: 1.2),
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
                    const SizedBox(height: 8),
                    Text(
                      '${article.date}    ${article.readMinutes}min read',
                      style: AppTextStyles.articleMeta,
                    ),
                  ],
                ),
              ),
              const Icon(Icons.bookmark, color: Color(0xFF3F82F6), size: 16),
            ],
          ),
        ),
      ),
    );
  }
}
