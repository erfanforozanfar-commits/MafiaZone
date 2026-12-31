import 'package:material_ui/material_ui.dart';

class RoomsScreen extends StatelessWidget {
  const RoomsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: Column(mainAxisSize: MainAxisSize.min, children: [
        Icon(Icons.meeting_room_outlined, size: 48),
        SizedBox(height: 12),
        Text('اتاق‌های بازی'),
        SizedBox(height: 6),
        Text('اتصال به سرویس واقعی اتاق‌ها در مرحله بعد اضافه می‌شود.',
            textAlign: TextAlign.center),
      ]),
    );
  }
}
