import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../assets.dart';
import '../../components/app_bar/fs_app_bar.dart';
import '../../components/button/fs_button.dart';
import '../../components/checkbox/fs_checkbox.dart';
import '../../components/textfield/fs_textfield.dart';
import '../../theme/fs_tokens.dart';

/// 심볼 칸 하나 — 아이콘 · 글자 자리 · 빈 칸 (시안 '심볼 격자' 28:155).
class SymbolCellData {
  const SymbolCellData({this.iconAsset, this.labelText});

  /// 빈 칸이면 둘 다 null
  final String? iconAsset;

  /// 아이콘이 아직 없는 심볼 이름 (독수리 · 알바트로스 …)
  final String? labelText;
}

/// 색 칸 하나 — 동그라미 · 이름 (시안 '바탕색' 28:186).
class ColorSwatchData {
  const ColorSwatchData({required this.nameText, this.swatchColor});

  final String nameText;

  /// null — 시안처럼 회색 자리 표시
  final Color? swatchColor;
}

/// 가입 방식 라디오 한 줄.
class JoinTypeOptionData {
  const JoinTypeOptionData({required this.titleText, this.descText});

  final String titleText;
  final String? descText;
}

/// A3 클럽 만들기 상태.
enum ClubCreateState {
  /// 만들 수 있음 — 입력 폼
  default_,

  /// 자격 없음 — 빈 상태 (시안 28:306)
  blocked,
}

/// A3 클럽 만들기에 보이는 값 (화면 뷰 약속).
class ClubCreateViewData {
  const ClubCreateViewData({
    required this.titleText,
    this.eligibilityText = '',
    this.emblemGuideText = '',
    this.emblemPreviewText = '',
    this.emblemDescText = '',
    this.shuffleText = '',
    this.frameTitleText = '',
    this.frameSubText = '',
    this.frameIconList = const [],
    this.selectedFrameIndex = 0,
    this.symbolTitleText = '',
    this.symbolSubText = '',
    this.symbolTextChipText = '',
    this.symbolList = const [],
    this.symbolInputText = '',
    this.backgroundColorTitleText = '',
    this.backgroundColorSubText = '',
    this.colorList = const [],
    this.selectedBackgroundIndex = 0,
    this.symbolColorTitleText = '',
    this.selectedSymbolColorIndex = 0,
    this.nameTitleText = '',
    this.namePlaceholderText = '',
    this.introTitleText = '',
    this.introPlaceholderText = '',
    this.regionLabelText = '',
    this.regionValueText = '',
    this.capacityTitleText = '',
    this.capacityText = '',
    this.joinTypeTitleText = '',
    this.joinTypeList = const [],
    this.selectedJoinTypeIndex = 0,
    this.footnoteText = '',
    this.submitText = '',
    this.blockedIconText = '',
    this.blockedText = '',
    this.browseText = '',
  });

  final String titleText;

  /// '최근 90일 완주 라운드 12회 · 클럽을 만들 수 있어요'
  final String eligibilityText;
  final String emblemGuideText;

  /// 미리보기 원 안 글자 ('클')
  final String emblemPreviewText;
  final String emblemDescText;
  final String shuffleText;

  final String frameTitleText;
  final String frameSubText;

  /// 틀 아이콘 에셋 12개
  final List<String> frameIconList;
  final int selectedFrameIndex;

  final String symbolTitleText;
  final String symbolSubText;

  /// '✓ 글자' — 클럽명 글자를 심볼로 쓰는 칩
  final String symbolTextChipText;
  final List<SymbolCellData> symbolList;

  /// 글자 심볼 입력 ('클')
  final String symbolInputText;

  final String backgroundColorTitleText;
  final String backgroundColorSubText;

  /// 바탕색 · 심볼색 공통 12색
  final List<ColorSwatchData> colorList;
  final int selectedBackgroundIndex;
  final String symbolColorTitleText;
  final int selectedSymbolColorIndex;

