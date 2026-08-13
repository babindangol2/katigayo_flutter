// bottom_nav_entity.dart

import 'package:flutter/material.dart';

class BottomNavItemEntity {
  final IconData icon;
  final IconData selectedIcon;
  final String label;

  const BottomNavItemEntity({
    required this.icon,
    required this.selectedIcon,
    required this.label,
  });
}

/// Only the 4 real tabs. The center FAB (Add) is a separate action,
/// not a tab, so it isn't part of this list or of [selectedIndex].
/// Rendered order in the bar is: items[0], items[1], FAB, items[2], items[3].
const List<BottomNavItemEntity> kBottomNavItems = [
  BottomNavItemEntity(
    icon: Icons.home_outlined,
    selectedIcon: Icons.home,
    label: 'Home',
  ),
  BottomNavItemEntity(
    icon: Icons.receipt_long_outlined,
    selectedIcon: Icons.receipt_long,
    label: 'Transactions',
  ),
  BottomNavItemEntity(
    icon: Icons.insert_chart_outlined,
    selectedIcon: Icons.insert_chart,
    label: 'Reports',
  ),
  BottomNavItemEntity(
    icon: Icons.menu_outlined,
    selectedIcon: Icons.menu,
    label: 'More',
  ),
];
