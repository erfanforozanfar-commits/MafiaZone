import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

/// Five-tab, red-and-black glass navigation for Mafia Zone.
class MafiaBottomNavigation extends StatelessWidget {
  const MafiaBottomNavigation({super.key, required this.currentIndex});

  final int currentIndex;

  static const _locations = <String>[
    '/',
    '/store',
    '/messages',
    '/profile',
    '/rankings',
  ];

  static const _items = <_NavigationItem>[
    _NavigationItem(Icons.home_rounded, 'خانه'),
    _NavigationItem(Icons.shopping_cart_rounded, 'فروشگاه'),
    _NavigationItem(Icons.forum_rounded, 'پیام رسان'),
    _NavigationItem(Icons.person_rounded, 'پروفایل'),
    _NavigationItem(Icons.emoji_events_rounded, 'رتبه بندی'),
  ];

  @override
  Widget build(BuildContext context) {
    final route = GoRouterState.of(context).uri.path;
    final routeIndex = _locations.indexOf(route);
    final selected = routeIndex >= 0 ? routeIndex : currentIndex;

    return SafeArea(
      top: false,
      minimum: const EdgeInsets.fromLTRB(9, 0, 9, 8),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(27),
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 18, sigmaY: 18),
          child: Container(
            height: 78,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  const Color(0xFF242126).withValues(alpha: .94),
                  const Color(0xFF09090C).withValues(alpha: .98),
                ],
              ),
              borderRadius: BorderRadius.circular(27),
              border: Border.all(
                color: const Color(0xFFFF343D).withValues(alpha: .78),
                width: 1.15,
              ),
              boxShadow: [
                BoxShadow(
                  color: const Color(0xFFFF1524).withValues(alpha: .22),
                  blurRadius: 22,
                  spreadRadius: 1,
                  offset: const Offset(0, 5),
                ),
                const BoxShadow(
                  color: Colors.black87,
                  blurRadius: 15,
                  offset: Offset(0, 7),
                ),
              ],
            ),
            child: Row(
              children: List.generate(_items.length, (index) {
                final isSelected = selected == index;
                final item = _items[index];
                return Expanded(
                  child: Semantics(
                    button: true,
                    selected: isSelected,
                    label: item.label,
                    child: InkWell(
                      onTap: () {
                        if (!isSelected) context.go(_locations[index]);
                      },
                      splashColor: const Color(0xFFFF2635).withValues(alpha: .14),
                      highlightColor: Colors.transparent,
                      child: Stack(
                        alignment: Alignment.center,
                        children: [
                          if (isSelected)
                            Positioned(
                              bottom: 5,
                              left: 13,
                              right: 13,
                              child: Container(
                                height: 3,
                                decoration: BoxDecoration(
                                  color: const Color(0xFFFF2635),
                                  borderRadius: BorderRadius.circular(9),
                                  boxShadow: [
                                    BoxShadow(
                                      color: const Color(0xFFFF1728).withValues(alpha: .9),
                                      blurRadius: 11,
                                      spreadRadius: 1,
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(
                                item.icon,
                                size: 25,
                                color: isSelected
                                    ? const Color(0xFFFF3945)
                                    : const Color(0xFFD0D0D5),
                                shadows: isSelected
                                    ? const [
                                        Shadow(
                                          color: Color(0xFFFF1728),
                                          blurRadius: 13,
                                        ),
                                      ]
                                    : null,
                              ),
                              const SizedBox(height: 5),
                              Text(
                                item.label,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: TextStyle(
                                  color: isSelected
                                      ? const Color(0xFFFF5962)
                                      : const Color(0xFFC4C3C8),
                                  fontSize: 10.5,
                                  fontWeight: isSelected
                                      ? FontWeight.w800
                                      : FontWeight.w600,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              }),
            ),
          ),
        ),
      ),
    );
  }
}

class _NavigationItem {
  const _NavigationItem(this.icon, this.label);

  final IconData icon;
  final String label;
}