  final String nameTitleText;
  final String namePlaceholderText;
  final String introTitleText;
  final String introPlaceholderText;
  final String regionLabelText;
  final String regionValueText;

  /// '정원 5~100명' · '50명'
  final String capacityTitleText;
  final String capacityText;

  final String joinTypeTitleText;
  final List<JoinTypeOptionData> joinTypeList;
  final int selectedJoinTypeIndex;
  final String footnoteText;
  final String submitText;

  /// blocked — '골프공' 자리 · 안내 · '클럽 둘러보기'
  final String blockedIconText;
  final String blockedText;
  final String browseText;
}

/// A3 클럽 만들기 — 시안 28:112 · 만들 수 없음 28:306.
class ClubCreateView extends StatelessWidget {
  const ClubCreateView({
    super.key,
    required this.data,
    this.state = ClubCreateState.default_,
    this.onBackTap,
    this.onShuffleTap,
    this.onFrameTap,
    this.onSymbolTextTap,
    this.onSymbolTap,
    this.onBackgroundColorTap,
    this.onSymbolColorTap,
    this.onRegionTap,
    this.onCapacityMinusTap,
    this.onCapacityPlusTap,
    this.onJoinTypeTap,
    this.onSubmitTap,
    this.onBrowseTap,
  });

  final ClubCreateViewData data;
  final ClubCreateState state;
  final VoidCallback? onBackTap;
  final VoidCallback? onShuffleTap;
  final ValueChanged<int>? onFrameTap;
  final VoidCallback? onSymbolTextTap;
  final ValueChanged<int>? onSymbolTap;
  final ValueChanged<int>? onBackgroundColorTap;
  final ValueChanged<int>? onSymbolColorTap;
  final VoidCallback? onRegionTap;
  final VoidCallback? onCapacityMinusTap;
  final VoidCallback? onCapacityPlusTap;
  final ValueChanged<int>? onJoinTypeTap;
  final VoidCallback? onSubmitTap;

