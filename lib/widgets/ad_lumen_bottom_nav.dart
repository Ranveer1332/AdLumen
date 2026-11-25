import 'package:flutter/material.dart';

import '../theme/app_colors.dart';
import '../theme/app_typography.dart';

/// Element 7: Two-Tab Bottom Navigation Bar.
///
/// Designed strictly according to product specifications:
/// - Exactly two destinations: [Home] (index 0) and [History] (index 1).
/// - No clutter, no unrequested third tab (e.g., no Insights).
/// - Polished subtle top border and soft shadow elevation.
/// - Minimum 48x48 touch targets for mobile accessibility.
class AdLumenBottomNav extends StatelessWidget {
  /// The index of the currently active tab (0 = Home, 1 = History).
  final int currentIndex;

  /// Callback invoked when a tab is tapped.
  final ValueChanged<int>? onTabSelected;

  const AdLumenBottomNav({
    super.key,
    this.currentIndex = 0,
    this.onTabSelected,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.surface,
        border: const Border(
          top: BorderSide(color: AppColors.subtleBorder, width: 1),
        ),
        boxShadow: const [
          BoxShadow(
            color: Color(0x0A0B1C30),
            blurRadius: 12,
            offset: Offset(0, -2), // Negative Y offset casts shadow upward
          ),
        ],
      ),
      child: SafeArea(
        top: false, // Only apply padding to bottom home indicator / safe area
        child: SizedBox(
          height: 64,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              // Tab 0: Home
              _NavTabItem(
                label: 'Home',
                icon: Icons.home_rounded,
                isActive: currentIndex == 0,
                onTap: () => onTabSelected?.call(0),
              ),

              // Tab 1: History
              _NavTabItem(
                label: 'History',
                icon: Icons.history_rounded,
                isActive: currentIndex == 1,
                onTap: () => onTabSelected?.call(1),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// A single navigation item with an icon, label, and active tint.
class _NavTabItem extends StatelessWidget {
  final String label;
  final IconData icon;
  final bool isActive;
  final VoidCallback onTap;

  const _NavTabItem({
    required this.label,
    required this.icon,
    required this.isActive,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final activeColor = AppColors.primary;
    final inactiveColor = AppColors.onSurfaceVariant;
    final color = isActive ? activeColor : inactiveColor;

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Container(
        constraints: const BoxConstraints(minWidth: 80, minHeight: 48),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 24, color: color),
            const SizedBox(height: 3),
            Text(
              label,
              style: AppTypography.labelMd.copyWith(
                color: color,
                fontWeight: isActive ? FontWeight.w700 : FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
