import 'package:material_ui/material_ui.dart';
import 'package:rally/theme/app_theme.dart';
import 'package:rally/screens/pages/HomeScreen.dart';
import 'package:rally/screens/pages/WorkoutsScreen.dart';
import 'package:rally/screens/pages/ProgressScreen.dart';
import 'package:rally/screens/pages/ProfileScreen.dart';
class AppShell extends StatefulWidget {
  const AppShell({super.key,this.initialIndex = 0});
 final int initialIndex;
  @override
  State<AppShell> createState() => _AppShellState();
}

class _AppShellState extends State<AppShell> {
 late int index = widget.initialIndex;

  // Replace these placeholders with your real screens.
  final pages = const [
  HomeScreen(),
  WorkoutsScreen(),
  ProgressScreen(),
  ProfileScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;

    return Scaffold(
      extendBody: true, // lets the page run behind the floating bar
      body: IndexedStack(index: index, children: pages),
      bottomNavigationBar: SafeArea(
        child: Padding(
          // 12 from the left, right and bottom edges
          padding: const EdgeInsets.fromLTRB(12, 0, 12, 12),
          child: Container(
            decoration: BoxDecoration(
              color: scheme.surfaceContainer,
              borderRadius: BorderRadius.circular(AppRadius.xl),
              border: Border.all(color: scheme.outline, width: 1),
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(AppRadius.xl - 1),
              child: NavigationBar(
                selectedIndex: index,
                onDestinationSelected: (i) => setState(() => index = i),
                destinations: const [
                  NavigationDestination(
                    icon: Icon(Icons.home_outlined),
                    selectedIcon: Icon(Icons.home),
                    label: 'Home',
                  ),
                  NavigationDestination(
                    icon: Icon(Icons.fitness_center),
                    label: 'Workouts',
                  ),
                  NavigationDestination(
                    icon: Icon(Icons.bar_chart),
                    label: 'Progress',
                  ),
                  NavigationDestination(
                    icon: Icon(Icons.person_outline),
                    selectedIcon: Icon(Icons.person),
                    label: 'Profile',
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}