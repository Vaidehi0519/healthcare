import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:healthcare/ui/theme/app_text_styles.dart';
import 'package:healthcare/ui/widgets/app_bottom_navigation.dart';

class NotificationScreen extends StatefulWidget {
  const NotificationScreen({super.key});

  @override
  State<NotificationScreen> createState() => _NotificationScreenState();
}

class _NotificationScreenState extends State<NotificationScreen> {
  final List<_NotificationItem> _alerts = <_NotificationItem>[
    const _NotificationItem(
      title: 'Medication reminder',
      message: 'Take Panadol after lunch today.',
      icon: Icons.medication_outlined,
    ),
    const _NotificationItem(
      title: 'Appointment update',
      message: 'Your doctor appointment is ready to confirm.',
      icon: Icons.calendar_today_outlined,
    ),
    const _NotificationItem(
      title: 'Health report',
      message: 'Your latest heart-rate report is available.',
      icon: Icons.monitor_heart_outlined,
    ),
  ];

  bool _allRead = false;

  void _markAllRead() {
    setState(() => _allRead = true);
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
            SafeArea(
              child: Padding(
                padding: EdgeInsets.fromLTRB(
                  30,
                  55,
                  30,
                  MediaQuery.of(context).padding.bottom + 112,
                ),
                child: _allRead
                    ? const _CaughtUpState()
                    : Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          Row(
                            children: [
                              const Expanded(
                                child: Text(
                                  'Notifications',
                                  style: AppTextStyles.screenTitle,
                                ),
                              ),
                              TextButton(
                                onPressed: _markAllRead,
                                child: const Text(
                                  'Mark all read',
                                  style: AppTextStyles.homeSeeAll,
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 22),
                          ..._alerts.map(
                            (alert) => Padding(
                              padding: const EdgeInsets.only(bottom: 14),
                              child: _NotificationTile(alert: alert),
                            ),
                          ),
                        ],
                      ),
              ),
            ),
            const Positioned(
              left: 0,
              right: 0,
              bottom: 0,
              child: AppBottomNavigation(
                activeTab: AppBottomNavTab.notification,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _NotificationItem {
  const _NotificationItem({
    required this.title,
    required this.message,
    required this.icon,
  });

  final String title;
  final String message;
  final IconData icon;
}

class _NotificationTile extends StatelessWidget {
  const _NotificationTile({required this.alert});

  final _NotificationItem alert;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFFF7FAFF),
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: const Color(0xFFE0EAFF), width: 1.2),
      ),
      padding: const EdgeInsets.all(14),
      child: Row(
        children: [
          Container(
            width: 42,
            height: 42,
            decoration: const BoxDecoration(
              color: Color(0xFFE9EFFF),
              shape: BoxShape.circle,
            ),
            child: Icon(alert.icon, color: const Color(0xFF3F82F6), size: 23),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(alert.title, style: AppTextStyles.pharmacyProductName),
                const SizedBox(height: 6),
                Text(alert.message, style: AppTextStyles.pharmacyDetailMeta),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _CaughtUpState extends StatelessWidget {
  const _CaughtUpState();

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const SizedBox(
            width: 220,
            height: 190,
            child: _NoNotificationIllustration(),
          ),
          const SizedBox(height: 24),
          const Text(
            'You’re all caught up',
            style: AppTextStyles.pharmacyDetailSection,
          ),
          const SizedBox(height: 8),
          const Text(
            'New health updates and reminders will appear here.',
            textAlign: TextAlign.center,
            style: AppTextStyles.pharmacyDetailMeta,
          ),
        ],
      ),
    );
  }
}

class _NoNotificationIllustration extends StatelessWidget {
  const _NoNotificationIllustration();

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      painter: _NoNotificationPainter(),
      child: const SizedBox.expand(),
    );
  }
}

