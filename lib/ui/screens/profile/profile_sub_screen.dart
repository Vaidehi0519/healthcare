import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:healthcare/ui/theme/app_text_styles.dart';

class ProfileSubScreen extends StatelessWidget {
  const ProfileSubScreen({
    super.key,
    required this.title,
    required this.child,
    this.floatingAction,
  });

  final String title;
  final Widget child;
  final Widget? floatingAction;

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
              _ProfileSubScreenHeader(title: title),
              Expanded(child: child),
            ],
          ),
        ),
        floatingActionButton: floatingAction,
      ),
    );
  }
}

class _ProfileSubScreenHeader extends StatelessWidget {
  const _ProfileSubScreenHeader({required this.title});

  final String title;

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
            Expanded(
              child: Center(
                child: Text(title, style: AppTextStyles.screenTitle),
              ),
            ),
            const SizedBox(width: 40),
          ],
        ),
      ),
    );
  }
}

class ProfileEmptyState extends StatelessWidget {
  const ProfileEmptyState({super.key, required this.message});

  final String message;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(30),
        child: Text(
          message,
          textAlign: TextAlign.center,
          style: AppTextStyles.articleMeta,
        ),
      ),
    );
  }
}
