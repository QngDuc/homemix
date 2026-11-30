import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../core/widgets/home_mix_design.dart';
import 'theme/app_colors.dart';

class HomeShell extends StatelessWidget {
  const HomeShell({required this.navigationShell, super.key});

  final StatefulNavigationShell navigationShell;

  static const _destinations = <_NavDestination>[
    _NavDestination('Trang chủ', Icons.home_outlined, 0, 'home'),
    _NavDestination('Nguyên liệu', Icons.inventory_2_outlined, 1, 'pantry'),
    _NavDestination('Pha ngay', Icons.local_bar_outlined, 2, 'mix'),
    _NavDestination('Học pha chế', Icons.menu_book_outlined, 3, 'learning'),
    _NavDestination('Nhật ký', Icons.fact_check_outlined, 5, 'journal'),
  ];

  @override
  Widget build(BuildContext context) {
    final location = GoRouterState.of(context).uri.path;
    final useDesign = switch (location) {
      '/discover' || '/pantry' || '/mix-now' || '/learning' => true,
      _ => false,
    };
    final hideNavigation =
        location.startsWith('/discover/recipe/') ||
        location.startsWith('/mix-now/recipe/') ||
        location.startsWith('/learning/course/');

    return Scaffold(
      backgroundColor: useDesign ? AppColors.white : null,
      body: navigationShell,
      bottomNavigationBar: hideNavigation
          ? null
          : SafeArea(
              top: false,
              child: Container(
                height: useDesign ? 64 : 68,
                decoration: const BoxDecoration(
                  color: AppColors.white,
                  border: Border(top: BorderSide(color: AppColors.border)),
                ),
                padding: EdgeInsets.symmetric(horizontal: useDesign ? 12 : 0),
                child: Center(
                  child: ConstrainedBox(
                    constraints: BoxConstraints(
                      maxWidth: useDesign ? 345 : double.infinity,
                    ),
                    child: Row(
                      children: [
                        for (
                          var index = 0;
                          index < _destinations.length;
                          index++
                        )
                          Expanded(
                            child: _NavigationItem(
                              useDesign: useDesign,
                              destination: _destinations[index],
                              selected:
                                  navigationShell.currentIndex ==
                                  _destinations[index].branchIndex,
                              onTap: () => navigationShell.goBranch(
                                _destinations[index].branchIndex,
                                initialLocation:
                                    _destinations[index].branchIndex ==
                                    navigationShell.currentIndex,
                              ),
                            ),
                          ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
    );
  }
}

class _NavDestination {
  const _NavDestination(
    this.label,
    this.icon,
    this.branchIndex,
    this.assetName,
  );

  final String label;
  final IconData icon;
  final int branchIndex;
  final String assetName;
}

class _NavigationItem extends StatelessWidget {
  const _NavigationItem({
    required this.destination,
    required this.useDesign,
    required this.selected,
    required this.onTap,
  });

  final _NavDestination destination;
  final bool selected;
  final bool useDesign;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final color = useDesign
        ? (selected ? AppColors.rose : AppColors.designMuted)
        : (selected ? AppColors.coral : AppColors.muted);
    final active = selected && destination.branchIndex != 5 ? '_active' : '';
    return Semantics(
      selected: selected,
      button: true,
      label: destination.label,
      child: InkWell(
        onTap: onTap,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            if (useDesign)
              HomeMixAssetIcon('nav_${destination.assetName}$active')
            else
              Icon(destination.icon, color: color, size: 22),
            const SizedBox(height: 4),
            Text(
              destination.label,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                color: color,
                fontFamily: useDesign ? HomeMixTypography.fontFamily : null,
                fontSize: useDesign ? 10 : 9.5,
                fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