  /// blocked — 클럽 둘러보기 (A1)
  final VoidCallback? onBrowseTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: FsColors.backgroundPrimary,
      child: Column(
        children: [
          FsAppBar(
            state: FsAppBarState.center,
            titleText: data.titleText,
            hasIconRight1st: false,
            hasIconRight2nd: false,
            onIconLeft: onBackTap,
          ),
          Expanded(
            child: state == ClubCreateState.blocked
                ? _Blocked(data: data, onBrowseTap: onBrowseTap)
                : _form(),
          ),
          if (state == ClubCreateState.default_)
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(
                horizontal: FsSpacing.paddingContentsXl,
                vertical: FsSpacing.paddingContentsMd,
              ),
              decoration: const BoxDecoration(
                border: Border(
                  top: BorderSide(
                    color: FsColors.borderSecondary,
                    width: FsStroke.default_,
                  ),
                ),
              ),
              child: FsButton(
                size: FsButtonSize.sm,
                color: FsButtonColor.grey,
                btnText: data.submitText,
                onTap: onSubmitTap,
              ),
            ),
        ],
      ),
    );
  }

  Widget _form() {
    final children = <Widget>[
      Container(
        padding: const EdgeInsets.symmetric(
          horizontal: FsSpacing.paddingGlobal,
          vertical: FsSpacing.paddingContainerSm,
        ),
        color: FsColors.surfaceSecondary,
        child: Text(
          data.eligibilityText,
          textAlign: TextAlign.center,
          style: FsTypography.mediumC1.copyWith(
            color: FsColors.contentsSecondary,
          ),
        ),
      ),
      Text(
        data.emblemGuideText,
        style: FsTypography.mediumC1.copyWith(
          color: FsColors.contentsSecondary,
        ),
      ),
      Row(
        children: [
          Container(
            width: 72,
            height: 72,
            decoration: BoxDecoration(
              // 미리보기 남색 gray/800 · 테두리 gray/400 3 (토큰 대기)
              color: FsRawColors.grey800,
              shape: BoxShape.circle,
              border: Border.all(color: FsRawColors.grey400, width: 3),
            ),
            alignment: Alignment.center,
            child: Text(
              data.emblemPreviewText,
              // 시안 Regular 24 — 서체 토큰 없음, regular/h3(18) 로 대신 (토큰 대기)
              style: FsTypography.regularH3L18.copyWith(
                color: FsColors.contentsWhite,
              ),
            ),
          ),
          const SizedBox(width: FsSpacing.gapContents2xl),
          Expanded(
            child: Text(
              data.emblemDescText,
              style: FsTypography.regularH11.copyWith(
                color: FsColors.contentsPrimary,
              ),
            ),
          ),
        ],
      ),
      Align(
        alignment: Alignment.centerLeft,
        child: FsButton(
          size: FsButtonSize.sm,
          type: FsButtonType.withIcon,
          color: FsButtonColor.white,
          btnText: data.shuffleText,
          onTap: onShuffleTap,
        ),
      ),
      _Label(titleText: data.frameTitleText, subText: data.frameSubText),
      Wrap(
        spacing: FsSpacing.gapContentsMd,
        runSpacing: FsSpacing.gapContentsMd,
        children: [
          for (var i = 0; i < data.frameIconList.length; i++)
            _Cell(
              iconAsset: data.frameIconList[i],
              isSelected: i == data.selectedFrameIndex,
              onTap: onFrameTap == null ? null : () => onFrameTap!(i),
            ),
        ],
      ),
      _Label(titleText: data.symbolTitleText, subText: data.symbolSubText),
      Wrap(
        spacing: FsSpacing.gapContentsMd,
        runSpacing: FsSpacing.gapContentsMd,
        children: [
          _TextChip(text: data.symbolTextChipText, onTap: onSymbolTextTap),
          for (var i = 0; i < data.symbolList.length; i++)
            _Cell(
              iconAsset: data.symbolList[i].iconAsset,
              labelText: data.symbolList[i].labelText,
              onTap: onSymbolTap == null ? null : () => onSymbolTap!(i),
            ),
        ],
      ),
      _input(data.symbolInputText),
      _Label(
        titleText: data.backgroundColorTitleText,
        subText: data.backgroundColorSubText,
      ),
      _swatches(data.selectedBackgroundIndex, onBackgroundColorTap),
      _Label(titleText: data.symbolColorTitleText),
      _swatches(data.selectedSymbolColorIndex, onSymbolColorTap),
      _Label(titleText: data.nameTitleText),
      _input(data.namePlaceholderText),
      _Label(titleText: data.introTitleText),
      _input(data.introPlaceholderText),
      FsDropdownBox(
        label: data.regionLabelText,
        contents: data.regionValueText,
        onTap: onRegionTap,
      ),
      Row(
        children: [
          Expanded(child: _Label(titleText: data.capacityTitleText)),
          _IconButton(asset: FsAssets.minusThin, onTap: onCapacityMinusTap),
          const SizedBox(width: FsSpacing.gapContentsLg),
          Text(
            data.capacityText,
            style: FsTypography.boldH6.copyWith(
              color: FsColors.contentsPrimary,
            ),
          ),
          const SizedBox(width: FsSpacing.gapContentsLg),
          _IconButton(asset: FsAssets.plusThin, onTap: onCapacityPlusTap),
        ],
      ),
      _Label(titleText: data.joinTypeTitleText),
      Column(
        children: [
          for (var i = 0; i < data.joinTypeList.length; i++)
            _JoinTypeRow(
              data: data.joinTypeList[i],
              isSelected: i == data.selectedJoinTypeIndex,
              onTap: onJoinTypeTap == null ? null : () => onJoinTypeTap!(i),
            ),
        ],
      ),
      Text(
        data.footnoteText,
        style: FsTypography.mediumC1.copyWith(
          color: FsColors.contentsSecondary,
        ),
      ),
    ];
    return SingleChildScrollView(
      padding: const EdgeInsets.all(FsSpacing.paddingContentsXl),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          for (var i = 0; i < children.length; i++) ...[
            if (i > 0) const SizedBox(height: FsSpacing.gapContents3xl),
            children[i],
          ],
        ],
      ),
    );
  }

  Widget _input(String placeholder) => FsInputDefault(
    hasLabel: false,
    textPlaceholder: placeholder,
    hasErase: false,
    hasFoot: false,
  );

  Widget _swatches(int selected, ValueChanged<int>? onTap) => Wrap(
    spacing: FsSpacing.gapContentsMd,
    runSpacing: FsSpacing.gapContentsMd,
    children: [
      for (var i = 0; i < data.colorList.length; i++)
        _Swatch(
          data: data.colorList[i],
          isSelected: i == selected,
          onTap: onTap == null ? null : () => onTap(i),
        ),
    ],
  );
}

