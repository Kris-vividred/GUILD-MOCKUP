import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../assets.dart';
import '../../components/app_bar/fs_app_bar.dart';
import '../../components/button/fs_button.dart';
import '../../components/chips/fs_chips.dart';
import '../../components/textfield/fs_textfield.dart';
import '../../components/toast/fs_toast.dart';
import '../../theme/fs_tokens.dart';
import '../competition/contents/competition_parts.dart';
import '../member/contents/member_parts.dart';
import 'contents/setting_parts.dart';

/// F1-I 클럽 정보 수정에 보이는 값 (화면 뷰 약속).
class ClubInfoEditViewData {
  const ClubInfoEditViewData({
    required this.titleText,
    required this.guideText,
    required this.emblemText,
    required this.emblemDescText,
    required this.frameTitleText,
    required this.frameIconList,
    required this.selectedFrameIndex,
    required this.symbolTitleText,
    required this.symbolSubText,
    required this.symbolTextChipText,
    required this.symbolList,
    required this.selectedSymbolIndex,
    required this.backgroundColorTitleText,
    required this.backgroundColorSubText,
    required this.colorNameList,
    required this.selectedBackgroundIndex,
    required this.symbolColorTitleText,
    required this.selectedSymbolColorIndex,
    required this.nameTitleText,
    required this.nameValueText,
    required this.introTitleText,
    required this.introValueText,
    required this.regionTitleText,
    required this.regionText,
    required this.saveText,
    this.toastText,
  });

  /// '클럽 정보'
  final String titleText;

  /// '틀·심볼·색을 골라 엠블럼을 만들어요. 사진은 올릴 수 없어요.'
  final String guideText;

  /// 미리보기 원 안 글자 — '엠블럼' (엠블럼 그림 대기)
  final String emblemText;

  /// '방패 틀 · 심볼 버디 · 파랑 바탕 · 흰 심볼'
  final String emblemDescText;

  /// '틀 12종'
  final String frameTitleText;
  final List<String> frameIconList;
  final int selectedFrameIndex;

  /// '심볼 40종' · ' · 또는 클럽명 1~2글자'
  final String symbolTitleText;
  final String symbolSubText;

  /// '글자' 알약
  final String symbolTextChipText;

  /// 심볼 칸 — 글자 자리. 그림 대기 칸은 null
  final List<String?> symbolList;
  final int selectedSymbolIndex;

  /// '바탕색' · ' 클럽 대표 색이 돼요'
  final String backgroundColorTitleText;
  final String backgroundColorSubText;

  /// 빨강 · 주황 … 흰색 (색 칸 안 글자)
  final List<String> colorNameList;
  final int selectedBackgroundIndex;

  /// '심볼색'
  final String symbolColorTitleText;
  final int selectedSymbolColorIndex;

  /// '클럽 이름' · 지금 값
  final String nameTitleText;
  final String nameValueText;

  /// '소개' · 지금 값
  final String introTitleText;
  final String introValueText;

  /// '지역' · '경남 · 아지트 매장 지역을 따라가요'
  final String regionTitleText;
  final String regionText;
  final String saveText;
  final String? toastText;

  /// 같은 값에 토스트만 바꾼 복사본 — F1-I-S 저장 뒤.
  ClubInfoEditViewData withToast(String? toastText) => ClubInfoEditViewData(
    titleText: titleText,
    guideText: guideText,
    emblemText: emblemText,
    emblemDescText: emblemDescText,
    frameTitleText: frameTitleText,
    frameIconList: frameIconList,
    selectedFrameIndex: selectedFrameIndex,
    symbolTitleText: symbolTitleText,
    symbolSubText: symbolSubText,
    symbolTextChipText: symbolTextChipText,
    symbolList: symbolList,
    selectedSymbolIndex: selectedSymbolIndex,
    backgroundColorTitleText: backgroundColorTitleText,
    backgroundColorSubText: backgroundColorSubText,
    colorNameList: colorNameList,
    selectedBackgroundIndex: selectedBackgroundIndex,
    symbolColorTitleText: symbolColorTitleText,
    selectedSymbolColorIndex: selectedSymbolColorIndex,
    nameTitleText: nameTitleText,
    nameValueText: nameValueText,
    introTitleText: introTitleText,
    introValueText: introValueText,
    regionTitleText: regionTitleText,
    regionText: regionText,
    saveText: saveText,
    toastText: toastText,
  );
}

