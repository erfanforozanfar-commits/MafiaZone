import 'package:material_ui/material_ui.dart';
import '../../app/theme/mafia_zone_theme.dart';

class MessagesScreen extends StatelessWidget {
  const MessagesScreen({super.key});

  @override
  Widget build(BuildContext context) => ListView(
    padding: const EdgeInsets.all(18),
    children: [
      const Text('پیام‌رسان', style: TextStyle(fontSize: 25, fontWeight: FontWeight.w900)),
      const SizedBox(height: 5),
      const Text('گفت‌وگوها و اعلان‌های تو', style: TextStyle(color: MafiaZoneTheme.muted)),
      const SizedBox(height: 20),
      Container(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 30),
        decoration: BoxDecoration(color: MafiaZoneTheme.surface, borderRadius: BorderRadius.circular(20), border: Border.all(color: const Color(0xFF383033))),
        child: const Column(children: [
          Icon(Icons.forum_outlined, size: 48, color: MafiaZoneTheme.red),
          SizedBox(height: 12),
          Text('هنوز گفت‌وگویی نداری', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
          SizedBox(height: 7),
          Text('پس از اتصال سرویس پیام‌رسان، گفت‌وگوهای دوستان و اعلان‌های بازی در این بخش نمایش داده می‌شوند.', textAlign: TextAlign.center, style: TextStyle(color: MafiaZoneTheme.muted, height: 1.5)),
        ]),
      ),
      const SizedBox(height: 14),
      const Card(child: ListTile(leading: Icon(Icons.notifications_none, color: MafiaZoneTheme.red), title: Text('اعلان‌ها'), subtitle: Text('اعلان جدیدی وجود ندارد.'))),
    ],
  );
}