/// 항목 제목 — 굵은 글자 + 회색 보조 글자 (시안 '틀 12종' 28:128).
class _Label extends StatelessWidget {
  const _Label({required this.titleText, this.subText});

  final String titleText;
  final String? subText;

  @override
  Widget build(BuildContext context) {
    return Text.rich(
      TextSpan(
        children: [
          TextSpan(
            text: titleText,
            style: FsTypography.boldH12.copyWith(
              color: FsColors.contentsPrimary,
            ),
          ),
          if (subText != null && subText!.isNotEmpty)
            TextSpan(
              text: ' $subText',
              style: FsTypography.regularH11.copyWith(
                color: FsColors.contentsSecondary,
              ),
            ),
        ],
      ),
    );
  }
}

/// 틀 · 심볼 칸 36 — 아이콘 22 또는 글자 자리, 고른 칸은 진한 테두리 2.
class _Cell extends StatelessWidget {
  const _Cell({
    this.iconAsset,
    this.labelText,
    this.isSelected = false,
    this.onTap,
  });

  final String? iconAsset;
  final String? labelText;
  final bool isSelected;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        // 시안 칸 36 (토큰 대기)
        width: 36,
        height: 36,
        decoration: BoxDecoration(
          color: FsColors.contentsMuted,
          borderRadius: BorderRadius.circular(FsRadius.md),
          border: isSelected
              // 고른 칸 테두리 gray/800 2 (토큰 대기)
              ? Border.all(color: FsRawColors.grey800, width: 2)
              : null,
        ),
        alignment: Alignment.center,
        child: iconAsset != null
            ? SvgPicture.asset(
                iconAsset!,
                width: 22,
                height: 22,
                colorFilter: const ColorFilter.mode(
                  FsColors.contentsPrimary,
                  BlendMode.srcIn,
                ),
              )
            : labelText != null
            ? Text(
                labelText!,
                maxLines: 1,
                overflow: TextOverflow.clip,
                // 시안 7 — 서체 토큰 없음, regular/c3(10) 로 대신 (토큰 대기)
                style: FsTypography.regularC3L13.copyWith(
                  color: FsColors.contentsSecondary,
                ),
              )
            : null,
      ),
    );
  }
}

/// '✓ 글자' 칩 — 흰 바탕 · 초록 얇은 테두리 · 초록 글자 (시안 81:3923).
class _TextChip extends StatelessWidget {
  const _TextChip({required this.text, this.onTap});

