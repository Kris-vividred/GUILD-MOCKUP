import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../theme/fs_tokens.dart';

/// FS 탭 — Figma `tab (2165:7681)` · `tabCombination (2165:7664)` · `sort (2165:7737)`.
/// Jade 구현 (토비 작업 인계, 정식 Code & API). 변수명은 디자인 콘솔 그대로.

// ─────────────────────────────────────────────
// FsTab — mode(default|dark) · size(top 60|normal 48) · state(sel|nor|default) · tabText
//   밑줄: sel 2px(contents/primary) · nor 1px(border/primary) · default 없음
// ─────────────────────────────────────────────
enum FsTabMode { default_, dark }

/// 디자인 콘솔 size — top 60 · normal 48
enum FsTabSize { top, normal }

enum FsTabState { sel, nor, default_ }

class FsTab extends StatelessWidget {
  const FsTab({
    super.key,
    this.mode = FsTabMode.default_,
    this.size = FsTabSize.top,
    this.state = FsTabState.sel,
    this.tabText = 'text',
    this.onTap,
  });

  final FsTabMode mode;
  final FsTabSize size;
  final FsTabState state;
  final String tabText;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final dark = mode == FsTabMode.dark;
    final fg = dark ? FsColors.contentsWhite : FsColors.contentsPrimary;
    final underline = switch (state) {
      FsTabState.sel => BorderSide(
        color: dark ? FsColors.contentsWhite : FsColors.contentsPrimary,
        width: 2,
      ),
      FsTabState.nor => const BorderSide(
        color: FsColors.borderPrimary,
        width: 1,
      ),
      FsTabState.default_ => BorderSide.none,
    };

    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: Container(
        height: size == FsTabSize.top ? 60 : 48,
        constraints: const BoxConstraints(minWidth: 32),
        alignment: Alignment.center,
        // 밑줄은 foregroundDecoration — 콘솔 inset shadow 처럼 자리를 차지하지 않아
        // 글자가 60/48 정중앙에 놓이고 상태 전환 때 흔들리지 않는다
        foregroundDecoration: BoxDecoration(border: Border(bottom: underline)),
        child: Text(
          tabText,
          style:
              (state == FsTabState.sel
                      ? FsTypography.boldH4
                      : FsTypography.regularH5)
                  .copyWith(color: fg),
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────────
// FsTabCombination — type(top|normal|scrollable)
//   top·normal: 균등 분할 4탭 / scrollable: h48 · 좌우 20 · 탭 사이 30 · HUG
// ─────────────────────────────────────────────
enum FsTabCombinationType { top, normal, scrollable }

class FsTabCombination extends StatelessWidget {
  const FsTabCombination({
    super.key,
    this.type = FsTabCombinationType.top,
    this.tabs = const ['text', 'text', 'text', 'text'],
    this.selectedIndex = 0,
    this.mode = FsTabMode.default_,
    this.onChange,
  });

  final FsTabCombinationType type;
  final List<String> tabs;
  final int selectedIndex;
  final FsTabMode mode;
  final ValueChanged<int>? onChange;

  @override
  Widget build(BuildContext context) {
    if (type == FsTabCombinationType.scrollable) {
      // 아래 1px 선은 조합이 긋고(자리 차지 없음), 선택 탭 밑줄 2가 그 위에 겹친다.
      // 선을 Border 로 두면 48 안에서 1 을 먹어 탭이 47 로 눌리고 회색 선이 밑줄 아래로 비친다.
      return SizedBox(
        height: 48,
        child: Stack(
          children: [
            const Positioned(
              left: 0,
              right: 0,
              bottom: 0,
              height: 1,
              child: ColoredBox(color: FsColors.borderPrimary),
            ),
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Row(
                children: [
                  for (var i = 0; i < tabs.length; i++) ...[
                    if (i > 0) const SizedBox(width: 30),
                    FsTab(
                      mode: mode,
                      size: FsTabSize.normal,
                      state: i == selectedIndex
                          ? FsTabState.sel
                          : FsTabState.default_,
                      tabText: tabs[i],
                      onTap: () => onChange?.call(i),
                    ),
                  ],
                ],
              ),
            ),
          ],
        ),
      );
    }
    // top(h60) · normal(h48) — 균등 분할
    return Row(
      children: [
        for (var i = 0; i < tabs.length; i++)
          Expanded(
            child: FsTab(
              mode: mode,
              size: type == FsTabCombinationType.top
                  ? FsTabSize.top
                  : FsTabSize.normal,
              state: i == selectedIndex ? FsTabState.sel : FsTabState.nor,
              tabText: tabs[i],
              onTap: () => onChange?.call(i),
            ),
          ),
      ],
    );
  }
}

// ─────────────────────────────────────────────
// FsSort — state(nor|sel|new) · size(default h32|lg h38)
//   textSort · hasIcon · hasArrow. radius full · 좌우 12 · gap 4 · 최소 폭 48
// ─────────────────────────────────────────────
enum FsSortState { nor, sel, new_ }

enum FsSortSize { default_, lg }

class FsSort extends StatelessWidget {
  const FsSort({
    super.key,
    this.state = FsSortState.nor,
    this.size = FsSortSize.default_,
    this.textSort = '거리순',
    this.hasIcon = true,
    this.icon,
    this.hasArrow = true,
    this.arrow,
    this.onTap,
  });

  final FsSortState state;
  final FsSortSize size;
  final String textSort;
  final bool hasIcon;
  final Widget? icon;
  final bool hasArrow;
  final Widget? arrow;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final sel = state == FsSortState.sel;
    final fg = sel ? FsColors.contentsWhite : FsColors.contentsSecondary;
    final borderColor = switch (state) {
      FsSortState.nor => FsColors.borderPrimary,
      FsSortState.new_ => FsColors.borderTertiary,
      FsSortState.sel => null,
    };
    final bold = sel && size == FsSortSize.lg;

    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: Container(
        height: size == FsSortSize.lg ? 38 : 32,
        constraints: const BoxConstraints(minWidth: 48),
        padding: const EdgeInsets.symmetric(horizontal: 12),
        decoration: BoxDecoration(
          color: sel ? FsColors.actionSortSelected : FsColors.actionSortDefault,
          borderRadius: BorderRadius.circular(999),
        ),
        // 테두리 0.5 는 foregroundDecoration — 콘솔 inset shadow 처럼 HUG 폭에 더해지지 않는다
        foregroundDecoration: borderColor != null
            ? BoxDecoration(
                borderRadius: BorderRadius.circular(999),
                border: Border.all(color: borderColor, width: 0.5),
              )
            : null,
        child: Row(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            if (hasIcon) ...[
              SizedBox(
                width: 16,
                height: 16,
                child:
                    icon ??
                    SvgPicture.asset('assets/fs/icons/cashierlessColored.svg'),
              ),
              const SizedBox(width: 4),
            ],
            Text(
              textSort,
              style: (bold ? FsTypography.boldH6 : FsTypography.regularH8)
                  .copyWith(color: fg),
            ),
            if (hasArrow) ...[
              const SizedBox(width: 4),
              SizedBox(
                width: 12,
                height: 12,
                child:
                    arrow ??
                    SvgPicture.asset(
                      'assets/fs/icons/sortBlackMore.svg',
                      colorFilter: ColorFilter.mode(fg, BlendMode.srcIn),
                    ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
