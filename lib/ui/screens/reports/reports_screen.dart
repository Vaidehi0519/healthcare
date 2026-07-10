import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:healthcare/ui/theme/app_text_styles.dart';
import 'package:healthcare/ui/widgets/app_bottom_navigation.dart';

class ReportsScreen extends StatelessWidget {
  const ReportsScreen({super.key});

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
            SafeArea(
              child: SingleChildScrollView(
                padding: EdgeInsets.fromLTRB(
                  30,
                  65,
                  30,
                  MediaQuery.of(context).padding.bottom + 112,
                ),
                child: const Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    _HeartRateCard(),
                    SizedBox(height: 40),
                    _MetricGrid(),
                    SizedBox(height: 52),
                    Text(
                      'Latest report',
                      style: AppTextStyles.latestReportTitle,
                    ),
                    SizedBox(height: 38),
                    _ReportListCard(date: 'Jul 10, 2023'),
                    SizedBox(height: 30),
                    _ReportListCard(date: 'Jul 5, 2023'),
                  ],
                ),
              ),
            ),
            const Positioned(
              left: 0,
              right: 0,
              bottom: 0,
              child: const AppBottomNavigation(
                activeTab: AppBottomNavTab.reports,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _HeartRateCard extends StatelessWidget {
  const _HeartRateCard();

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 145,
      decoration: BoxDecoration(
        color: const Color(0xFFDCE8FA),
        borderRadius: BorderRadius.circular(5),
      ),
      padding: const EdgeInsets.fromLTRB(41, 29, 20, 24),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Heart rate',
                  style: AppTextStyles.reportMetricTitle,
                ),
                const Spacer(),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    const Text('97', style: AppTextStyles.heartRateValue),
                    Padding(
                      padding: const EdgeInsets.only(left: 8, bottom: 8),
                      child: Text('bpm', style: AppTextStyles.heartRateUnit),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(width: 17),
          const SizedBox(
            width: 145,
            height: 82,
            child: CustomPaint(painter: _HeartRatePainter()),
          ),
        ],
      ),
    );
  }
}

class _HeartRatePainter extends CustomPainter {
  const _HeartRatePainter();

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = const Color(0xFF18191E)
      ..strokeWidth = 2.4
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.square
      ..strokeJoin = StrokeJoin.miter;

    final path = Path()
      ..moveTo(0, size.height * 0.70)
      ..lineTo(size.width * 0.12, size.height * 0.70)
      ..lineTo(size.width * 0.25, size.height * 0.28)
      ..lineTo(size.width * 0.34, size.height * 0.70)
      ..lineTo(size.width * 0.42, size.height * 0.42)
      ..lineTo(size.width * 0.50, size.height * 0.70)
      ..lineTo(size.width * 0.63, size.height * 0.00)
      ..lineTo(size.width * 0.74, size.height * 0.70)
      ..lineTo(size.width * 0.86, size.height * 0.45)
      ..lineTo(size.width, size.height * 0.45);

    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class _MetricGrid extends StatelessWidget {
  const _MetricGrid();

  @override
  Widget build(BuildContext context) {
    return const Row(
      children: [
        Expanded(
          child: _SmallMetricCard(
            title: 'Blood Group',
            value: 'A+',
            backgroundColor: Color(0xFFE0C4D0),
            icon: Icons.bloodtype,
            iconColor: Color(0xFFA64D78),
          ),
        ),
        SizedBox(width: 45),
        Expanded(
          child: _SmallMetricCard(
            title: 'Weight',
            value: '103lbs',
            backgroundColor: Color(0xFFF8EEDC),
            icon: Icons.fitness_center,
            iconColor: Color(0xFFD7B16B),
          ),
        ),
      ],
    );
  }
}

class _SmallMetricCard extends StatelessWidget {
  const _SmallMetricCard({
    required this.title,
    required this.value,
    required this.backgroundColor,
    required this.icon,
    required this.iconColor,
  });

  final String title;
  final String value;
  final Color backgroundColor;
  final IconData icon;
  final Color iconColor;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 174,
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(5),
      ),
      padding: const EdgeInsets.fromLTRB(20, 22, 14, 28),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: iconColor, size: 30),
          const Spacer(),
          Text(title, style: AppTextStyles.reportMetricTitle),
          const SizedBox(height: 31),
          Text(value, style: AppTextStyles.reportCardValue),
        ],
      ),
    );
  }
}

class _ReportListCard extends StatelessWidget {
  const _ReportListCard({required this.date});

  final String date;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 67,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(5),
        border: Border.all(color: const Color(0xFFE1E1E1)),
      ),
      padding: const EdgeInsets.fromLTRB(10, 7, 18, 7),
      child: Row(
        children: [
          Container(
            width: 54,
            height: 53,
            decoration: BoxDecoration(
              color: const Color(0xFFE9EFFF),
              borderRadius: BorderRadius.circular(6),
            ),
            child: const Icon(
              Icons.monitor_heart_outlined,
              color: Color(0xFF3F82F6),
              size: 28,
            ),
          ),
          const SizedBox(width: 13),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Text(
                  'General report',
                  style: AppTextStyles.reportListTitle,
                ),
                const SizedBox(height: 8),
                Text(date, style: AppTextStyles.reportListDate),
              ],
            ),
          ),
          const Icon(Icons.more_horiz, color: Color(0xFF18191E), size: 25),
        ],
      ),
    );
  }
}
