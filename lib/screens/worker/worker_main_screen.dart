// import 'package:eco_snap/screens/worker/complted_task_screen.dart';
// import 'package:flutter/material.dart';
// import 'package:provider/provider.dart';
// import '../../providers/auth_provider.dart';
// import '../../providers/historyprovider.dart';
// import 'worker_home_screen.dart';
// import 'profile_screen.dart';

// class WorkerMainScreen extends StatefulWidget {
//   const WorkerMainScreen({super.key});

//   @override
//   State<WorkerMainScreen> createState() => _WorkerMainScreenState();
// }

// class _WorkerMainScreenState extends State<WorkerMainScreen> {
//   int _currentIndex = 0;

//   @override
//   void initState() {
//     super.initState();
//     WidgetsBinding.instance.addPostFrameCallback((_) {
//       final user = Provider.of<AuthProvider>(context, listen: false).user;
//       if (user != null) {
//         // Fetch history/details using the user ID
//         Provider.of<HistoryProvider>(context, listen: false).fetchWorkerHistory(user.id);
//       }
//     });
//   }

//   final List<Widget> _pages = [
//     const WorkerHomeScreen(),
//    CompletedTaskScreen(),
//     const WorkerProfileScreen(),
//   ];

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: _pages[_currentIndex],
//       bottomNavigationBar: NavigationBar(
//         selectedIndex: _currentIndex,
//         onDestinationSelected: (index) {
//           setState(() {
//             _currentIndex = index;
//           });
//         },
//         destinations: const [
//           NavigationDestination(
          
//             icon: Icon(Icons.assignment_outlined),
//             selectedIcon: Icon(Icons.assignment),
//             label: 'Tasks',
//           ),
//           NavigationDestination(
//             icon: Icon(Icons.check_circle_outline),
//             selectedIcon: Icon(Icons.check_circle),
//             label: 'Completed',
//           ),
//           NavigationDestination(
//             icon: Icon(Icons.person_outline),
//             selectedIcon: Icon(Icons.person),
//             label: 'Profile',
//           ),
//         ],
//       ),
//     );
//   }
// }
import 'package:eco_snap/core/app_theme.dart';
import 'package:eco_snap/screens/worker/complted_task_screen.dart';
import 'package:eco_snap/screens/worker/profile_screen.dart';
import 'package:eco_snap/screens/worker/worker_home_screen.dart';
import 'package:flutter/material.dart';
import 'package:google_nav_bar/google_nav_bar.dart';
import 'package:line_icons/line_icons.dart';



class WorkerMainScreen extends StatefulWidget {
  const WorkerMainScreen({super.key});

  @override
  _WorkerMainScreenState createState() => _WorkerMainScreenState();
}

class _WorkerMainScreenState extends State<WorkerMainScreen> {
  int _selectedIndex = 0;
  static const TextStyle optionStyle =
      TextStyle(fontSize: 30, fontWeight: FontWeight.w600);
  static const List<Widget> _widgetOptions = <Widget>[
     WorkerHomeScreen(),
   CompletedTaskScreen(),
    WorkerProfileScreen(),
 
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
     
      body: Center(
        child: _widgetOptions.elementAt(_selectedIndex),
      ),
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          boxShadow: [
            BoxShadow(
              blurRadius: 20,
              color: Colors.black.withOpacity(.1),
            )
          ],
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 15.0, vertical: 8),
            child: GNav(
              textStyle: TextStyle(color: Colors.white,fontWeight: FontWeight.bold),
              rippleColor: AppTColors.primaryGreen,
              hoverColor: AppTColors.primaryGreen,
              gap: 8,
              activeColor: Colors.white,
              iconSize: 20,
              
              padding: EdgeInsets.symmetric(horizontal: 20, vertical: 12),
              duration: Duration(milliseconds: 400),
              tabBackgroundColor: AppTColors.primaryGreen,
              color: AppTColors.primaryGreen,
              tabs: [
                GButton(
                  icon: LineIcons.tasks,
                  text: 'Task',
                ),
                GButton(
                  icon: LineIcons.list,
                  text: 'History',
                ),
             
                GButton(
                  icon: LineIcons.user,
                  text: 'Profile',
                ),
              ],
              selectedIndex: _selectedIndex,
              onTabChange: (index) {
                setState(() {
                  _selectedIndex = index;
                });
              },
            ),
          ),
        ),
      ),
    );
  }
}