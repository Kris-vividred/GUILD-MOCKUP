import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../theme/fs_tokens.dart';

/// 콘텐츠 컨테이너 — 시안 `ContainerContentsDefault` · `ContainerContentsToggle`.
///
/// **변수명은 디자인 콘솔(Figma 변형 속성)을 그대로 따른다.**
///   디자인 변수 : variant · titleText · hasCount · totalCount · hasSubText · subText ·
///                hasIcon · hasDivider · toggleState · textL · textR
///   개발 추가   : contents(슬롯) · onRefresh · onToggleChange · isLast · topPadding
///
/// 이 컴포넌트는 Figma 에서 **진짜 `<slot name="Contents">`** 를 쓴다. 리포트의
/// 여러 화면이 콘텐츠만 갈아 끼워 쓴다 — 기록분석 · 라운드분석 · 샷기록 · 스코어카드 · 클럽측정.
///
/// 콘솔 레이아웃
///   pt 30(container/md) → [ px 18 · 헤더 → gap 20(container/title) → Contents · pb 30 ] → divider 1
///   헤더: LabelContents(타이틀 bold/h2 + gap 6 + 카운트 reg/h3 brand) ↔ gap 10 ↔ 우측 액션
///         우측 액션은 Default 면 title/24 refresh, W.Toggle 이면 FsToggleTextRound 120×36
///         hasSubText 면 gap 10 아래 서브텍스트(mid 14 / contents/tertiary)
class FsContainer extends StatelessWidget {
  const FsContainer({
    super.key,
    // ── 디자인 콘솔 변수 ──
    this.variant = FsContainerVariant.default_,
    required this.titleText,
    this.hasCount = true,
    this.totalCount,
    this.hasSubText = true,
    this.subText,
    this.hasIcon = true,
    this.hasDivider = true,
    this.toggleState = FsContainerToggleState.right,
    this.textL,
    this.textR,
    // ── 개발 추가 ──
    required this.contents,
    this.onRefresh,
    this.onToggleChange,
    this.isLast = false,
    this.topPadding = FsSpacing.paddingContainerMd,
  });

  /// 디자인 콘솔 `variant` — default | toggle. (Dart 예약어라 `default_`)
  final FsContainerVariant variant;

  /// 디자인 콘솔 `titleText` — bold/h2, 한 줄 ellipsis
  final String titleText;

  /// 디자인 콘솔 `hasCount` — 타이틀 옆 카운트 표시
  final bool hasCount;

  /// 디자인 콘솔 `totalCount` — reg/h3, contents/brand. null 이면 hasCount 가 켜져도 안 그린다.
  final String? totalCount;

  /// 디자인 콘솔 `hasSubText`
  final bool hasSubText;

  /// 디자인 콘솔 `subText` — mid 14 / contents/tertiary, 여러 줄 허용. null 이면 안 그린다.
  final String? subText;

  /// 디자인 콘솔 `hasIcon` — Default 만. 우측 title/24 refresh 아이콘.
  final bool hasIcon;

  /// 디자인 콘솔 `hasDivider` — 하단 dividerDefault 1px
  final bool hasDivider;

  /// 디자인 콘솔 `toggleState` — W.Toggle 만
  final FsContainerToggleState toggleState;

  /// 디자인 콘솔 `textL` · `textR` — 토글 라벨. null 이면 빈 문자열.
  final String? textL;
  final String? textR;

  /// 개발 추가 — Contents 슬롯(시안 `<slot name="Contents" width="339">`).
  final Widget contents;

  /// 개발 추가 — 디자인에는 표시 여부만 있고 동작이 없다.
  final VoidCallback? onRefresh;
  final ValueChanged<FsContainerToggleState>? onToggleChange;

  /// 개발 추가 — 화면 마지막 컨테이너. 가이드 문구 "하단 패딩 30 이 아니라 40(container/lastBottom)".
  final bool isLast;

  /// 개발 추가 — 상단 여백. 콘솔은 30(container/md)을 컴포넌트 안에 둔다.
  /// 화면이 간격을 직접 줄 때 0 으로 끈다.
  final double topPadding;

  /// 시안 폭
  static const width = 375.0;

