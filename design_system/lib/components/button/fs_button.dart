import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../theme/fs_tokens.dart';

/// FS 버튼 — Figma `button (2163:4418)`.
///
/// **변수명은 디자인 콘솔(Figma 변형 속성)을 그대로 따른다.**
/// Jade 구현 (토비 작업 인계, 정식 Code & API). 변수명은 디자인 콘솔 그대로.
///
///   디자인 변수 : size(lg|md|sm) · type(solid|line|withIcon) ·
///                color(primary|grey|yellow|white) · state(enable|disable) ·
///                btnText · icon
///   개발 추가   : iconSlot · onTap
///
/// 실측 (Willow React 구현 기준):
///   solid·line — 좌우 24 · radius 8 · lg 54 · md 48 bold/h4 · sm 42 bold/h6
///   withIcon   — 좌우 12 · 아이콘 16 + gap 6 · mid/h7 14 · 흰 배경 + 0.5 테두리
///   disable    — primary 만 연초록(action/primary-disabled), 나머지는 grey 공통
/// 디자인 콘솔 size — lg 54 · md 48 · sm 42
enum FsButtonSize { lg, md, sm }

enum FsButtonType { solid, line, withIcon }

enum FsButtonColor { primary, grey, yellow, white }

enum FsButtonState { enable, disable }

class FsButton extends StatelessWidget {
  const FsButton({
    super.key,
    // ── 디자인 콘솔 변수 ──
    this.size = FsButtonSize.lg,
    this.type = FsButtonType.solid,
    this.color = FsButtonColor.primary,
    this.state = FsButtonState.enable,
    this.btnText = 'Text',
    this.icon = true,
    // ── 개발 추가 ──
    this.iconSlot,
    this.onTap,
  });

  final FsButtonSize size;
  final FsButtonType type;
  final FsButtonColor color;
  final FsButtonState state;
  final String btnText;

  /// 디자인 콘솔 `icon` — withIcon 전용 아이콘 표시
  final bool icon;

  /// 개발 추가 — 아이콘 슬롯. 비우면 16, calendar
  final Widget? iconSlot;
  final VoidCallback? onTap;

  double get _height => switch (size) {
    FsButtonSize.lg => 54,
    FsButtonSize.md => 48,
    FsButtonSize.sm => 42,
  };

  bool get _disabled => state == FsButtonState.disable;

  @override
  Widget build(BuildContext context) {
    final isWithIcon = type == FsButtonType.withIcon;

    // 색 결정 — disable 은 primary solid 만 연초록, 그 외 grey 공통
    Color bg;
    Color fg;
    Color? border;
    if (_disabled) {
      if (type == FsButtonType.solid && color == FsButtonColor.primary) {
        bg = FsColors.actionPrimaryDisabled;
        fg = FsColors.contentsWhite;
      } else {
        bg = FsColors.actionSecondary; // action/secondary
        fg = FsColors.contentsTertiary;
        border = null; // 테두리 색만 지워 크기 유지
      }
    } else {
      switch (type) {
        case FsButtonType.line:
          bg = Colors.transparent;
          fg = FsColors.contentsSecondary;
          border = FsColors.borderTertiary;
        case FsButtonType.withIcon:
          bg = FsColors.actionTertiary;
          fg = FsColors.contentsSecondary;
          border = FsColors.borderTertiary;
        case FsButtonType.solid:
          switch (color) {
            case FsButtonColor.primary:
              bg = FsColors.actionPrimary;
              fg = FsColors.contentsWhite;
            case FsButtonColor.grey:
              bg = FsColors.actionSecondary;
              fg = FsColors.contentsSecondary;
            case FsButtonColor.yellow:
              bg = FsRawColors.kakaoYellow;
              fg = FsColors.contentsPrimary;
            case FsButtonColor.white:
              bg = FsColors.actionTertiary;
              fg = FsColors.contentsPrimary;
          }
      }
    }

    final textStyle = isWithIcon
        ? FsTypography.mediumH7L20.copyWith(color: fg, height: 1.0)
        : (size == FsButtonSize.sm ? FsTypography.boldH6 : FsTypography.boldH4)
              .copyWith(color: fg);

    return GestureDetector(
      onTap: _disabled ? null : onTap,
      behavior: HitTestBehavior.opaque,
      child: Container(
        height: _height,
        // lg 는 콘솔 pt-padding-4xs(2) 로 글자가 1px 아래
        padding: EdgeInsets.only(
          left: isWithIcon ? 12 : 24,
          right: isWithIcon ? 12 : 24,
          top: size == FsButtonSize.lg ? 2 : 0,
        ),
        decoration: BoxDecoration(
          color: bg,
          borderRadius: BorderRadius.circular(FsRadius.md),
          border: (type != FsButtonType.solid && border != null)
              ? Border.all(color: border, width: 0.5)
              : null,
        ),
        // 폭을 채울 때(Expanded · 고정 칸)는 Row 가 꽉 차므로 글자를 가운데에 둔다 — 콘솔 justify-center.
        // 느슨한 폭에서는 min 이라 글자 폭만큼만 차지한다.
        child: Row(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            if (isWithIcon && icon) ...[
              SizedBox(
                width: 16,
                height: 16,
                // 16, calendar — 아이콘 색은 시안 원색(초록 #22BB5F + 흰 체크) 그대로, 글자색으로 칠하지 않는다.
                // disable 은 투명도 40% 로만 가라앉힌다 (콘솔 FsButton 과 동일)
                child: Opacity(
                  opacity: _disabled ? 0.4 : 1,
                  child:
                      iconSlot ??
                      SvgPicture.asset('assets/fs/icons/calendar.svg'),
                ),
              ),
              const SizedBox(width: FsSpacing.gapContentsMd),
            ],
            Text(btnText, style: textStyle),
          ],
        ),
      ),
    );
  }
}
