import 'package:material_ui/material_ui.dart';
import '../../app/theme/mafia_zone_theme.dart';

class RankingScreen extends StatelessWidget {
  const RankingScreen({super.key});

  @override
  Widget build(BuildContext context) => ListView(
    padding: const EdgeInsets.all(20),
    children: const [
      Text('رتبه‌بندی بازیکنان', style: TextStyle(fontSize: 25, fontWeight: FontWeight.w900)),
      SizedBox(height: 6),
      Text('جدول رتبه‌ها پس از اتصال سرویس بازی نمایش داده می‌شود.', style: TextStyle(color: MafiaZoneTheme.muted)),
      SizedBox(height: 22),
      Card(child: ListTile(leading: Icon(Icons.emoji_events, color: Color(0xFFFFC45B)), title: Text('جدول برترین‌ها'), subtitle: Text('داده‌ای هنوز دریافت نشده است.'))),
    ],
  );
}
