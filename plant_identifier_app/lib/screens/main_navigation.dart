// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import '../theme/app_theme.dart';
// import 'home_screen.dart';
// import 'camera_screen.dart';
// import 'explore_screen.dart';
// import 'my_plants_screen.dart';
// import 'blogs_screen.dart';

// class MainNavigation extends StatefulWidget {
//   @override
//   _MainNavigationState createState() => _MainNavigationState();
// }

// class _MainNavigationState extends State<MainNavigation> {
//   int currentIndex = 0;

//   final List<Widget> screens = [
//     HomeScreen(),
//     CameraScreen(),
//     ExploreScreen(),
//     MyPlantsScreen(),
//     BlogsScreen(),
//   ];

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: screens[currentIndex],
//       bottomNavigationBar: Container(
//         decoration: BoxDecoration(
//           boxShadow: [
//             BoxShadow(
//               color: Colors.black.withOpacity(0.1),
//               blurRadius: 10,
//               offset: Offset(0, -2),
//             ),
//           ],
//         ),
//         child: BottomNavigationBar(
//           currentIndex: currentIndex,
//           onTap: (index) {
//             setState(() {
//               currentIndex = index;
//             });
//           },
//           type: BottomNavigationBarType.fixed,
//           backgroundColor: Colors.white,
//           selectedItemColor: AppTheme.primaryGreen,
//           unselectedItemColor: AppTheme.lightText,
//           selectedLabelStyle: TextStyle(
//             fontWeight: FontWeight.w600,
//             fontSize: 12,
//           ),
//           unselectedLabelStyle: TextStyle(
//             fontWeight: FontWeight.normal,
//             fontSize: 12,
//           ),
//           items: [
//             BottomNavigationBarItem(
//               icon: Icon(Icons.home_outlined),
//               activeIcon: Icon(Icons.home),
//               label: 'Home',
//             ),
//             BottomNavigationBarItem(
//               icon: Icon(Icons.camera_alt_outlined),
//               activeIcon: Icon(Icons.camera_alt),
//               label: 'Identify',
//             ),
//             BottomNavigationBarItem(
//               icon: Icon(Icons.explore_outlined),
//               activeIcon: Icon(Icons.explore),
//               label: 'Explore',
//             ),
//             BottomNavigationBarItem(
//               icon: Icon(Icons.eco_outlined),
//               activeIcon: Icon(Icons.eco),
//               label: 'My Plants',
//             ),
//             BottomNavigationBarItem(
//               icon: Icon(Icons.article_outlined),
//               activeIcon: Icon(Icons.article),
//               label: 'Blogs',
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }
import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:plant_identifier_app/controllers/bottomnav_controller.dart';
import '../theme/app_theme.dart';
import 'home_screen.dart';
import 'camera_screen.dart';
import 'explore_screen.dart';
import 'my_plants_screen.dart';
import 'blogs_screen.dart';

class MainNavigation extends StatelessWidget {
  final NavController navController = Get.put(NavController());

  final List<Widget> screens = [
    HomeScreen(),
    CameraScreen(),
    ExploreScreen(),
    MyPlantsScreen(),
    BlogsScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => Scaffold(
        body: screens[navController.currentIndex.value],
        bottomNavigationBar: CustomBottomNavBar(
          selectedIndex: navController.currentIndex.value,
          onItemTapped: navController.changeTab,
        ),
      ),
    );
  }
}

class CustomBottomNavBar extends StatelessWidget {
  final int selectedIndex;
  final Function(int) onItemTapped;

  const CustomBottomNavBar({
    super.key,
    required this.selectedIndex,
    required this.onItemTapped,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.all(12),
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(color: Colors.black12),
        borderRadius: BorderRadius.circular(40),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _navItem(Icons.home_outlined, Icons.home, 0),
          //_navItem(Icons.camera_alt_outlined, Icons.explore, 1),
          _navItem(Icons.explore_outlined, Icons.explore, 2),
          _centerAddButton(),
          _navItem(Icons.eco_outlined, Icons.eco, 3),
          _navItem(Icons.article_outlined, Icons.article, 4),
        ],
      ),
    );
  }

  Widget _navItem(IconData icon, IconData activeIcon, int index) {
    final bool isSelected = selectedIndex == index;
    return InkWell(
      onTap: () => onItemTapped(index),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            isSelected ? activeIcon : icon,
            size: 35,
            color: isSelected ? AppTheme.primaryGreen : AppTheme.lightText,
          ),
          const SizedBox(height: 4),
          if (isSelected)
            Container(
              width: 16,
              height: 2,
              decoration: BoxDecoration(
                color: AppTheme.primaryGreen,
                borderRadius: BorderRadius.circular(2),
              ),
            )
          else
            const SizedBox(height: 2),
        ],
      ),
    );
  }

  Widget _centerAddButton() {
    final bool isSelected = selectedIndex == 1;
    return GestureDetector(
      onTap: () => onItemTapped(1),
      child: Container(
        height: 50,
        width: 50,
        decoration: BoxDecoration(
          color: AppTheme.primaryGreen,
          shape: BoxShape.circle,
          boxShadow: [
            BoxShadow(
              color: AppTheme.primaryGreen.withOpacity(0.3),
              blurRadius: 8,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Icon(
          CupertinoIcons.camera,
          color: Colors.white,
          size: isSelected ? 32 : 28,
        ),
      ),
    );
  }
}
