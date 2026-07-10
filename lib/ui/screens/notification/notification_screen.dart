import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:healthcare/ui/theme/app_text_styles.dart';

class NotificationScreen extends StatelessWidget {
  const NotificationScreen({super.key});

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
            Center(
              child: Transform.translate(
                offset: const Offset(0, -8),
                child: const SizedBox(
                  width: 260,
                  height: 240,
                  child: _NoNotificationIllustration(),
                ),
              ),
            ),
            const Positioned(
              left: 0,
              right: 0,
              bottom: 0,
              child: _NotificationBottomNavigation(),
            ),
          ],
        ),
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

class _NotificationBottomNavigation extends StatelessWidget {
  const _NotificationBottomNavigation();

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 80 + MediaQuery.of(context).padding.bottom,
      padding: EdgeInsets.only(
        left: 20,
        right: 20,
        top: 12,
        bottom: MediaQuery.of(context).padding.bottom,
      ),
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.12),
            blurRadius: 12,
            offset: const Offset(0, -3),
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          _BottomNavItem(
            icon: Icons.home_outlined,
            label: 'Home',
            onTap: () => Navigator.of(context).pushReplacementNamed('/home'),
          ),
          _BottomNavItem(
            icon: Icons.monitor_heart_outlined,
            label: 'Reports',
            onTap: () => Navigator.of(context).pushReplacementNamed('/reports'),
          ),
          const _BottomNavItem(
            icon: Icons.notifications,
            label: 'Notification',
            selected: true,
          ),
          _BottomNavItem(
            icon: Icons.person_outline,
            label: 'Profile',
            onTap: () => Navigator.of(context).pushReplacementNamed('/profile'),
          ),
        ],
      ),
    );
  }
}

class _BottomNavItem extends StatelessWidget {
  const _BottomNavItem({
    required this.icon,
    required this.label,
    this.selected = false,
    this.onTap,
  });

  final IconData icon;
  final String label;
  final bool selected;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final color = selected ? const Color(0xFF3F82F6) : const Color(0xFF7B7B7B);

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(8),
      child: SizedBox(
        width: 72,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, color: color, size: 28),
            const SizedBox(height: 6),
            Text(
              label,
              maxLines: 1,
              overflow: TextOverflow.visible,
              style: selected
                  ? AppTextStyles.bottomNavSelected
                  : AppTextStyles.bottomNav,
            ),
          ],
        ),
      ),
    );
  }
}
