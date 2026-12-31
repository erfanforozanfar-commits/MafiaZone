import 'package:material_ui/material_ui.dart';
import '../../app/theme/mafia_zone_theme.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({
    super.key,
    required this.onOpenRooms,
    required this.onOpenStore,
    required this.onOpenRanking,
    required this.onOpenProfile,
  });

  final VoidCallback onOpenRooms;
  final VoidCallback onOpenStore;
  final VoidCallback onOpenRanking;
  final VoidCallback onOpenProfile;

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 22),
      children: [
        Row(
          children: [
            _RoundAction(icon: Icons.notifications_none, onTap: () => _notice(context)),
            const SizedBox(width: 8),
            _RoundAction(icon: Icons.card_giftcard, onTap: () => _notice(context)),
            const Spacer(),
            const Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: const [
                Text('MAFIA ZONE', style: TextStyle(fontSize: 23, fontWeight: FontWeight.w900, letterSpacing: 1.2)),
                Text('دنیای بازی مافیا', style: TextStyle(color: MafiaZoneTheme.muted, fontSize: 11)),
              ],
            ),
            const SizedBox(width: 12),
            InkWell(
              borderRadius: BorderRadius.circular(28),
              onTap: onOpenProfile,
              child: Container(
                padding: const EdgeInsets.all(3),
                decoration: BoxDecoration(shape: BoxShape.circle, border: Border.all(color: MafiaZoneTheme.red, width: 2)),
                child: const CircleAvatar(
                  radius: 21,
                  backgroundColor: MafiaZoneTheme.elevated,
                  child: Icon(Icons.person, color: Colors.white),
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 18),
        _HeroPanel(onTap: onOpenRooms),
        const SizedBox(height: 14),
        _WalletPanel(onOpenStore: onOpenStore, onOpenRanking: onOpenRanking),
        const SizedBox(height: 16),
        Row(
          children: [
            Expanded(child: _FeatureTile(icon: Icons.meeting_room_outlined, title: 'اتاق‌های بازی', subtitle: 'ورود به بازی آنلاین', onTap: onOpenRooms, prominent: true)),
            const SizedBox(width: 12),
            Expanded(child: _FeatureTile(icon: Icons.storefront_outlined, title: 'فروشگاه', subtitle: 'آیتم‌ها و امکانات', onTap: onOpenStore)),
          ],
        ),
        const SizedBox(height: 12),
        Row(
          children: [
            Expanded(child: _FeatureTile(icon: Icons.chat_bubble_outline, title: 'پیام‌رسان', subtitle: 'گفت‌وگو با دوستان', onTap: () => _notice(context))),
            const SizedBox(width: 12),
            Expanded(child: _FeatureTile(icon: Icons.person_outline, title: 'پروفایل', subtitle: 'اطلاعات حساب', onTap: onOpenProfile)),
          ],
        ),
        const SizedBox(height: 12),
        Row(
          children: [
            Expanded(child: _FeatureTile(icon: Icons.emoji_events_outlined, title: 'رتبه‌بندی', subtitle: 'برترین بازیکنان', onTap: onOpenRanking)),
            const SizedBox(width: 12),
            Expanded(child: _FeatureTile(icon: Icons.menu_book_outlined, title: 'راهنما', subtitle: 'قوانین و آموزش بازی', onTap: () => _notice(context))),
          ],
        ),
      ],
    );
  }

  static void _notice(BuildContext context) {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('این بخش در مرحله اتصال سرویس فعال می‌شود.')),
    );
  }
}

