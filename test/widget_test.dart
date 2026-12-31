import 'package:flutter_test/flutter_test.dart';
import 'package:mafia_zone/app/mafia_zone_app.dart';

void main() {
  testWidgets('Mafia Zone opens its home shell', (tester) async {
    await tester.pumpWidget(const MafiaZoneApp());
    expect(find.text('MAFIA ZONE'), findsOneWidget);
    expect(find.text('اتاق‌ها'), findsOneWidget);
    expect(find.text('پیام‌ها'), findsOneWidget);
  });
}
