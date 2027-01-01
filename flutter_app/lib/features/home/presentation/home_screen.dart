import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../core/theme/app_theme.dart';
import '../../../core/widgets/mafia_bottom_navigation.dart';
import '../../../core/widgets/mafia_ui_components.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: CustomScrollView(
          physics: const BouncingScrollPhysics(),
          slivers: [
            SliverPadding(
              padding: const EdgeInsets.fromLTRB(18, 14, 18, 28),
              sliver: SliverList(
                delegate: SliverChildListDelegate([
                  const _HomeHeader(),
                  const SizedBox(height: 22),
                  _MainGameBanner(onTap: () => context.go('/rooms')),
                  const SizedBox(height: 28),
                  const MafiaSectionHeader(title: 'ورود به دنیای بازی', subtitle: 'مسیر موردنظرت را انتخاب کن'),
                  const SizedBox(height: 14),
                  _GameModeTile(
                    icon: Icons.meeting_room_rounded,
                    title: 'اتاق‌های بازی',
                    subtitle: 'ساخت اتاق یا ورود به لابی',
                    accent: AppTheme.accent,
                    onTap: () => context.go('/rooms'),
                  ),
                  const SizedBox(height: 10),
                  _GameModeTile(
                    icon: Icons.people_alt_rounded,
                    title: 'دوستان و گروه‌ها',
                    subtitle: 'مدیریت ارتباطات بازیکنان',
                    accent: const Color(0xFF78A9C8),
                    onTap: () => context.go('/social'),
                  ),
                  const SizedBox(height: 10),
                  _GameModeTile(
                    icon: Icons.shuffle_rounded,
                    title: 'بازی تصادفی',
                    subtitle: 'پیداکردن مسابقه و جعبه‌های جایزه روزانه',
                    accent: AppTheme.accent,
                    onTap: () => context.go('/random-game'),
                  ),
                  const SizedBox(height: 10),
                  _GameModeTile(
                    icon: Icons.groups_rounded,
                    title: 'گروه‌ها',
                    subtitle: 'درخواست ساخت و قوانین مدیریت گروه',
                    accent: const Color(0xFF78A9C8),
                    onTap: () => context.go('/groups'),
                  ),
                  const SizedBox(height: 10),
                  _GameModeTile(
                    icon: Icons.tune_rounded,
                    title: 'تنظیمات بازی و گردانندگی',
                    subtitle: 'سناریوی جوکر و اختیارات گرداننده‌ها',
                    accent: const Color(0xFFB88C72),
                    onTap: () => context.go('/game-settings'),
                  ),
                  const SizedBox(height: 10),
                  _GameModeTile(
                    icon: Icons.confirmation_number_outlined,
                    title: 'کدهای رفرال',
                    subtitle: 'کد دائمی بازیکن و کد شناسایی گروه',
                    accent: AppTheme.accent,
                    onTap: () => context.go('/referrals'),
                  ),
                  const SizedBox(height: 10),
                  _GameModeTile(icon: Icons.storefront_rounded, title: 'فروشگاه و کیف پول', subtitle: 'آیتم‌ها و موجودی نمایشی', accent: AppTheme.accent, onTap: () => context.go('/store')),
                  const SizedBox(height: 10),
                  _GameModeTile(icon: Icons.chat_bubble_outline_rounded, title: 'پیام‌ها', subtitle: 'گفت‌وگوی آزمایشی', accent: const Color(0xFF78A9C8), onTap: () => context.go('/messages')),
                  const SizedBox(height: 10),
                  _GameModeTile(icon: Icons.style_rounded, title: 'انتخاب نقش و مسابقه', subtitle: 'مشاهده محیط مسابقه آزمایشی', accent: const Color(0xFFB88C72), onTap: () => context.go('/roles')),
                  const SizedBox(height: 26),
                  const MafiaSectionHeader(title: 'راهنمای سریع', subtitle: 'قبل از شروع بازی'),
                  const SizedBox(height: 14),
                  const _TipCard(),
                ]),
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: const MafiaBottomNavigation(currentIndex: 0),
    );
  }
}

class _HomeHeader extends StatelessWidget {
  const _HomeHeader();

