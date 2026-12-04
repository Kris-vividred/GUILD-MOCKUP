import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../theme/fs_tokens.dart';

/// FS 앱바 — Figma `App Bar (35:6023)`.
/// Jade 구현 (토비 작업 인계, 정식 Code & API). 변수명은 디자인 콘솔 그대로.
///
///   default  = appbar          — state(left|center) × theme 4종
///   home     = appbar/home     — 어두운 바 + BI + 쿠폰·메뉴
///   calendar = appbar/calendar — 가운데 "월 ▾ + 타이틀"
///   search   = appbar/search   — 입력창 48 · 0.5 테두리
enum FsAppBarType { default_, home, calendar, search }

enum FsAppBarState { left, center }

enum FsAppBarTheme {
  default_,
  transparentLight,
  transparentDark,
  transparentBlur,
}

class FsAppBar extends StatelessWidget {
  const FsAppBar({
    super.key,
    // ── 디자인 콘솔 변수 ──
    this.type = FsAppBarType.default_,
    this.state = FsAppBarState.left,
    this.theme = FsAppBarTheme.default_,
    this.hasIconLeft = true,
    this.hasTitle = true,
    this.titleText,
    this.hasIconRight1st = true,
    this.hasIconRight2nd = true,
    this.hasBtnText = false,
    this.btnText = '완료',
    this.hasCoupon = true,
    this.monthText = '12월',
    this.placeholderText = 'Placeholder text',
    this.iconRight1st = 'assets/fs/appbar/appbarSetting.svg',
    this.iconRight2nd = 'assets/fs/appbar/appbarClose.svg',
    // ── 개발 추가 ──
    this.iconRight1stColor,
    this.onIconLeft,
    this.onIconRight1st,
    this.onIconRight2nd,
    this.onBtnText,
    this.onCoupon,
    this.onMenu,
    this.onMonthTap,
    this.onValueChange,
  });

  final FsAppBarType type;
  final FsAppBarState state;
  final FsAppBarTheme theme;
  final bool hasIconLeft;
  final bool hasTitle;

  /// 기본값은 타입별로 다르다 (default "Title text" / calendar "예약 내역")
  final String? titleText;
  final bool hasIconRight1st;
  final bool hasIconRight2nd;
  final bool hasBtnText;
  final String btnText;
  final bool hasCoupon;
  final String monthText;
  final String placeholderText;

  /// 디자인 콘솔 `iconRight1st` (Instance Swap) — 오른쪽 첫 아이콘 에셋 경로.
  /// 기본은 appbarSetting. 클럽 앱 헤더는 main/alert(벨).
  final String iconRight1st;

  /// 디자인 콘솔 `iconRight2nd` (Instance Swap) — 오른쪽 둘째 아이콘 에셋 경로.
  /// 기본은 appbarClose. 클럽 상세는 appbarList.
  final String iconRight2nd;

  /// 개발 추가 — 오른쪽 첫 아이콘 색. null 이면 앱바 글자색.
  final Color? iconRight1stColor;

  final VoidCallback? onIconLeft;
  final VoidCallback? onIconRight1st;
  final VoidCallback? onIconRight2nd;
  final VoidCallback? onBtnText;
  final VoidCallback? onCoupon;
  final VoidCallback? onMenu;
  final VoidCallback? onMonthTap;
  final ValueChanged<String>? onValueChange;

  String get _title =>
      titleText ?? (type == FsAppBarType.calendar ? '예약 내역' : 'Title text');

  Color get _fg => theme == FsAppBarTheme.transparentDark
      ? FsColors.contentsWhite
      : FsColors.contentsPrimary;

  /// 아이콘 자리(24) 가운데에 SVG 원래 크기로 둔다 — 16 아이콘(main/alert)도 커지지 않게.
  Widget _svg(String asset, Color color, {double size = 24}) => SizedBox(
    width: size,
    height: size,
    child: Center(
      child: SvgPicture.asset(
        asset,
        colorFilter: ColorFilter.mode(color, BlendMode.srcIn),
      ),
    ),
  );

