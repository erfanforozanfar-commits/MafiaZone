import 'package:material_ui/material_ui.dart';

class MessagesScreen extends StatelessWidget {
  const MessagesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: Column(mainAxisSize: MainAxisSize.min, children: [
        Icon(Icons.chat_bubble_outline, size: 48),
        SizedBox(height: 12),
        Text('پیام‌ها'),
        SizedBox(height: 6),
        Text('گفت‌وگوها پس از اتصال سرویس پیام‌رسان فعال می‌شوند.'),
      ]),
    );
  }
}
