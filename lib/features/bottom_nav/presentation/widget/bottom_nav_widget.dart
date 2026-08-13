// bottom_nav_bar_widget.dart

import 'package:flutter/material.dart';

import '../../domain/entity/bottom_nav_entity.dart';

class BottomNavBarWidget extends StatelessWidget {
  const BottomNavBarWidget({
    super.key,
    required this.selectedIndex,
    required this.onTabSelected,
    required this.onAddTap,
  });

  /// Index into [kBottomNavItems] (0-3). Does not include the FAB.
  final int selectedIndex;

  /// Called with the tapped tab's index (0-3).
  final ValueChanged<int> onTabSelected;

  /// Called when the center Add (+) button is tapped.
  final VoidCallback onAddTap;

  static const Color _primaryNavy = Color(0xFF1E3A8A);

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: const [
          BoxShadow(
            color: Color.fromARGB(13, 0, 0, 0),
            blurRadius: 10,
            offset: Offset(0, -2),
          ),
        ],
      ),
      child: SafeArea(
        child: SizedBox(
          height: 64,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _buildNavItem(0),
              _buildNavItem(1),
              _buildCenterFabItem(),
              _buildNavItem(2),
              _buildNavItem(3),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildNavItem(int index) {
    final item = kBottomNavItems[index];
    final isSelected = selectedIndex == index;

    return InkWell(
      onTap: () => onTabSelected(index),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            isSelected ? item.selectedIcon : item.icon,
            color: isSelected ? _primaryNavy : Colors.grey.shade600,
            size: 22,
          ),
          const SizedBox(height: 2),
          Text(
            item.label,
            style: TextStyle(
              fontSize: 11,
              fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
              color: isSelected ? _primaryNavy : Colors.grey.shade600,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCenterFabItem() {
    return GestureDetector(
      onTap: onAddTap,
      child: Container(
        width: 44,
        height: 44,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: const Color(0xFF2563EB),
          boxShadow: const [
            BoxShadow(
              color: Color.fromARGB(76, 37, 99, 235),
              blurRadius: 8,
              offset: Offset(0, 4),
            ),
          ],
        ),
        child: const Icon(Icons.add, color: Colors.white, size: 26),
      ),
    );
  }
}
