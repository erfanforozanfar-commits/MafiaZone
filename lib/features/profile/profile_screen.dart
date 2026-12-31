import 'package:material_ui/material_ui.dart';
import '../../app/theme/mafia_zone_theme.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        const SizedBox(height: 16),
        const CircleAvatar(
          radius: 42,
          backgroundColor: MafiaZoneTheme.elevated,
          child: Icon(Icons.person_outline, size: 42, color: MafiaZoneTheme.muted),
        ),
        const SizedBox(height: 12),
        const Text('پروفایل بازیکن', textAlign: TextAlign.center,
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
        const SizedBox(height: 22),
        const Card(child: ListTile(title: Text('نام کاربری'), subtitle: Text('هنوز ثبت نشده'))),
        const Card(child: ListTile(title: Text('شناسه بازیکن'), subtitle: Text('پس از ثبت‌نام ایجاد می‌شود'))),
        const Card(child: ListTile(
          leading: Icon(Icons.account_balance_wallet_outlined),
          title: Text('موجودی کیف پول'),
          subtitle: Text('۰ سکه'),
        )),
      ],
    );
  }
}
