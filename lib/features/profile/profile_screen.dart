import 'package:material_ui/material_ui.dart';
import '../../app/theme/mafia_zone_theme.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  void _info(BuildContext context, String title) {
    showDialog<void>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(title),
        content: const Text('این قابلیت پس از راه‌اندازی ثبت‌نام و اتصال حساب کاربری فعال می‌شود.'),
        actions: [TextButton(onPressed: () => Navigator.pop(context), child: const Text('بستن'))],
      ),
    );
  }

  @override
  Widget build(BuildContext context) => ListView(
    padding: const EdgeInsets.all(20),
    children: [
      const SizedBox(height: 12),
      Center(
        child: Stack(children: [
          const CircleAvatar(radius: 48, backgroundColor: MafiaZoneTheme.elevated, child: Icon(Icons.person_outline, size: 48, color: MafiaZoneTheme.muted)),
          Positioned(bottom: 0, right: 0, child: IconButton.filled(onPressed: () => _info(context, 'تصویر پروفایل'), icon: const Icon(Icons.edit, size: 16), style: IconButton.styleFrom(backgroundColor: MafiaZoneTheme.red, minimumSize: const Size(32, 32)))),
        ]),
      ),
      const SizedBox(height: 12),
      const Text('پروفایل بازیکن', textAlign: TextAlign.center, style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
      const SizedBox(height: 5),
      const Text('برای تکمیل حساب، ابتدا ثبت‌نام کن', textAlign: TextAlign.center, style: TextStyle(color: MafiaZoneTheme.muted, fontSize: 11)),
      const SizedBox(height: 22),
      Card(child: ListTile(leading: const Icon(Icons.badge_outlined, color: MafiaZoneTheme.red), title: const Text('نام کاربری'), subtitle: const Text('هنوز ثبت نشده'), trailing: IconButton(onPressed: () => _info(context, 'ویرایش نام کاربری'), icon: const Icon(Icons.edit_outlined)))),
      const Card(child: ListTile(leading: Icon(Icons.fingerprint, color: MafiaZoneTheme.red), title: Text('شناسه بازیکن'), subtitle: Text('پس از ثبت‌نام ایجاد می‌شود'))),
      const Card(child: ListTile(leading: Icon(Icons.account_balance_wallet_outlined, color: MafiaZoneTheme.red), title: Text('موجودی کیف پول'), subtitle: Text('۰ سکه'))),
      Card(child: ListTile(leading: const Icon(Icons.history, color: MafiaZoneTheme.red), title: const Text('تاریخچه بازی‌ها'), trailing: const Icon(Icons.chevron_left), onTap: () => _info(context, 'تاریخچه بازی‌ها'))),
      Card(child: ListTile(leading: const Icon(Icons.settings_outlined, color: MafiaZoneTheme.red), title: const Text('تنظیمات حساب'), trailing: const Icon(Icons.chevron_left), onTap: () => _info(context, 'تنظیمات حساب'))),
    ],
  );
}
