import 'package:material_ui/material_ui.dart';
import '../../app/theme/mafia_zone_theme.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        const SizedBox(height: 12),
        const Text('MAFIA ZONE',
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 25, fontWeight: FontWeight.w900, letterSpacing: 2)),
        const SizedBox(height: 6),
        const Text('دنیای بازی مافیا', textAlign: TextAlign.center,
            style: TextStyle(color: MafiaZoneTheme.muted)),
        const SizedBox(height: 28),
        Card(
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('آماده‌ای وارد بازی شوی؟',
                    style: TextStyle(fontSize: 19, fontWeight: FontWeight.bold)),
                const SizedBox(height: 8),
                const Text('اتاق موردنظر را انتخاب کن و به بازیکنان بپیوند.',
                    style: TextStyle(color: MafiaZoneTheme.muted)),
                const SizedBox(height: 18),
                FilledButton.icon(
                  onPressed: () {},
                  icon: const Icon(Icons.meeting_room_outlined),
                  label: const Text('مشاهده اتاق‌ها'),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 18),
        const _HomeTile(icon: Icons.emoji_events_outlined, title: 'رتبه‌بندی',
            subtitle: 'مشاهده جدول بازیکنان'),
        const _HomeTile(icon: Icons.storefront_outlined, title: 'فروشگاه',
            subtitle: 'قاب‌ها و آیتم‌های پروفایل'),
        const _HomeTile(icon: Icons.card_giftcard_outlined, title: 'دعوت دوستان',
            subtitle: 'دعوت از دوستان به Mafia Zone'),
      ],
    );
  }
}

class _HomeTile extends StatelessWidget {
  const _HomeTile({required this.icon, required this.title, required this.subtitle});
  final IconData icon;
  final String title;
  final String subtitle;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: ListTile(
        leading: Icon(icon, color: MafiaZoneTheme.red),
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
        subtitle: Text(subtitle, style: const TextStyle(color: MafiaZoneTheme.muted)),
        trailing: const Icon(Icons.chevron_left),
      ),
    );
  }
}
