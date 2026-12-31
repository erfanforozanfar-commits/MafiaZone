import 'package:material_ui/material_ui.dart';
import '../../app/theme/mafia_zone_theme.dart';

class StoreScreen extends StatelessWidget {
  const StoreScreen({super.key});

  @override
  Widget build(BuildContext context) => ListView(
    padding: const EdgeInsets.all(20),
    children: [
      const Text('فروشگاه', style: TextStyle(fontSize: 25, fontWeight: FontWeight.w900)),
      const SizedBox(height: 6),
      const Text('آیتم‌های ظاهری و امکانات حساب', style: TextStyle(color: MafiaZoneTheme.muted)),
      const SizedBox(height: 20),
      const Card(
        child: ListTile(
          leading: Icon(Icons.monetization_on, color: Color(0xFFFFC45B)),
          title: Text('بسته‌های سکه'),
          subtitle: Text('پس از اتصال درگاه پرداخت فعال می‌شود.'),
          trailing: Icon(Icons.lock_outline),
        ),
      ),
      const Card(
        child: ListTile(
          leading: Icon(Icons.workspace_premium, color: MafiaZoneTheme.red),
          title: Text('قاب و نشان پروفایل'),
          subtitle: Text('شخصی‌سازی نمایه بازیکن'),
          trailing: Icon(Icons.chevron_left),
        ),
      ),
      const Card(
        child: ListTile(
          leading: Icon(Icons.face_retouching_natural, color: MafiaZoneTheme.red),
          title: Text('آواتارها'),
          subtitle: Text('انتخاب تصویر نمایه'),
          trailing: Icon(Icons.chevron_left),
        ),
      ),
    ],
  );
}
