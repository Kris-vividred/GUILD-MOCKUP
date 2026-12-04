import 'package:flutter/material.dart';

import '../../theme/fs_tokens.dart';

/// 바텀시트 하단 버튼 영역.
///
/// **변수명은 디자인 콘솔(Figma 변형 속성)을 그대로 따른다.**
/// 예전의 `only`/`withTextButton`/`fade` 세 팩토리는 버리고,
/// 콘솔과 같은 `buttonCount` · `hasTextBtn` 조합으로 표현한다.
/// (`fade` 는 버튼이 아니라 콘텐츠 속성이라 `FsBottomSheet.contentFade` 로 옮겼다)
///
/// 시안이 세 노드로 갈라 놓았고 값도 다르다. 그대로 옮긴다.
///   `924:2024` only button   — 좌우 12 · **하단 12** · gap 8   (h 66)
///   `924:2028` with Text btn — 좌우 12 · **하단 30** · gap 14  (h 116)
///
/// 하단 여백이 12 / 30 으로 갈리는 건 시안 그대로 두고 검수 리포트에 올린다.
/// 버튼 자체는 동일하다 — 높이 54, radius 8, Bold 16/24/-0.3.
class FsButtonCombination extends StatelessWidget {
  const FsButtonCombination({
    super.key,
    this.buttonCount = 1,
    this.buttonText = 'Text',
    this.middleBtnText,
    this.cancelBtnText,
    this.hasTextBtn = false,
    this.textBtnText,
    this.onButtonPressed,
    this.onMiddleBtnPressed,
    this.onCancelBtnPressed,
    this.onTextBtnPressed,
  }) : assert(buttonCount >= 1 && buttonCount <= 3, 'buttonCount 는 1~3');

  /// 디자인 콘솔 `buttonCount` — Figma ButtonCombinationDefault, 사각 버튼 1~3개.
  final int buttonCount;

  /// 디자인 콘솔 `buttonText` — 맨 오른쪽 Primary 버튼 라벨.
  final String buttonText;

  /// 디자인 콘솔 `middleBtnText` — buttonCount >= 3 일 때 가운데 Primary 버튼.
  final String? middleBtnText;

  /// 디자인 콘솔 `cancelBtnText` — buttonCount >= 2 일 때 맨 왼쪽 Secondary 버튼.
  final String? cancelBtnText;

  /// 디자인 콘솔 `hasTextBtn` — 버튼 아래 텍스트 버튼 표시.
  final bool hasTextBtn;

  /// 디자인 콘솔 `textBtnText`
  final String? textBtnText;

  /// 개발 추가 — 디자인에는 표시 여부만 있고 동작이 없다.
  final VoidCallback? onButtonPressed;

  /// 개발 추가 — 위와 같음.
  final VoidCallback? onMiddleBtnPressed;

  /// 개발 추가 — 위와 같음.
  final VoidCallback? onCancelBtnPressed;

  /// 개발 추가 — 위와 같음.
  final VoidCallback? onTextBtnPressed;

  /// 버튼 영역 좌우 — 헤더·콘텐츠(20)와 달리 12.
  /// 가이드가 "하단 버튼 제외" 라고 못박아 둔 값이다.
  static const horizontalPadding = 12.0;

  /// hasTextBtn=false 전체 높이 (버튼 54 + 하단 12)
  static const heightDefault = 66.0;

  /// hasTextBtn=true 전체 높이 (버튼 54 + gap 14 + 텍스트 18 + 하단 30)
  static const heightWithTextBtn = 116.0;

  @override
  Widget build(BuildContext context) {
    return ColoredBox(
      color: FsColors.surfacePrimary,
      child: Padding(
        padding: EdgeInsets.only(
          left: horizontalPadding,
          right: horizontalPadding,
          bottom: hasTextBtn ? FsSpacing.paddingContainerMd : 12,
        ),
        child: hasTextBtn
            ? Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  _buttonRow(),
                  const SizedBox(
                    height: FsSpacing.gapContents3xl,
                  ), // 4차 buttonCombinationText gap 16 (3차는 14)
                  GestureDetector(
                    onTap: onTextBtnPressed,
                    behavior: HitTestBehavior.opaque,
                    child: Text(
                      textBtnText ?? '',
                      textAlign: TextAlign.center,
                      style: FsTypography.regularH11.copyWith(
                        color: FsColors.actionPrimary,
                      ),
                    ),
                  ),
                ],
              )
            : _buttonRow(),
      ),
    );
  }

  /// 콘솔과 같은 배치 — cancel(Secondary) · middle(Primary) · button(Primary).
  /// 같은 폭으로 나눈다. 시안이 `flex-[1_0_0]` 로 잡아 둔 형태다.
  Widget _buttonRow() {
    final showCancel = buttonCount >= 2;
    final showMiddle = buttonCount >= 3;

    return Row(
      children: [
        if (showCancel) ...[
          Expanded(
            child: _Button(
              label: cancelBtnText ?? '',
              primary: false,
              onPressed: onCancelBtnPressed,
            ),
          ),
          const SizedBox(width: FsSpacing.gapContentsLg),
        ],
        if (showMiddle) ...[
          Expanded(
            child: _Button(
              label: middleBtnText ?? '',
              onPressed: onMiddleBtnPressed,
            ),
          ),
          const SizedBox(width: FsSpacing.gapContentsLg),
        ],
        Expanded(
          child: _Button(label: buttonText, onPressed: onButtonPressed),
        ),
      ],
    );
  }
}

class _Button extends StatelessWidget {
  const _Button({required this.label, this.primary = true, this.onPressed});

  final String label;

  /// true = `action/primary`(초록 채움), false = `action/secondary`(회색 채움)
  final bool primary;
  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onPressed,
      behavior: HitTestBehavior.opaque,
      child: Container(
        height: 54,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: primary
              ? FsColors
                    .actionPrimary // action/primary
              : FsColors.actionSecondary, // action/secondary
          borderRadius: BorderRadius.circular(FsRadius.md),
        ),
        child: Text(
          label,
          style: FsTypography.boldH4.copyWith(
            color: primary
                ? FsColors.contentsWhite
                : FsColors.contentsSecondary,
          ),
        ),
      ),
    );
  }
}
