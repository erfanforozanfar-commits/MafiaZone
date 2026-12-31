import 'package:material_ui/material_ui.dart';
import '../home/home_screen.dart';
import '../rooms/rooms_screen.dart';
import '../messages/messages_screen.dart';
import '../profile/profile_screen.dart';
import '../store/store_screen.dart';
import '../ranking/ranking_screen.dart';

class MainShell extends StatefulWidget {
  const MainShell({super.key});

  @override
  State<MainShell> createState() => _MainShellState();
}

class _MainShellState extends State<MainShell> {
  int _index = 2;

  void _open(int index) => setState(() => _index = index);

  @override
  Widget build(BuildContext context) {
    final screens = <Widget>[
      const StoreScreen(),
      const MessagesScreen(),
      HomeScreen(
        onOpenRooms: () => _open(5),
        onOpenStore: () => _open(0),
        onOpenRanking: () => _open(3),
        onOpenProfile: () => _open(4),
      ),
      const RankingScreen(),
      const ProfileScreen(),
      const RoomsScreen(),
    ];
    const labels = ['فروشگاه', 'پیام‌ها', 'خانه', 'رتبه‌بندی', 'پروفایل'];
    const icons = [
      Icons.storefront_outlined,
      Icons.chat_bubble_outline,
      Icons.home_outlined,
      Icons.emoji_events_outlined,
      Icons.person_outline,
    ];
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        body: SafeArea(child: IndexedStack(index: _index, children: screens)),
        bottomNavigationBar: NavigationBar(
          selectedIndex: _index == 5 ? 2 : _index,
          onDestinationSelected: _open,
          destinations: List.generate(
            labels.length,
            (i) => NavigationDestination(icon: Icon(icons[i]), label: labels[i]),
          ),
        ),
      ),
    );
  }
}