  Widget _iconButton(Widget child, VoidCallback? onTap) => GestureDetector(
    onTap: onTap,
    behavior: HitTestBehavior.opaque,
    child: child,
  );

  @override
  Widget build(BuildContext context) {
    switch (type) {
      // home — 어두운 바(하단 radius 16) + BI 156×16 + 쿠폰·메뉴 (gap 14)
      case FsAppBarType.home:
        return Container(
          padding: const EdgeInsets.fromLTRB(18, 4, 18, 18),
          decoration: const BoxDecoration(
            color: FsColors.contentsPrimary,
            borderRadius: BorderRadius.vertical(bottom: Radius.circular(16)),
          ),
          child: Row(
            children: [
              Expanded(
                child: SizedBox(
                  height: 16,
                  // 콘솔: 156×16 상자 안 로고 (2.66, 0.8)
                  child: Align(
                    alignment: Alignment.centerLeft,
                    child: Padding(
                      padding: const EdgeInsets.only(left: 2.66),
                      child: SvgPicture.asset(
                        'assets/fs/appbar/homeBi.svg',
                        height: 14,
                      ),
                    ),
                  ),
                ),
              ),
              if (hasCoupon) ...[
                _iconButton(
                  SizedBox(
                    width: 24,
                    height: 24,
                    child: SvgPicture.asset('assets/fs/appbar/homeCoupon.svg'),
                  ),
                  onCoupon,
                ),
                const SizedBox(width: 14),
              ],
              _iconButton(
                SizedBox(
                  width: 24,
                  height: 24,
                  child: SvgPicture.asset('assets/fs/appbar/homeMenu.svg'),
                ),
                onMenu,
              ),
            ],
          ),
        );

      // calendar — 가운데 "월 ▾" + 타이틀 (gap 10)
      case FsAppBarType.calendar:
        return Container(
          constraints: const BoxConstraints(minHeight: 60),
          padding: const EdgeInsets.all(FsSpacing.paddingGlobal),
          color: FsColors.surfacePrimary,
          child: Stack(
            alignment: Alignment.center,
            children: [
              if (hasIconLeft)
                Align(
                  alignment: Alignment.centerLeft,
                  child: _iconButton(
                    _svg(
                      'assets/fs/appbar/appbarArrowBack.svg',
                      FsColors.contentsPrimary,
                    ),
                    onIconLeft,
                  ),
                ),
              Row(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  GestureDetector(
                    onTap: onMonthTap,
                    behavior: HitTestBehavior.opaque,
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          monthText,
                          style: FsTypography.boldH4.copyWith(
                            color: FsColors.contentsPrimary,
                          ),
                        ),
                        const SizedBox(width: 4),
                        // 콘솔 items-center — Row 가 이미 세로 중앙이라 top 6 을 더 주면 이중 적용
                        _svg(
                          'assets/fs/icons/sortBlackMore.svg',
                          FsColors.contentsSecondary,
                          size: 12,
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: FsSpacing.gapContentsXl),
                  Text(
                    _title,
                    style: FsTypography.boldH4.copyWith(
                      color: FsColors.contentsPrimary,
                    ),
                  ),
                ],
              ),
            ],
          ),
        );

      // search — 60h 안에 입력창 48 · 0.5 테두리 · radius 8
      case FsAppBarType.search:
        return Container(
          height: 60,
          padding: const EdgeInsets.symmetric(
            horizontal: FsSpacing.paddingGlobal,
          ),
          color: FsColors.surfacePrimary,
          alignment: Alignment.center,
          child: Container(
            height: 48,
            padding: const EdgeInsets.only(left: 6, right: 16),
            decoration: BoxDecoration(
              color: FsColors.surfacePrimary,
              borderRadius: BorderRadius.circular(FsRadius.md),
              border: Border.all(color: FsColors.borderPrimary, width: 0.5),
            ),
            child: Row(
              children: [
                if (hasIconLeft) ...[
                  _iconButton(
                    _svg(
                      'assets/fs/appbar/appbarArrowBack.svg',
                      FsColors.contentsTertiary,
                    ),
                    onIconLeft,
                  ),
                  const SizedBox(width: FsSpacing.gapContentsXl),
                ],
                Expanded(
                  child: TextField(
                    onChanged: onValueChange,
                    style: FsTypography.boldH4.copyWith(
                      color: FsColors.contentsPrimary,
                    ),
                    decoration: InputDecoration(
                      isCollapsed: true,
                      border: InputBorder.none,
                      hintText: placeholderText,
                      hintStyle: FsTypography.boldH4.copyWith(
                        color: FsColors.contentsTertiary,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        );

      // default — 60h · pad 18 · left(gap 8) | center(절대 중앙) · 우측 gap 20
      case FsAppBarType.default_:
        final fg = _fg;
        final bar = Container(
          height: 60,
          padding: const EdgeInsets.symmetric(
            horizontal: FsSpacing.paddingGlobal,
          ),
          color: switch (theme) {
            FsAppBarTheme.default_ => FsColors.surfacePrimary,
            FsAppBarTheme.transparentBlur => FsColors.surfacePrimary.withValues(
              alpha: 0.6,
            ),
            _ => Colors.transparent,
          },
          // 60h 안에서 행·타이틀 모두 세로 중앙 (Stack 기본 topStart 방지)
          child: Stack(
            alignment: Alignment.center,
            children: [
              Row(
                children: [
                  if (hasIconLeft)
                    _iconButton(
                      _svg('assets/fs/appbar/appbarArrowBack.svg', fg),
                      onIconLeft,
                    ),
                  // 콘솔 flex gap-contents-lg(8) — 자식 사이에만 들어간다
                  if (state == FsAppBarState.left && hasTitle) ...[
                    if (hasIconLeft)
                      const SizedBox(width: FsSpacing.gapContentsLg),
                    Expanded(
                      child: Text(
                        _title,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: FsTypography.boldH4.copyWith(color: fg),
                      ),
                    ),
                    if (hasIconRight1st || hasIconRight2nd || hasBtnText)
                      const SizedBox(width: FsSpacing.gapContentsLg),
                  ] else
                    const Spacer(),
                  // right action — gap 20
                  if (hasIconRight1st) ...[
                    _iconButton(
                      _svg(iconRight1st, iconRight1stColor ?? fg),
                      onIconRight1st,
                    ),
                  ],
                  if (hasIconRight2nd) ...[
                    if (hasIconRight1st) const SizedBox(width: 20),
                    _iconButton(_svg(iconRight2nd, fg), onIconRight2nd),
                  ],
                  if (hasBtnText) ...[
                    if (hasIconRight1st || hasIconRight2nd)
                      const SizedBox(width: 20),
                    GestureDetector(
                      onTap: onBtnText,
                      behavior: HitTestBehavior.opaque,
                      child: Text(
                        btnText,
                        style: FsTypography.mediumH7L20.copyWith(color: fg),
                      ),
                    ),
                  ],
                ],
              ),
              if (state == FsAppBarState.center && hasTitle)
                // 콘솔 px-[86px] — 바 좌우 패딩 18 안이므로 68 을 더 비워 아이콘과 겹치지 않게 말줄임
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 86 - 18),
                  child: Center(
                    child: Text(
                      _title,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: FsTypography.boldH4.copyWith(color: fg),
                    ),
                  ),
                ),
            ],
          ),
        );
        if (theme == FsAppBarTheme.transparentBlur) {
          return ClipRect(
            child: BackdropFilter(
              filter: ImageFilter.blur(sigmaX: 15, sigmaY: 15),
              child: bar,
            ),
          );
        }
        return bar;
    }
  }
}
