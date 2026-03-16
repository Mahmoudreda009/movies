import 'package:flutter/material.dart';
import 'package:movies/ui/utils/app_colors.dart';

class CustomBottomNavBar extends StatelessWidget {
  final int selectedIndex;
  final Function(int) onTabChanged;

  const CustomBottomNavBar({
    super.key,
    required this.selectedIndex,
    required this.onTabChanged,
  });

  final List<IconData> _navIcons = const [
    Icons.home,
    Icons.search,
    Icons.explore,
    Icons.person,
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
      decoration: BoxDecoration(
        color: AppColors.grey,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: List.generate(_navIcons.length, (index) {
          bool isSelected = selectedIndex == index;
          return GestureDetector(
            onTap: () {
              onTabChanged(index);
            },
            child: Icon(
              _navIcons[index],
              size: 32,
              color: isSelected
                  ? AppColors.yellow
                  : AppColors.white,
            ),
          );
        }),
      ),
    );
  }
}