class _HeroPanel extends StatelessWidget {
  const _HeroPanel({required this.onTap});
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 190,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: MafiaZoneTheme.red.withValues(alpha: .65)),
        gradient: const LinearGradient(
          begin: Alignment.topRight,
          end: Alignment.bottomLeft,
          colors: [Color(0xFF451018), Color(0xFF1B0B0E), Color(0xFF101010)],
        ),
        boxShadow: [BoxShadow(color: MafiaZoneTheme.red.withValues(alpha: .13), blurRadius: 22, spreadRadius: 1)],
      ),
      child: Stack(
        children: [
          Positioned(left: -12, top: -25, child: Icon(Icons.diamond, size: 170, color: Colors.white.withValues(alpha: .035))),
          Positioned(right: 14, top: 16, child: Icon(Icons.nights_stay_outlined, size: 42, color: Colors.white.withValues(alpha: .22))),
          Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                const Text('شب، شهر را در سکوت فرو برده...', style: TextStyle(color: Colors.white70, fontSize: 12)),
                const SizedBox(height: 7),
                const Text('به دنیای مافیا\nخوش آمدی', style: TextStyle(fontSize: 25, height: 1.25, fontWeight: FontWeight.w900)),
                const SizedBox(height: 13),
                FilledButton.icon(
                  onPressed: onTap,
                  icon: const Icon(Icons.arrow_back_rounded, size: 18),
                  label: const Text('ورود به اتاق‌های بازی'),
                  style: FilledButton.styleFrom(backgroundColor: MafiaZoneTheme.red, foregroundColor: Colors.white),
                ),
              ],
            ),
          ),
          Positioned(left: 20, bottom: 20, child: Icon(Icons.local_police_outlined, size: 76, color: Colors.white.withValues(alpha: .12))),
        ],
      ),
    );
  }
}

class _WalletPanel extends StatelessWidget {
  const _WalletPanel({required this.onOpenStore, required this.onOpenRanking});
  final VoidCallback onOpenStore;
  final VoidCallback onOpenRanking;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 13),
      decoration: BoxDecoration(
        color: MafiaZoneTheme.surface,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: const Color(0xFF633039)),
      ),
      child: Row(
        children: [
          const Icon(Icons.monetization_on, color: Color(0xFFFFC45B), size: 30),
          const SizedBox(width: 9),
          Expanded(
            child: InkWell(
              onTap: onOpenStore,
              child: const Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text('موجودی سکه‌ها', style: TextStyle(color: MafiaZoneTheme.muted, fontSize: 11)),
                SizedBox(height: 3),
                Text('۰ سکه', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 17)),
              ]),
            ),
          ),
          IconButton.filled(
            onPressed: onOpenStore,
            icon: const Icon(Icons.add),
            style: IconButton.styleFrom(backgroundColor: MafiaZoneTheme.red, foregroundColor: Colors.white),
          ),
          Container(width: 1, height: 38, color: Colors.white24, margin: const EdgeInsets.symmetric(horizontal: 8)),
          IconButton(
            onPressed: onOpenRanking,
            icon: const Icon(Icons.emoji_events, color: Color(0xFFFFC45B), size: 28),
          ),
          const Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text('رتبه شما', style: TextStyle(color: MafiaZoneTheme.muted, fontSize: 11)),
            Text('—', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 17)),
          ]),
        ],
      ),
    );
  }
}

class _FeatureTile extends StatelessWidget {
  const _FeatureTile({required this.icon, required this.title, required this.subtitle, required this.onTap, this.prominent = false});
  final IconData icon;
  final String title;
  final String subtitle;
  final VoidCallback onTap;
  final bool prominent;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: MafiaZoneTheme.surface,
      borderRadius: BorderRadius.circular(18),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(18),
        child: Container(
          height: 116,
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(18),
            border: Border.all(color: prominent ? MafiaZoneTheme.red.withValues(alpha: .75) : const Color(0xFF383033)),
            gradient: const LinearGradient(begin: Alignment.topRight, end: Alignment.bottomLeft, colors: [Color(0xFF252020), MafiaZoneTheme.surface]),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Icon(icon, size: 28, color: MafiaZoneTheme.red),
              Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text(title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
                const SizedBox(height: 3),
                Text(subtitle, style: const TextStyle(color: MafiaZoneTheme.muted, fontSize: 10), maxLines: 1, overflow: TextOverflow.ellipsis),
              ]),
            ],
          ),
        ),
      ),
    );
  }
}

class _RoundAction extends StatelessWidget {
  const _RoundAction({required this.icon, required this.onTap});
  final IconData icon;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) => IconButton(
    onPressed: onTap,
    icon: Icon(icon, color: Colors.white),
    style: IconButton.styleFrom(backgroundColor: MafiaZoneTheme.surface, side: const BorderSide(color: Color(0xFF3B3032))),
  );
}