class _NoNotificationPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final faintPaint = Paint()..color = const Color(0xFFF2F2F2);
    final faintStroke = Paint()
      ..color = const Color(0xFFECECEC)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 3;
    final blue = Paint()..color = const Color(0xFF4B82F4);
    final lightBlue = Paint()..color = const Color(0xFFD8E6FF);
    final navy = Paint()..color = const Color(0xFF14386A);
    final skin = Paint()..color = const Color(0xFFFFB36E);
    final darkClothes = Paint()..color = const Color(0xFF314048);

    canvas.drawRect(
      Rect.fromLTWH(
        size.width * 0.05,
        size.height * 0.20,
        size.width * 0.39,
        size.height * 0.62,
      ),
      faintPaint,
    );
    canvas.drawRect(
      Rect.fromLTWH(
        size.width * 0.61,
        size.height * 0.20,
        size.width * 0.39,
        size.height * 0.62,
      ),
      faintPaint,
    );
    for (var i = 0; i < 5; i++) {
      canvas.drawLine(
        Offset(size.width * 0.09, size.height * (0.27 + i * 0.10)),
        Offset(size.width * 0.40, size.height * (0.27 + i * 0.10)),
        faintStroke,
      );
      canvas.drawLine(
        Offset(size.width * 0.65, size.height * (0.27 + i * 0.10)),
        Offset(size.width * 0.96, size.height * (0.27 + i * 0.10)),
        faintStroke,
      );
    }

    final window = RRect.fromRectAndRadius(
      Rect.fromLTWH(
        size.width * 0.16,
        size.height * 0.36,
        size.width * 0.58,
        size.height * 0.38,
      ),
      const Radius.circular(5),
    );
    canvas.drawRRect(window, lightBlue);
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(
          size.width * 0.15,
          size.height * 0.33,
          size.width * 0.58,
          size.height * 0.09,
        ),
        const Radius.circular(5),
      ),
      blue,
    );
    canvas.drawRect(
      Rect.fromLTWH(
        size.width * 0.17,
        size.height * 0.41,
        size.width * 0.52,
        size.height * 0.29,
      ),
      Paint()..color = Colors.white,
    );
    canvas.drawCircle(
      Offset(size.width * 0.19, size.height * 0.375),
      2,
      Paint()..color = Colors.white,
    );
    canvas.drawCircle(
      Offset(size.width * 0.22, size.height * 0.375),
      2,
      Paint()..color = Colors.white,
    );
    canvas.drawCircle(
      Offset(size.width * 0.25, size.height * 0.375),
      2,
      Paint()..color = Colors.white,
    );

    final documentStroke = Paint()
      ..color = const Color(0xFF4B82F4)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.2;
    final doc = Path()
      ..moveTo(size.width * 0.41, size.height * 0.50)
      ..lineTo(size.width * 0.50, size.height * 0.50)
      ..lineTo(size.width * 0.56, size.height * 0.56)
      ..lineTo(size.width * 0.56, size.height * 0.68)
      ..lineTo(size.width * 0.41, size.height * 0.68)
      ..close();
    canvas.drawPath(doc, documentStroke);
    canvas.drawLine(
      Offset(size.width * 0.50, size.height * 0.50),
      Offset(size.width * 0.50, size.height * 0.56),
      documentStroke,
    );
    canvas.drawLine(
      Offset(size.width * 0.50, size.height * 0.56),
      Offset(size.width * 0.56, size.height * 0.56),
      documentStroke,
    );
    canvas.drawArc(
      Rect.fromLTWH(
        size.width * 0.46,
        size.height * 0.58,
        size.width * 0.05,
        size.height * 0.05,
      ),
      3.4,
      2.5,
      false,
      documentStroke,
    );
    final noDataStyle = TextStyle(
      color: const Color(0xFF4B82F4),
      fontFamily: AppTextStyles.fontFamily,
      fontSize: size.width * 0.035,
      fontWeight: FontWeight.w700,
    );
    final textPainter = TextPainter(
      text: TextSpan(text: 'NO DATA', style: noDataStyle),
      textDirection: TextDirection.ltr,
    )..layout();
    textPainter.paint(canvas, Offset(size.width * 0.405, size.height * 0.70));

    canvas.drawCircle(
      Offset(size.width * 0.79, size.height * 0.35),
      size.width * 0.035,
      skin,
    );
    final hair = Path()
      ..moveTo(size.width * 0.75, size.height * 0.32)
      ..quadraticBezierTo(
        size.width * 0.83,
        size.height * 0.25,
        size.width * 0.87,
        size.height * 0.34,
      )
      ..quadraticBezierTo(
        size.width * 0.84,
        size.height * 0.39,
        size.width * 0.78,
        size.height * 0.37,
      )
      ..close();
    canvas.drawPath(hair, navy);
    canvas.drawCircle(
      Offset(size.width * 0.86, size.height * 0.28),
      size.width * 0.025,
      navy,
    );

    final body = Path()
      ..moveTo(size.width * 0.74, size.height * 0.40)
      ..lineTo(size.width * 0.86, size.height * 0.40)
      ..lineTo(size.width * 0.88, size.height * 0.58)
      ..lineTo(size.width * 0.70, size.height * 0.58)
      ..close();
    canvas.drawPath(body, blue);
    canvas.drawRect(
      Rect.fromLTWH(
        size.width * 0.71,
        size.height * 0.57,
        size.width * 0.18,
        size.height * 0.28,
      ),
      darkClothes,
    );
    canvas.drawLine(
      Offset(size.width * 0.76, size.height * 0.40),
      Offset(size.width * 0.66, size.height * 0.34),
      Paint()
        ..color = const Color(0xFFFFB36E)
        ..strokeWidth = 5
        ..strokeCap = StrokeCap.round,
    );
    canvas.drawLine(
      Offset(size.width * 0.84, size.height * 0.40),
      Offset(size.width * 0.92, size.height * 0.31),
      Paint()
        ..color = const Color(0xFFFFB36E)
        ..strokeWidth = 5
        ..strokeCap = StrokeCap.round,
    );
    canvas.drawLine(
      Offset(size.width * 0.75, size.height * 0.84),
      Offset(size.width * 0.70, size.height * 0.96),
      Paint()
        ..color = darkClothes.color
        ..strokeWidth = 7
        ..strokeCap = StrokeCap.round,
    );
    canvas.drawLine(
      Offset(size.width * 0.84, size.height * 0.84),
      Offset(size.width * 0.87, size.height * 0.96),
      Paint()
        ..color = darkClothes.color
        ..strokeWidth = 7
        ..strokeCap = StrokeCap.round,
    );
    canvas.drawLine(
      Offset(size.width * 0.07, size.height * 0.98),
      Offset(size.width * 0.95, size.height * 0.98),
      faintStroke,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
