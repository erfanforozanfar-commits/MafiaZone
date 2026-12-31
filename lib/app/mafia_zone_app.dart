import 'package:material_ui/material_ui.dart';
import '../features/shell/main_shell.dart';
import 'theme/mafia_zone_theme.dart';

class MafiaZoneApp extends StatelessWidget {
  const MafiaZoneApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Mafia Zone',
      debugShowCheckedModeBanner: false,
      theme: MafiaZoneTheme.dark,
      home: const MainShell(),
    );
  }
}
