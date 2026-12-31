import 'package:material_ui/material_ui.dart';
import '../../app/theme/mafia_zone_theme.dart';

class RoomsScreen extends StatelessWidget {
  const RoomsScreen({super.key});

  void _showUnavailable(BuildContext context) {
    showDialog<void>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('اتصال به سرور'),
        content: const Text('ورود به بازی پس از راه‌اندازی و اتصال سرور بازی فعال می‌شود.'),
        actions: [TextButton(onPressed: () => Navigator.pop(context), child: const Text('متوجه شدم'))],
      ),
    );
  }

  @override
  Widget build(BuildContext context) => ListView(
    padding: const EdgeInsets.all(18),
    children: [
      const Text('اتاق‌های بازی', style: TextStyle(fontSize: 25, fontWeight: FontWeight.w900)),
      const SizedBox(height: 5),
      const Text('اتاق مناسب خودت را انتخاب کن', style: TextStyle(color: MafiaZoneTheme.muted)),
      const SizedBox(height: 18),
      Row(children: [
        Expanded(child: _ModeCard(title: 'اتاق عمومی', subtitle: 'بازی با بازیکنان آنلاین', icon: Icons.public, onTap: () => _showUnavailable(context))),
        const SizedBox(width: 12),
        Expanded(child: _ModeCard(title: 'اتاق خصوصی', subtitle: 'بازی با دوستان', icon: Icons.lock_outline, onTap: () => _showUnavailable(context))),
      ]),
      const SizedBox(height: 22),
      const Text('اتاق‌های پیشنهادی', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 17)),
      const SizedBox(height: 10),
      _RoomTile(name: 'شب‌های سرخ', mode: 'کلاسیک', players: '۰ / ۲۰', onTap: () => _showUnavailable(context)),
      _RoomTile(name: 'شهر خاموش', mode: 'شهروند و مافیا', players: '۰ / ۲۰', onTap: () => _showUnavailable(context)),
      _RoomTile(name: 'میز دوستان', mode: 'خصوصی', players: 'دعوتی', onTap: () => _showUnavailable(context)),
      const SizedBox(height: 10),
      const Text('توجه: این فهرست فعلاً نمونه رابط کاربری است و اطلاعات زنده از سرور دریافت نمی‌کند.', style: TextStyle(color: MafiaZoneTheme.muted, fontSize: 11)),
    ],
  );
}

class _ModeCard extends StatelessWidget {
  const _ModeCard({required this.title, required this.subtitle, required this.icon, required this.onTap});
  final String title, subtitle;
  final IconData icon;
  final VoidCallback onTap;
  @override
  Widget build(BuildContext context) => Material(
    color: MafiaZoneTheme.surface,
    borderRadius: BorderRadius.circular(18),
    child: InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(18),
      child: Container(
        height: 128,
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(borderRadius: BorderRadius.circular(18), border: Border.all(color: MafiaZoneTheme.red.withValues(alpha: .45))),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
          Icon(icon, color: MafiaZoneTheme.red, size: 28),
          Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
          Text(subtitle, style: const TextStyle(color: MafiaZoneTheme.muted, fontSize: 10)),
        ]),
      ),
    ),
  );
}

class _RoomTile extends StatelessWidget {
  const _RoomTile({required this.name, required this.mode, required this.players, required this.onTap});
  final String name, mode, players;
  final VoidCallback onTap;
  @override
  Widget build(BuildContext context) => Card(
    child: ListTile(
      leading: const CircleAvatar(backgroundColor: MafiaZoneTheme.elevated, child: Icon(Icons.meeting_room_outlined, color: MafiaZoneTheme.red)),
      title: Text(name, style: const TextStyle(fontWeight: FontWeight.bold)),
      subtitle: Text('$mode  •  $players', style: const TextStyle(color: MafiaZoneTheme.muted, fontSize: 11)),
      trailing: IconButton(onPressed: onTap, icon: const Icon(Icons.arrow_forward_ios, size: 16, color: MafiaZoneTheme.red)),
    ),
  );
}
