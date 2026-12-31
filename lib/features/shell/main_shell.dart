import 'package:material_ui/material_ui.dart';
import '../home/home_screen.dart';
import '../rooms/rooms_screen.dart';
import '../messages/messages_screen.dart';
import '../profile/profile_screen.dart';

class MainShell extends StatefulWidget {
  const MainShell({super.key});

  @override
  State<MainShell> createState() => _MainShellState();
}

class _MainShellState extends State<MainShell> {
  int _index = 0;

  static const _screens = <Widget>[
    HomeScreen(),
    RoomsScreen(),
    MessagesScreen(),
    ProfileScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    const labels = ['خانه', 'اتاق‌ها', 'پیام‌ها', 'پروفایل'];
    const icons = [
      Icons.home_outlined,
      Icons.meeting_room_outlined,
      Icons.chat_bubble_outline,
      Icons.person_outline,
    ];
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        body: SafeArea(
          child: IndexedStack(index: _index, children: _screens),
        ),
        bottomNavigationBar: NavigationBar(
          selectedIndex: _index,
          onDestinationSelected: (value) => setState(() => _index = value),
          destinations: List.generate(
            labels.length,
            (i) => NavigationDestination(
              icon: Icon(icons[i]),
              label: labels[i],
            ),
          ),
        ),
      ),
    );
  }
}