  final String text;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        // 시안 칩 높이 38 (토큰 대기)
        height: 38,
        padding: const EdgeInsets.symmetric(
          horizontal: FsSpacing.paddingContentsMd,
        ),
        decoration: BoxDecoration(
          color: FsColors.actionTertiary,
          border: Border.all(
            color: FsColors.actionPrimary,
            width: FsStroke.thin,
          ),
          borderRadius: BorderRadius.circular(FsRadius.full),
        ),
        // 칩 폭은 글자만큼 — 세로 가운데만 맞춘다
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              text,
              style: FsTypography.boldH6.copyWith(
                color: FsColors.actionPrimary,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// 색 칸 — 동그라미 24 · 이름, 고른 칸은 진한 테두리 3 (시안 28:187).
class _Swatch extends StatelessWidget {
  const _Swatch({required this.data, this.isSelected = false, this.onTap});

  final ColorSwatchData data;
  final bool isSelected;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: SizedBox(
        width: 28,
        child: Column(
          children: [
            Container(
              width: 24,
              height: 24,
              decoration: BoxDecoration(
                color: data.swatchColor ?? FsColors.borderSecondary,
                shape: BoxShape.circle,
                border: Border.all(
                  // 테두리 gray/400 · 고른 칸 gray/900 3 (토큰 대기)
                  color: isSelected
                      ? FsColors.contentsPrimary
                      : FsRawColors.grey400,
                  width: isSelected ? 3 : FsStroke.default_,
                ),
              ),
            ),
            const SizedBox(height: FsSpacing.gapContentsXs),
            Text(
              data.nameText,
              style: FsTypography.regularC3L13.copyWith(
                color: FsColors.contentsSecondary,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// 정원 −/+ — 28 칸 안 아이콘 22.
class _IconButton extends StatelessWidget {
  const _IconButton({required this.asset, this.onTap});

  final String asset;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: SizedBox(
        width: 28,
        height: 28,
        child: Center(
          child: SvgPicture.asset(
            asset,
            width: 22,
            height: 22,
            colorFilter: const ColorFilter.mode(
              FsColors.contentsPrimary,
              BlendMode.srcIn,
            ),
          ),
        ),
      ),
    );
  }
}

/// 가입 방식 라디오 줄 — 제목 · 설명 (시안 28:284).
class _JoinTypeRow extends StatelessWidget {
  const _JoinTypeRow({required this.data, this.isSelected = false, this.onTap});

  final JoinTypeOptionData data;
  final bool isSelected;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: Padding(
        padding: const EdgeInsets.symmetric(
          vertical: FsSpacing.paddingContents2xs,
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            FsRadio(state: isSelected ? FsCheckState.on : FsCheckState.off),
            const SizedBox(width: FsSpacing.gapContentsXl),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    data.titleText,
                    style: FsTypography.regularH8.copyWith(
                      color: FsColors.contentsPrimary,
                    ),
                  ),
                  if (data.descText != null) ...[
                    const SizedBox(height: FsSpacing.gapContentsXs),
                    Text(
                      data.descText!,
                      style: FsTypography.mediumC1.copyWith(
                        color: FsColors.contentsSecondary,
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// 만들 수 없음 — 골프공 자리 · 안내 · 클럽 둘러보기 (시안 28:310).
class _Blocked extends StatelessWidget {
  const _Blocked({required this.data, this.onBrowseTap});

  final ClubCreateViewData data;
  final VoidCallback? onBrowseTap;

  @override
  Widget build(BuildContext context) {
    return Padding(
      // 시안 위아래 48 (토큰 대기) · 좌우 24
      padding: const EdgeInsets.symmetric(
        horizontal: FsSpacing.paddingContents3xl,
        vertical: 48,
      ),
      child: Column(
        children: [
          Container(
            width: 56,
            height: 56,
            decoration: const BoxDecoration(
              color: FsColors.contentsMuted,
              shape: BoxShape.circle,
            ),
            alignment: Alignment.center,
            child: Text(
              data.blockedIconText,
              style: FsTypography.regularC3L13.copyWith(
                color: FsColors.contentsSecondary,
              ),
            ),
          ),
          const SizedBox(height: FsSpacing.gapContents2xl),
          Text(
            data.blockedText,
            textAlign: TextAlign.center,
            style: FsTypography.boldH6.copyWith(
              color: FsColors.contentsPrimary,
            ),
          ),
          const SizedBox(height: FsSpacing.gapContents2xl),
          FsButton(
            size: FsButtonSize.sm,
            type: FsButtonType.line,
            btnText: data.browseText,
            onTap: onBrowseTap,
          ),
        ],
      ),
    );
  }
}