/// F1-I 클럽 정보 수정 — 시안 19:225.
///
/// A3 클럽 만들기와 같은 항목이지만 시안이 자리 표시(회색 칸 · 색 이름 원)로
/// 그려져 있어 그대로 따른다.
class ClubInfoEditView extends StatelessWidget {
  const ClubInfoEditView({
    super.key,
    required this.data,
    this.onBackTap,
    this.onFrameTap,
    this.onSymbolTextTap,
    this.onSymbolTap,
    this.onBackgroundColorTap,
    this.onSymbolColorTap,
    this.onSaveTap,
  });

  final ClubInfoEditViewData data;
  final VoidCallback? onBackTap;
  final ValueChanged<int>? onFrameTap;
  final VoidCallback? onSymbolTextTap;
  final ValueChanged<int>? onSymbolTap;
  final ValueChanged<int>? onBackgroundColorTap;
  final ValueChanged<int>? onSymbolColorTap;
  final VoidCallback? onSaveTap;

  @override
  Widget build(BuildContext context) {
    final children = <Widget>[
      Text(
        data.guideText,
        style: FsTypography.mediumC1.copyWith(
          color: FsColors.contentsSecondary,
        ),
      ),
      Row(
        children: [
          CirclePlaceholder(size: 64, text: data.emblemText),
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
      SettingLabel(titleText: data.frameTitleText),
      Wrap(
        spacing: FsSpacing.gapContentsLg,
        runSpacing: FsSpacing.gapContentsLg,
        children: [
          for (var i = 0; i < data.frameIconList.length; i++)
            _Cell(
              isSelected: i == data.selectedFrameIndex,
              onTap: onFrameTap == null ? null : () => onFrameTap!(i),
              child: SvgPicture.asset(
                data.frameIconList[i],
                width: 22,
                height: 22,
              ),
            ),
        ],
      ),
      SettingLabel(
        titleText: data.symbolTitleText,
        subText: data.symbolSubText,
      ),
      Wrap(
        spacing: FsSpacing.gapContentsLg,
        runSpacing: FsSpacing.gapContentsLg,
        crossAxisAlignment: WrapCrossAlignment.center,
        children: [
          GestureDetector(
            onTap: onSymbolTextTap,
            child: SizedBox(
              height: 36,
              child: Center(
                widthFactor: 1,
                child: FsBadge(
                  color: FsBadgeColor.grey300,
                  text: data.symbolTextChipText,
                ),
              ),
            ),
          ),
          for (var i = 0; i < data.symbolList.length; i++)
            _Cell(
              isSelected: i == data.selectedSymbolIndex,
              onTap: onSymbolTap == null ? null : () => onSymbolTap!(i),
              child: data.symbolList[i] == null
                  ? null
                  : Text(data.symbolList[i]!, style: _placeholderStyle),
            ),
        ],
      ),
      SettingLabel(
        titleText: data.backgroundColorTitleText,
        subText: data.backgroundColorSubText,
      ),
      _swatches(data.selectedBackgroundIndex, onBackgroundColorTap),
      SettingLabel(titleText: data.symbolColorTitleText),
      _swatches(data.selectedSymbolColorIndex, onSymbolColorTap),
      _field(data.nameTitleText, data.nameValueText),
      _field(data.introTitleText, data.introValueText),
      Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          SettingLabel(titleText: data.regionTitleText),
          const SizedBox(height: FsSpacing.gapContentsMd),
          Container(
            padding: const EdgeInsets.symmetric(
              horizontal: FsSpacing.paddingContentsMd,
              vertical: FsSpacing.paddingContentsSm,
            ),
            decoration: BoxDecoration(
              color: FsColors.contentsMuted,
              borderRadius: BorderRadius.circular(FsRadius.md),
            ),
            child: Row(
              children: [
                SizedBox(
                  width: 28,
                  height: 28,
                  child: Center(
                    child: SvgPicture.asset(
                      FsAssets.shop3,
                      width: 22,
                      height: 22,
                    ),
                  ),
                ),
                const SizedBox(width: FsSpacing.gapContentsLg),
                Expanded(
                  child: Text(
                    data.regionText,
                    style: FsTypography.regularH11.copyWith(
                      color: FsColors.contentsPrimary,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    ];

    return Material(
      color: FsColors.backgroundPrimary,
      child: Stack(
        children: [
          Column(
            children: [
              FsAppBar(
                state: FsAppBarState.center,
                titleText: data.titleText,
                hasIconRight1st: false,
                hasIconRight2nd: false,
                onIconLeft: onBackTap,
              ),
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.all(FsSpacing.paddingContentsXl),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      for (var i = 0; i < children.length; i++) ...[
                        if (i > 0)
                          const SizedBox(height: FsSpacing.gapContents2xl),
                        children[i],
                      ],
                    ],
                  ),
                ),
              ),
              CompetitionBottomBar(
                child: FsButton(
                  size: FsButtonSize.sm,
                  btnText: data.saveText,
                  onTap: onSaveTap,
                ),
              ),
            ],
          ),
          if (data.toastText != null)
            Positioned(
              left: FsSpacing.paddingContentsMd,
              right: FsSpacing.paddingContentsMd,
              bottom: FsSpacing.paddingScreenBottom + 70,
              child: FsToast(textNotice: data.toastText!),
            ),
        ],
      ),
    );
  }

  static final _placeholderStyle = FsTypography.regularC3L13.copyWith(
    color: FsColors.contentsSecondary,
  );

  Widget _swatches(int selected, ValueChanged<int>? onTap) => Wrap(
    spacing: FsSpacing.gapContentsLg,
    runSpacing: FsSpacing.gapContentsLg,
    children: [
      for (var i = 0; i < data.colorNameList.length; i++)
        GestureDetector(
          onTap: onTap == null ? null : () => onTap(i),
          child: Container(
            // 시안 색 자리 27 — 색 대신 이름 (색 토큰 대기)
            width: 27,
            height: 27,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: FsColors.contentsMuted,
              shape: BoxShape.circle,
              border: i == selected
                  ? Border.all(color: FsRawColors.grey800, width: 2)
                  : null,
            ),
            child: Text(
              data.colorNameList[i],
              maxLines: 1,
              overflow: TextOverflow.clip,
              style: _placeholderStyle,
            ),
          ),
        ),
    ],
  );

  Widget _field(String title, String value) => Column(
    crossAxisAlignment: CrossAxisAlignment.stretch,
    children: [
      SettingLabel(titleText: title),
      const SizedBox(height: FsSpacing.gapContentsMd),
      // 시안은 지금 값을 placeholder 색으로 그렸다 (입력값 대기)
      FsInputDefault(
        hasLabel: false,
        textPlaceholder: value,
        hasErase: false,
        hasFoot: false,
      ),
    ],
  );
}

/// 틀 · 심볼 칸 36 — 회색 면 · 둥근 sm, 고른 칸은 gray/800 테두리 2.
class _Cell extends StatelessWidget {
  const _Cell({this.child, this.isSelected = false, this.onTap});

  final Widget? child;
  final bool isSelected;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 36,
        height: 36,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: FsColors.contentsMuted,
          borderRadius: BorderRadius.circular(FsRadius.sm),
          border: isSelected
              ? Border.all(color: FsRawColors.grey800, width: 2)
              : null,
        ),
        child: child,
      ),
    );
  }
}