  @override
  Widget build(BuildContext context) {
    return Row(
      textDirection: Directionality.of(context),
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 7),
          decoration: BoxDecoration(
            color: const Color(0xE817171B),
            borderRadius: BorderRadius.circular(15),
            border: Border.all(
              color: AppTheme.accent.withValues(alpha: .72),
              width: 1.1,
            ),
            boxShadow: [
              BoxShadow(
                color: AppTheme.accent.withValues(alpha: .12),
                blurRadius: 12,
                spreadRadius: 1,
              ),
            ],
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 36,
                height: 36,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: const Color(0xFF29232A),
                  border: Border.all(
                    color: AppTheme.accent.withValues(alpha: .85),
                    width: 1.4,
                  ),
                ),
                child: const Icon(
                  Icons.person_rounded,
                  color: AppTheme.accent,
                  size: 21,
                ),
              ),
              const SizedBox(width: 8),
              const Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'بازیکن مافیا',
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w800,
                      color: AppTheme.text,
                    ),
                  ),
                  SizedBox(height: 3),
                  Text(
                    'UID: 000000',
                    style: TextStyle(
                      fontSize: 9,
                      letterSpacing: .35,
                      color: AppTheme.muted,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
        Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
              decoration: BoxDecoration(
                color: const Color(0xE817171B),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(
                  color: AppTheme.accent.withValues(alpha: .62),
                  width: 1,
                ),
                boxShadow: [
                  BoxShadow(
                    color: AppTheme.accent.withValues(alpha: .10),
                    blurRadius: 9,
                  ),
                ],
              ),
              child: const Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(Icons.monetization_on_rounded, color: Color(0xFFFFC857), size: 17),
                  SizedBox(width: 5),
                  Text(
                    '۰',
                    style: TextStyle(
                      color: AppTheme.text,
                      fontSize: 12,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  SizedBox(width: 3),
                  Text(
                    'سکه',
                    style: TextStyle(color: AppTheme.muted, fontSize: 9),
                  ),
                  SizedBox(width: 4),
                  Icon(Icons.add_rounded, color: AppTheme.accent, size: 14),
                ],
              ),
            ),
            const SizedBox(width: 7),
            IconButton(
              tooltip: 'اعلان‌ها',
              onPressed: () {},
              visualDensity: VisualDensity.compact,
              style: IconButton.styleFrom(
                backgroundColor: AppTheme.surface,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                  side: BorderSide(
                    color: AppTheme.accent.withValues(alpha: .28),
                  ),
                ),
              ),
              icon: const Icon(
                Icons.notifications_none_rounded,
                color: AppTheme.text,
                size: 21,
              ),
            ),
          ],
        ),
      ],
    );
  }
}

class _MainGameBanner extends StatelessWidget {
  const _MainGameBanner({required this.onTap});

  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.fromLTRB(20, 22, 20, 20),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(25),
        border: Border.all(color: const Color(0xFF79603B).withValues(alpha: .7)),
        gradient: const LinearGradient(
          begin: Alignment.topRight,
          end: Alignment.bottomLeft,
          colors: [Color(0xFF44352B), Color(0xFF27232A), Color(0xFF191B24)],
        ),
      ),
      child: Stack(
        children: [
          Positioned(
            left: -8,
            top: 0,
            child: Icon(Icons.nights_stay_rounded, size: 116, color: Colors.white.withValues(alpha: .045)),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                decoration: BoxDecoration(
                  color: AppTheme.accent.withValues(alpha: .13),
                  borderRadius: BorderRadius.circular(30),
                ),
                child: const Text('MAFIA ONLINE', style: TextStyle(color: AppTheme.accent, fontSize: 10, letterSpacing: 1.4, fontWeight: FontWeight.w800)),
              ),
              const SizedBox(height: 15),
              const Text('شهر در سکوت است...', style: TextStyle(fontSize: 23, height: 1.5, fontWeight: FontWeight.w900)),
              const SizedBox(height: 5),
              const Text('نقش خودت را پیدا کن و وارد بازی شو', style: TextStyle(color: Color(0xFFC4BDB3), fontSize: 12, height: 1.8)),
              const SizedBox(height: 20),
              SizedBox(
                width: double.infinity,
                child: FilledButton.icon(
                  onPressed: onTap,
                  icon: const Icon(Icons.play_arrow_rounded),
                  label: const Padding(
                    padding: EdgeInsets.symmetric(vertical: 12),
                    child: Text('شروع بازی', style: TextStyle(fontWeight: FontWeight.bold)),
                  ),
                  style: FilledButton.styleFrom(
                    backgroundColor: AppTheme.accent,
                    foregroundColor: const Color(0xFF211A12),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _GameModeTile extends StatelessWidget {
  const _GameModeTile({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.accent,
    required this.onTap,
  });

  final IconData icon;
  final String title;
  final String subtitle;
  final Color accent;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return MafiaCard(
      onTap: onTap,
      padding: const EdgeInsets.all(15),
      child: Row(
        children: [
          Container(
            width: 45,
            height: 45,
            decoration: BoxDecoration(
              color: accent.withValues(alpha: .13),
              borderRadius: BorderRadius.circular(14),
            ),
            child: Icon(icon, color: accent, size: 24),
          ),
          const SizedBox(width: 13),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 14)),
                const SizedBox(height: 4),
                Text(subtitle, style: const TextStyle(color: AppTheme.muted, fontSize: 11)),
              ],
            ),
          ),
          const Icon(Icons.chevron_left_rounded, color: AppTheme.muted),
        ],
      ),
    );
  }
}

class _TipCard extends StatelessWidget {
  const _TipCard();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: const Color(0xFF20232D),
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: const Color(0xFF343744)),
      ),
      child: const Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(Icons.lightbulb_outline_rounded, color: AppTheme.accent, size: 24),
          SizedBox(width: 12),
          Expanded(
            child: Text(
              'در هر مسابقه، به صحبت‌ها و رأی بازیکنان دقت کن. همکاری تیمی و استدلال درست، کلید پیروزی است.',
              style: TextStyle(color: Color(0xFFC5C7CE), fontSize: 12, height: 1.9),
            ),
          ),
        ],
      ),
    );
  }
}
