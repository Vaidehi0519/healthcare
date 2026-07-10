import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:healthcare/ui/theme/app_text_styles.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController _pageController = PageController();
  int _selectedPage = 0;

  static const List<_DoctorOnboardingPageData> _doctorPages = [
    _DoctorOnboardingPageData(
      imageAsset: 'assets/onboarding_doctor_female.png',
      title: 'Find a lot of specialist\ndoctors in one place',
      imageTop: 122,
      imageLeft: 49,
      imageWidth: 296,
    ),
    _DoctorOnboardingPageData(
      imageAsset: 'assets/onboarding_doctor_male.png',
      title: 'Get advice only from a\ndoctor you believe in.',
      imageTop: 122,
      imageLeft: 64,
      imageWidth: 296,
    ),
  ];

  int get _pageCount => _doctorPages.length + 1;

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  void _handleNext() {
    if (_selectedPage == _pageCount - 1) {
      return;
    }

    _pageController.nextPage(
      duration: const Duration(milliseconds: 320),
      curve: Curves.easeOutCubic,
    );
  }

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.dark.copyWith(
        statusBarColor: Colors.white,
        systemNavigationBarColor: Colors.white,
      ),
      child: Scaffold(
        backgroundColor: Colors.white,
        body: Stack(
          children: [
            PageView.builder(
              controller: _pageController,
              itemCount: _pageCount,
              onPageChanged: (page) => setState(() => _selectedPage = page),
              itemBuilder: (context, index) {
                if (index == _doctorPages.length) {
                  return const _GetStartedPage();
                }

                return _DoctorOnboardingPage(data: _doctorPages[index]);
              },
            ),
            if (_selectedPage < _doctorPages.length) ...[
              const Positioned(
                top: 66,
                right: 30,
                child: Text('skip', style: AppTextStyles.onboardingSkip),
              ),
              Positioned(
                left: 30,
                bottom: 82,
                child: _PageIndicator(
                  count: _pageCount,
                  selectedPage: _selectedPage,
                ),
              ),
              Positioned(
                right: 30,
                bottom: 57,
                child: _NextButton(onPressed: _handleNext),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

class _DoctorOnboardingPage extends StatelessWidget {
  const _DoctorOnboardingPage({required this.data});

  final _DoctorOnboardingPageData data;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final widthScale = constraints.maxWidth / 360;
        final heightScale = constraints.maxHeight / 800;
        final scale = widthScale.clamp(0.92, 1.2);

        return Stack(
          children: [
            Positioned(
              top: data.imageTop * heightScale,
              left: data.imageLeft * widthScale,
              child: Image.asset(
                data.imageAsset,
                width: data.imageWidth * scale,
                fit: BoxFit.contain,
              ),
            ),
            Positioned(
              left: 30 * widthScale,
              right: 26 * widthScale,
              bottom: 131 * heightScale,
              child: Text(data.title, style: AppTextStyles.onboardingTitle),
            ),
          ],
        );
      },
    );
  }
}

class _GetStartedPage extends StatelessWidget {
  const _GetStartedPage();

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: LayoutBuilder(
        builder: (context, constraints) {
          final widthScale = constraints.maxWidth / 360;
          final topSpacing = (165 * (constraints.maxHeight / 800)).clamp(
            112.0,
            176.0,
          );

          return Padding(
            padding: EdgeInsets.symmetric(horizontal: 55 * widthScale),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                SizedBox(height: topSpacing),
                Center(
                  child: SvgPicture.asset(
                    'assets/logo.svg',
                    width: 120,
                    height: 108,
                    fit: BoxFit.contain,
                  ),
                ),
                const SizedBox(height: 12),
                const Text(
                  'Healthcare',
                  textAlign: TextAlign.center,
                  style: AppTextStyles.onboardingBrand,
                ),
                const SizedBox(height: 30),
                const Text(
                  "Let's get started!",
                  textAlign: TextAlign.center,
                  style: AppTextStyles.onboardingCtaTitle,
                ),
                const SizedBox(height: 6),
                const Text(
                  'Login to Stay healthy and fit',
                  textAlign: TextAlign.center,
                  style: AppTextStyles.onboardingCtaSubtitle,
                ),
                const SizedBox(height: 43),
                _OnboardingActionButton(
                  label: 'Login',
                  type: _OnboardingActionButtonType.primary,
                  onPressed: () {
                    Navigator.of(context).pushNamed('/sign-in');
                  },
                ),
                const SizedBox(height: 16),
                _OnboardingActionButton(
                  label: 'Sign Up',
                  type: _OnboardingActionButtonType.secondary,
                  onPressed: () {
                    Navigator.of(context).pushNamed('/sign-up');
                  },
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}

enum _OnboardingActionButtonType { primary, secondary }

class _OnboardingActionButton extends StatelessWidget {
  const _OnboardingActionButton({
    required this.label,
    required this.type,
    this.onPressed,
  });

  final String label;
  final _OnboardingActionButtonType type;
  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) {
    final isPrimary = type == _OnboardingActionButtonType.primary;

    return SizedBox(
      height: 57,
      child: OutlinedButton(
        onPressed: onPressed ?? () {},
        style: OutlinedButton.styleFrom(
          backgroundColor: isPrimary ? const Color(0xFF3F82F6) : Colors.white,
          foregroundColor: isPrimary ? Colors.white : const Color(0xFF3F82F6),
          side: const BorderSide(color: Color(0xFF3F82F6)),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(29),
          ),
          padding: EdgeInsets.zero,
        ),
        child: Text(
          label,
          style: isPrimary
              ? AppTextStyles.primaryButton
              : AppTextStyles.secondaryButton,
        ),
      ),
    );
  }
}

class _PageIndicator extends StatelessWidget {
  const _PageIndicator({required this.count, required this.selectedPage});

  final int count;
  final int selectedPage;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: List.generate(count, (index) {
        final isSelected = index == selectedPage;

        return AnimatedContainer(
          duration: const Duration(milliseconds: 220),
          curve: Curves.easeOut,
          width: isSelected ? 14 : 12,
          height: 3,
          margin: EdgeInsets.only(right: index == count - 1 ? 0 : 3),
          decoration: BoxDecoration(
            color: isSelected
                ? const Color(0xFF3F82F6)
                : const Color(0xFF3F82F6).withValues(alpha: 0.72),
            borderRadius: BorderRadius.circular(2),
          ),
        );
      }),
    );
  }
}

class _NextButton extends StatelessWidget {
  const _NextButton({required this.onPressed});

  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 56,
      height: 56,
      child: Material(
        color: const Color(0xFF3F82F6),
        shape: const CircleBorder(),
        child: InkWell(
          customBorder: const CircleBorder(),
          onTap: onPressed,
          child: const Icon(Icons.arrow_forward, color: Colors.white, size: 25),
        ),
      ),
    );
  }
}

class _DoctorOnboardingPageData {
  const _DoctorOnboardingPageData({
    required this.imageAsset,
    required this.title,
    required this.imageTop,
    required this.imageLeft,
    required this.imageWidth,
  });

  final String imageAsset;
  final String title;
  final double imageTop;
  final double imageLeft;
  final double imageWidth;
}