  bool get _isToggle => variant == FsContainerVariant.toggle;
  bool get _showCount => hasCount && totalCount != null;
  bool get _showSubText => hasSubText && subText != null;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Padding(
          padding: EdgeInsets.only(
            top: topPadding,
            left: FsSpacing.paddingGlobal,
            right: FsSpacing.paddingGlobal,
            bottom: isLast
                ? FsSpacing.paddingContainerLastBottom
                : FsSpacing.paddingContainerMd,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              _buildHeader(),
              const SizedBox(height: FsSpacing.gapContainerTitle),
              contents,
            ],
          ),
        ),
        if (hasDivider)
          const Divider(
            height: FsStroke.divider,
            thickness: FsStroke.divider,
            color: FsColors.borderPrimary, // line/primary
          ),
      ],
    );
  }

  /// 헤더 — 타이틀 행(LabelContents + 우측 액션), 아래에 서브텍스트.
  Widget _buildHeader() {
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          // 콘솔: toggle 은 items-center, default 는 items-start
          crossAxisAlignment: _isToggle
              ? CrossAxisAlignment.center
              : CrossAxisAlignment.start,
          children: [
            Expanded(child: _buildLabelContents()),
            if (_isToggle) ...[
              const SizedBox(width: FsSpacing.gapContentsXl),
              FsToggleTextRound(
                state: toggleState,
                textL: textL ?? '',
                textR: textR ?? '',
                onChange: onToggleChange,
              ),
            ] else if (hasIcon) ...[
              const SizedBox(width: FsSpacing.gapContentsXl),
              _RefreshButton(onTap: onRefresh),
            ],
          ],
        ),
        if (_showSubText) ...[
          const SizedBox(height: FsSpacing.gapContentsXl),
          Text(
            subText!,
            style: FsTypography.mediumH7L18.copyWith(
              color: FsColors.contentsTertiary,
            ),
          ),
        ],
      ],
    );
  }

  /// LabelContents — 타이틀 bold/h2 + gap 6(contents/md) + 카운트 reg/h3 brand(leading-none)
  Widget _buildLabelContents() {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Flexible(
          child: Text(
            titleText,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: FsTypography.boldH2.copyWith(
              color: FsColors.contentsPrimary,
            ),
          ),
        ),
        if (_showCount) ...[
          const SizedBox(width: FsSpacing.gapContentsMd),
          Text(
            totalCount!,
            style: FsTypography.regularH3L18.copyWith(
              color: FsColors.actionPrimary, // contents/brand
              height: 1.0,
            ),
          ),
        ],
      ],
    );
  }
}

/// 디자인 콘솔 `variant`.
enum FsContainerVariant {
  /// ContainerContentsDefault — 우측에 refresh 아이콘. 콘솔 이름은 `default`.
  default_,

  /// ContainerContentsToggle — 우측에 FsToggleTextRound
  toggle,
}

/// 디자인 콘솔 `toggleState`.
enum FsContainerToggleState { left, right }

/// title/24, refresh — 24×24, contents/tertiary(#ADB9C2), stroke 1.8
class _RefreshButton extends StatelessWidget {
  const _RefreshButton({this.onTap});

  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: SvgPicture.asset(
        'assets/icons/container/refresh_24.svg',
        width: 24,
        height: 24,
      ),
    );
  }
}

/// 시안 `FsToggleTextRound` — 120×36, radius/full, action/secondary 트랙에 padding 2.
/// 선택 칸은 action/primary 채움 + white, 나머지는 투명 + contents/tertiary. 글자 mid 14.
class FsToggleTextRound extends StatelessWidget {
  const FsToggleTextRound({
    super.key,
    required this.state,
    required this.textL,
    required this.textR,
    this.onChange,
  });

  final FsContainerToggleState state;
  final String textL;
  final String textR;
  final ValueChanged<FsContainerToggleState>? onChange;

  static const width = 120.0;
  static const height = 36.0;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      height: height,
      padding: const EdgeInsets.all(FsSpacing.paddingContents4xs), // padding-50
      decoration: const BoxDecoration(
        color: FsColors.actionSecondary, // action/secondary
        borderRadius: BorderRadius.all(Radius.circular(FsRadius.full)),
      ),
      child: Row(
        children: [
          _half(FsContainerToggleState.left, textL),
          _half(FsContainerToggleState.right, textR),
        ],
      ),
    );
  }

  Widget _half(FsContainerToggleState side, String label) {
    final selected = state == side;
    return Expanded(
      child: GestureDetector(
        onTap: () => onChange?.call(side),
        behavior: HitTestBehavior.opaque,
        child: Container(
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: selected ? FsColors.actionPrimary : Colors.transparent,
            borderRadius: const BorderRadius.all(
              Radius.circular(FsRadius.full),
            ),
          ),
          child: Text(
            label,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: FsTypography.mediumH7L20.copyWith(
              height: 1.0, // leading-none
              color: selected
                  ? FsColors.contentsWhite
                  : FsColors.contentsTertiary,
            ),
          ),
        ),
      ),
    );
  }
}
