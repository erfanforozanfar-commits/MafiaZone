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
      const Card(child: ListTile(leading: const Icon(Icons.monetization_on, color: Color(0xFFFFC45B)), title: const Text('بسته‌های سکه'), subtitle: const Text('پس از اتصال درگاه پرداخت فعال می‌شود.'), trailing: const Icon(Icons.lock_outline))),
      Card(child: ListTile(leading: const Icon(Icons.workspace_premium, color: MafiaZoneTheme.red), title: const Text('قاب و نشان پروفایل'), subtitle: const Text('شخصی‌سازی نمایه بازیکن'), trailing: const Icon(Icons.chevron_left))),
      Card(child: ListTile(leading: const Icon(Icons.face_retouching_natural, color: MafiaZoneTheme.red), title: const Text('آواتارها'), subtitle: const Text('انتخاب تصویر نمایه'), trailing: const Icon(Icons.chevron_left))),
    ],
  );
}
