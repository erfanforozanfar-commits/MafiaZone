import 'package:flutter/material.dart';

import '../../../core/widgets/mafia_bottom_navigation.dart';

class RankingsScreen extends StatelessWidget {
  const RankingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('رتبه بندی بازیکنان')),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: const [
              Icon(Icons.emoji_events_rounded, size: 58, color: Color(0xFFFFC857)),
              SizedBox(height: 16),
              Text(
                'جدول رتبه بندی',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.w800),
              ),
              SizedBox(height: 8),
              Text(
                'با فعال‌شدن داده‌های مسابقات، رتبه بازیکنان اینجا نمایش داده می‌شود.',
                textAlign: TextAlign.center,
                style: TextStyle(color: Colors.white60, height: 1.7),
              ),
            ],
          ),
        ),
      ),
      bottomNavigationBar: const MafiaBottomNavigation(currentIndex: 4),
    );
  }
}
