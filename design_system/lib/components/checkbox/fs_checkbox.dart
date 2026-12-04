import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../theme/fs_tokens.dart';

/// FS 체크박스 · 라디오 — Figma Checkbox (35:4736) · Radio Button (2218:7103).
/// Jade 구현 (토비 작업 인계, 정식 Code & API). 변수명은 디자인 콘솔 그대로.
/// FS Switch → Check · Radio(toggleCheckSquare) 도 이 아이콘을 쓴다.

/// Figma State — checkbox 는 on | off, radio 는 On | Off(코드는 소문자)
enum FsCheckState { on, off }

/// checkbox 아이콘 24 — 원 22 · on action/primary · off border/primary, 흰 체크 굵기 3.
/// 색 전환 200ms ease-out (콘솔 transition-colors 와 동일)
class FsCheckboxIcon extends StatelessWidget {
  const FsCheckboxIcon({super.key, this.state = FsCheckState.off});

  final FsCheckState state;

  @override
  Widget build(BuildContext context) {
    return AnimatedSwitcher(
      duration: const Duration(milliseconds: FsMotion.colorMs),
      switchInCurve: Curves.easeOut,
      switchOutCurve: Curves.easeOut,
      child: SvgPicture.asset(
        state == FsCheckState.on
            ? 'assets/fs/toggle/checkboxOn.svg'
            : 'assets/fs/toggle/checkboxOff.svg',
        key: ValueKey(state),
        width: 24,
        height: 24,
      ),
    );
  }
}

/// radio 아이콘 24 — On 초록 원 22 + 흰 점 8 · Off 흰 원 + 테두리 border/primary + 회색 점 8
class FsRadioIcon extends StatelessWidget {
  const FsRadioIcon({super.key, this.state = FsCheckState.off});

  final FsCheckState state;

  @override
  Widget build(BuildContext context) {
    return SvgPicture.asset(
      state == FsCheckState.on
          ? 'assets/fs/toggle/radioOn.svg'
          : 'assets/fs/toggle/radioOff.svg',
      width: 24,
      height: 24,
    );
  }
}

/// checkbox — 누르면 on ↔ off
class FsCheckbox extends StatelessWidget {
  const FsCheckbox({super.key, this.state = FsCheckState.off, this.onChange});

  final FsCheckState state;

  /// 누를 때 다음 상태 (개발 추가)
  final ValueChanged<FsCheckState>? onChange;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: () => onChange?.call(
        state == FsCheckState.on ? FsCheckState.off : FsCheckState.on,
      ),
      child: SizedBox(
        width: 24,
        height: 24,
        child: FsCheckboxIcon(state: state),
      ),
    );
  }
}

/// radio — 누르면 켜진다(끄기는 같은 묶음의 다른 라디오를 고를 때)
class FsRadio extends StatelessWidget {
  const FsRadio({super.key, this.state = FsCheckState.off, this.onSelect});

  final FsCheckState state;

  /// 누를 때 — 라디오는 켜기만 한다 (개발 추가)
  final VoidCallback? onSelect;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: onSelect,
      child: SizedBox(width: 24, height: 24, child: FsRadioIcon(state: state)),
    );
  }
}
