import 'package:flutter/material.dart';
import 'package:real_estate_app/features/discovery/presentation/screens/buyerscreen.dart';
import 'package:real_estate_app/features/profile/presentation/screens/notification_screen.dart';
import 'package:real_estate_app/features/profile/presentation/screens/profile_screen.dart';
import 'package:real_estate_app/features/profile/presentation/screens/saveproperties.dart';
import 'package:real_estate_app/features/widgets/buildbottomnavbar.dart';

class UserDashBoardScreen extends StatefulWidget {
  const UserDashBoardScreen({super.key});

  @override
  State<UserDashBoardScreen> createState() => _UserDashBoardScreenState();
}

class _UserDashBoardScreenState extends State<UserDashBoardScreen> {
  int _currentIndex = 0;

  final List<IconData> navIcons = [
    Icons.home_filled,
    Icons.favorite_border,
    Icons.message_outlined,
    Icons.person_outline,
  ];

  final List<Widget> screens = [
    BuyerHomeScreen(),
    SavedPropertiesScreen(),
    NotificationsScreen(),
    ProfileScreen(),
  ];
  final List<String> navLabels = ["Home", "Saved", "Messages", "Profile"];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: screens[_currentIndex],
      bottomNavigationBar: BuildBottomNavBar(
        currentIndex: _currentIndex,
        onTap: (index) {
          setState(() {
            _currentIndex = index;
          });
        },
        icons: navIcons,
        labels: navLabels,
      ),
    );
  }
}
