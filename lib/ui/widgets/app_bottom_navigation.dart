import 'package:flutter/material.dart';
import 'package:healthcare/ui/theme/app_text_styles.dart';

enum AppBottomNavTab { home, reports, notification, profile }

class AppBottomNavigation extends StatelessWidget {
  const AppBottomNavigation({super.key, required this.activeTab});

  final AppBottomNavTab activeTab;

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
            selectedIcon: Icons.home_rounded,
            label: 'Home',
            selected: activeTab == AppBottomNavTab.home,
            onTap: () => _navigateTo(context, '/home'),
          ),
          _BottomNavItem(
            icon: Icons.monitor_heart_outlined,
            label: 'Reports',
            selected: activeTab == AppBottomNavTab.reports,
            onTap: () => _navigateTo(context, '/reports'),
          ),
          _BottomNavItem(
            icon: Icons.notifications_none,
            selectedIcon: Icons.notifications,
            label: 'Notification',
            selected: activeTab == AppBottomNavTab.notification,
            onTap: () => _navigateTo(context, '/notification'),
          ),
          _BottomNavItem(
            icon: Icons.person_outline,
            selectedIcon: Icons.person,
            label: 'Profile',
            selected: activeTab == AppBottomNavTab.profile,
            onTap: () => _navigateTo(context, '/profile'),
          ),
        ],
      ),
    );
  }

  void _navigateTo(BuildContext context, String route) {
    final currentRoute = ModalRoute.of(context)?.settings.name;
    if (currentRoute == route) {
      return;
    }
    Navigator.of(context).pushReplacementNamed(route);
  }
}

class _BottomNavItem extends StatelessWidget {
  const _BottomNavItem({
    required this.icon,
    required this.label,
    this.selectedIcon,
    this.selected = false,
    this.onTap,
  });

  final IconData icon;
  final IconData? selectedIcon;
  final String label;
  final bool selected;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final color = selected ? const Color(0xFF3F82F6) : const Color(0xFF7B7B7B);
    final displayIcon = selected ? (selectedIcon ?? icon) : icon;

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(8),
      child: SizedBox(
        width: 72,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(displayIcon, color: color, size: 28),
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
