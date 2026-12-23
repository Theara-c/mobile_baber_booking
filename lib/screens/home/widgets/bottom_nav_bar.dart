
import '../../../theme/app_colors.dart';
import 'package:flutter/material.dart';

class BottomNavBar extends StatelessWidget {
  final int selectedIndex;
  final ValueChanged<int> onItemSelected;

  const BottomNavBar({
    super.key,
    required this.selectedIndex,
    required this.onItemSelected,
  });

  @override
  Widget build(BuildContext context) {
    final items = [
      Icons.home_outlined,
      Icons.favorite_border,
      Icons.calendar_month_outlined,
      Icons.person_outline,
    ];

    final labels = [
      'Home',
      'Favorites',
      'Bookings',
      'Profile',
    ];

    return BottomNavigationBar(
      currentIndex: selectedIndex,
      onTap: onItemSelected,
      type: BottomNavigationBarType.fixed,
      backgroundColor: kSurface,
      selectedItemColor: kAccent,
      unselectedItemColor: Colors.grey,
      selectedFontSize: 12,
      unselectedFontSize: 12,
      items: List.generate(items.length, (index) {
        return BottomNavigationBarItem(
          icon: Icon(items[index]),
          label: labels[index],
        );
      }),
    );
  }
}
