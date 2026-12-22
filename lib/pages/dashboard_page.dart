import 'package:material_ui/material_ui.dart';

import 'arithmetic_page.dart';
import 'area_of_circle_page.dart';
import 'simple_interest_page.dart';
import 'student_details_page.dart';

class DashboardPage extends StatefulWidget {
  const DashboardPage({super.key});

  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {
  int _selectedIndex = 0;
  int _navigationIndex = 0;
  bool _hasSelectedNavigation = false;

  final List<Widget> _pages = const [
    Center(child: Text('Dashboard', style: TextStyle(fontSize: 24))),
    ArithmeticPage(),
    AreaOfCirclePage(),
    SimpleInterestPage(),
    StudentDetailsPage(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Classwork 3'), centerTitle: true),
      body: SafeArea(
        child: IndexedStack(index: _selectedIndex, children: _pages),
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _navigationIndex,
        type: BottomNavigationBarType.fixed,
        onTap: (index) {
          setState(() {
            _navigationIndex = index;
            _hasSelectedNavigation = true;
            _selectedIndex = index + 1;
          });
        },
        selectedItemColor: _hasSelectedNavigation
            ? Theme.of(context).colorScheme.primary
            : Colors.grey,
        unselectedItemColor: Colors.grey,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.calculate_outlined),
            activeIcon: Icon(Icons.calculate),
            label: 'Arithmetic',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.circle_outlined),
            activeIcon: Icon(Icons.circle),
            label: 'Circle',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.percent_outlined),
            activeIcon: Icon(Icons.percent),
            label: 'Interest',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.people_outlined),
            activeIcon: Icon(Icons.people),
            label: 'Students',
          ),
        ],
      ),
    );
  }
}
