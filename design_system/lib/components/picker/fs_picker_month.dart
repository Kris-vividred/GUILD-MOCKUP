import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../assets.dart';
import '../../theme/fs_tokens.dart';

/// Figma: pickerMonth (2251:3588) — 2027 Friends Screen Library / Picker
///
/// 월 이동 피커. ◀ 2026년 3월 ▶
///
///   디자인 변수 : state(default_|disabled) · dateText
///   개발 추가   : onPrevTap · onNextTap
///
/// 화살표 색 — 라이브러리 Default 는 왼쪽 gray/500 · 오른쪽 gray/100(갈 수 없음).
/// 그래서 콜백이 있는 화살표만 진하게 그리고, 콜백이 없거나 disabled 면 연하게 그린다.
enum FsPickerMonthState { default_, disabled }

class FsPickerMonth extends StatelessWidget {
  const FsPickerMonth({
    super.key,
    // ── 디자인 콘솔 변수 ──
    this.state = FsPickerMonthState.default_,
    this.dateText = '2026년 3월',
    // ── 개발 추가 ──
    this.onPrevTap,
    this.onNextTap,
  });

  final FsPickerMonthState state;
  final String dateText;

  /// 개발 추가 — 이전 달. null 이면 왼쪽 화살표를 연하게 그리고 누를 수 없다.
  final VoidCallback? onPrevTap;

  /// 개발 추가 — 다음 달. null 이면 오른쪽 화살표를 연하게 그리고 누를 수 없다.
  final VoidCallback? onNextTap;

  /// 화살표 아이콘 크기 — 토큰 대기: 시안 arrow/calendar 16 (Size 토큰 없음)
  static const _arrowSize = 16.0;

  bool get _disabled => state == FsPickerMonthState.disabled;

  @override
  Widget build(BuildContext context) {
    final textColor = _disabled
        ? FsColors.contentsTertiary
        : FsColors.contentsPrimary;

    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        _arrow(FsAssets.calendarBack, _disabled ? null : onPrevTap),
        const SizedBox(width: FsSpacing.gapContents3xl),
        Text(
          dateText,
          style: FsTypography.boldH4.copyWith(
            color: textColor,
            decoration: TextDecoration.underline,
            decorationColor: textColor,
          ),
        ),
        const SizedBox(width: FsSpacing.gapContents3xl),
        _arrow(FsAssets.calendarForward, _disabled ? null : onNextTap),
      ],
    );
  }

  Widget _arrow(String asset, VoidCallback? onTap) {
    // 토큰 대기: 시안 갈 수 없는 화살표 gray/100 #ECEFF1 (contents/muted, 코드에 없음)
    //   → FsColors.borderPrimary (#ECEFF1, 의미는 테두리) 임시
    final color = onTap == null
        ? FsColors.borderPrimary
        : FsColors.contentsSecondary;
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: SvgPicture.asset(
        asset,
        width: _arrowSize,
        height: _arrowSize,
        colorFilter: ColorFilter.mode(color, BlendMode.srcIn),
      ),
    );
  }
}
