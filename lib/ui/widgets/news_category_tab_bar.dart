import 'package:flutter/material.dart';

import '../../data/zaobao_menu_models.dart';

/// Horizontal news-style category tabs: red active label, grey inactive, rounded underline, full-width bottom rule, trailing 「更多」 icon.
class NewsCategoryTabBar extends StatelessWidget {
  const NewsCategoryTabBar({
    super.key,
    required this.tabs,
    required this.selectedIndex,
    required this.onTabSelected,
    this.onMorePressed,
  });

  final List<NavMenuItem> tabs;
  final int selectedIndex;
  final ValueChanged<int> onTabSelected;
  final VoidCallback? onMorePressed;

  static const Color _accentRed = Color(0xFF9B1F1F);
  static const Color _inactiveGrey = Color(0xFF8E8E8E);

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        SizedBox(
          height: 46,
          child: Row(
            children: [
              Expanded(
                child: ListView.separated(
                  scrollDirection: Axis.horizontal,
                  padding: const EdgeInsets.only(left: 8, right: 4),
                  physics: const BouncingScrollPhysics(),
                  itemCount: tabs.length,
                  separatorBuilder: (_, __) => const SizedBox(width: 4),
                  itemBuilder: (context, index) {
                    final selected = index == selectedIndex;
                    return _TabChip(
                      label: tabs[index].name,
                      selected: selected,
                      accent: _accentRed,
                      inactive: _inactiveGrey,
                      onTap: () => onTabSelected(index),
                    );
                  },
                ),
              ),
              IconButton(
                onPressed: onMorePressed,
                padding: const EdgeInsets.symmetric(horizontal: 8),
                constraints: const BoxConstraints(minWidth: 44, minHeight: 44),
                icon: Icon(
                  Icons.playlist_add,
                  color: _inactiveGrey.withValues(alpha: 0.95),
                  size: 26,
                ),
                tooltip: '更多',
              ),
            ],
          ),
        ),
        Container(height: 1.2, color: _accentRed),
      ],
    );
  }
}

class _TabChip extends StatelessWidget {
  const _TabChip({
    required this.label,
    required this.selected,
    required this.accent,
    required this.inactive,
    required this.onTap,
  });

  final String label;
  final bool selected;
  final Color accent;
  final Color inactive;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final textStyle = Theme.of(context).textTheme.titleSmall?.copyWith(
          fontWeight: selected ? FontWeight.w600 : FontWeight.w400,
          fontSize: 16,
          color: selected ? accent : inactive,
          letterSpacing: 0.2,
        );
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(4),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.end,
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(label, style: textStyle),
            const SizedBox(height: 6),
            AnimatedContainer(
              duration: const Duration(milliseconds: 180),
              curve: Curves.easeOutCubic,
              height: 3,
              width: selected ? 22 : 0,
              decoration: BoxDecoration(
                color: accent,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
