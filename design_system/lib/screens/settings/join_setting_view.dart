import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../assets.dart';
import '../../components/app_bar/fs_app_bar.dart';
import '../../components/button/fs_button.dart';
import '../../components/checkbox/fs_checkbox.dart';
import '../../components/divider/fs_divider.dart';
import '../../components/toast/fs_toast.dart';
import '../../theme/fs_tokens.dart';
import '../competition/contents/competition_parts.dart';

/// 가입 방식 라디오 한 줄 — 제목 · 설명 두 줄.
class JoinSettingOptionData {
  const JoinSettingOptionData({
    required this.titleText,
    required this.descTextList,
  });

  final String titleText;
  final List<String> descTextList;
}

/// F3 가입 방식 · 초대 코드 · 정원에 보이는 값 (화면 뷰 약속).
class JoinSettingViewData {
  const JoinSettingViewData({
    required this.titleText,
    required this.joinTypeTitleText,
    required this.optionList,
    required this.selectedOptionIndex,
    required this.inviteTitleText,
    required this.codeText,
    required this.codeActionList,
    required this.linkText,
    required this.inviteNoticeText,
    required this.capacityTitleText,
    required this.capacitySubText,
    required this.capacityText,
    required this.capacityNoticeText,
    required this.saveText,
    this.isSaveEnabled = false,
    this.toastText,
  });

  /// '가입 방식'
  final String titleText;
  final String joinTypeTitleText;
  final List<JoinSettingOptionData> optionList;
  final int selectedOptionIndex;

  /// '초대 코드' · 'GNBD-4821'
  final String inviteTitleText;
  final String codeText;

  /// 복사 · 공유 · 새 코드 만들기
  final List<String> codeActionList;

  /// 초대 링크 주소
  final String linkText;
  final String inviteNoticeText;

  /// '정원' · '5~100명 · 지금 16명' · '50명'
  final String capacityTitleText;
  final String capacitySubText;
  final String capacityText;
  final String capacityNoticeText;
  final String saveText;

  /// 바꾼 값이 있을 때만 초록 — 시안은 '변경 전 비활성'(회색)
  final bool isSaveEnabled;
  final String? toastText;
}

/// F3 가입 방식 · 초대 코드 · 정원 — 시안 19:324.
class JoinSettingView extends StatelessWidget {
  const JoinSettingView({
    super.key,
    required this.data,
    this.onBackTap,
    this.onOptionTap,
    this.onCodeActionTap,
    this.onCapacityMinusTap,
    this.onCapacityPlusTap,
    this.onSaveTap,
  });

  final JoinSettingViewData data;
  final VoidCallback? onBackTap;
  final ValueChanged<int>? onOptionTap;
  final ValueChanged<int>? onCodeActionTap;
  final VoidCallback? onCapacityMinusTap;
  final VoidCallback? onCapacityPlusTap;
  final VoidCallback? onSaveTap;

  @override
  Widget build(BuildContext context) {
    final secondary = FsTypography.mediumC1.copyWith(
      color: FsColors.contentsSecondary,
    );
    final bold = FsTypography.boldH6.copyWith(color: FsColors.contentsPrimary);
    final children = <Widget>[
      Text(data.joinTypeTitleText, style: bold),
      Column(
        children: [
          for (var i = 0; i < data.optionList.length; i++) ...[
            if (i > 0) const SizedBox(height: FsSpacing.gapContentsSm),
            GestureDetector(
              onTap: onOptionTap == null ? null : () => onOptionTap!(i),
              behavior: HitTestBehavior.opaque,
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  vertical: FsSpacing.paddingContents2xs,
                ),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    FsRadio(
                      state: i == data.selectedOptionIndex
                          ? FsCheckState.on
                          : FsCheckState.off,
                    ),
                    const SizedBox(width: FsSpacing.gapContents2xl),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            data.optionList[i].titleText,
                            style:
                                (i == data.selectedOptionIndex
                                        ? FsTypography.boldH6
                                        : FsTypography.regularH8)
                                    .copyWith(color: FsColors.contentsPrimary),
                          ),
                          for (final desc in data.optionList[i].descTextList)
                            Padding(
                              padding: const EdgeInsets.only(
                                top: FsSpacing.gapContentsXs,
                              ),
                              child: Text(desc, style: secondary),
                            ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ],
      ),
      const FsDivider(type: FsDividerType.thin),
      Text(data.inviteTitleText, style: bold),
      Container(
        padding: const EdgeInsets.all(FsSpacing.paddingContentsXl),
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: FsColors.contentsMuted,
          borderRadius: BorderRadius.circular(FsRadius.md),
        ),
        child: Text(
          data.codeText,
          style: FsTypography.boldH1.copyWith(color: FsColors.contentsPrimary),
        ),
      ),
      Row(
        children: [
          for (var i = 0; i < data.codeActionList.length; i++) ...[
            if (i > 0) const SizedBox(width: FsSpacing.gapContentsLg),
            Expanded(
              child: _CodeActionButton(
                text: data.codeActionList[i],
                onTap: onCodeActionTap == null
                    ? null
                    : () => onCodeActionTap!(i),
              ),
            ),
          ],
        ],
      ),
      Text(data.linkText, style: secondary),
      Text(data.inviteNoticeText, style: secondary),
      const FsDivider(type: FsDividerType.thin),
      Row(
        children: [
          Text(data.capacityTitleText, style: bold),
          const SizedBox(width: FsSpacing.gapContentsMd),
          Expanded(child: Text(data.capacitySubText, style: secondary)),
          _StepButton(asset: FsAssets.minusThin, onTap: onCapacityMinusTap),
          const SizedBox(width: FsSpacing.gapContents3xl),
          Text(
            data.capacityText,
            style: FsTypography.boldH4.copyWith(
              color: FsColors.contentsPrimary,
            ),
          ),
          const SizedBox(width: FsSpacing.gapContents3xl),
          _StepButton(asset: FsAssets.plusThin, onTap: onCapacityPlusTap),
        ],
      ),
      Text(data.capacityNoticeText, style: secondary),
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
                  color: data.isSaveEnabled
                      ? FsButtonColor.primary
                      : FsButtonColor.grey,
                  btnText: data.saveText,
                  onTap: data.isSaveEnabled ? onSaveTap : null,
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
}

/// 정원 −/+ — 32 원 · gray/200 테두리 1 · 아이콘 19 (시안 19:313).
class _StepButton extends StatelessWidget {
  const _StepButton({required this.asset, this.onTap});

  final String asset;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 32,
        height: 32,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          border: Border.all(
            color: FsColors.borderSecondary,
            width: FsStroke.default_,
          ),
        ),
        child: SvgPicture.asset(asset, width: 19, height: 19),
      ),
    );
  }
}

/// 초대 코드 동작 버튼 — 흰 바탕 · 얇은 선 · 높이 42 · 안쪽 12 · 아이콘 16
/// (시안 81:1410). 허브 withIcon 버튼은 안쪽 여백이 커서 세 칸에 들어가지
/// 않아 같은 생김으로 따로 그렸다. 좁으면 글자를 줄인다.
class _CodeActionButton extends StatelessWidget {
  const _CodeActionButton({required this.text, this.onTap});

  final String text;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: Container(
        height: 42,
        padding: const EdgeInsets.symmetric(
          horizontal: FsSpacing.paddingContentsMd,
        ),
        decoration: BoxDecoration(
          color: FsColors.actionTertiary,
          border: Border.all(
            color: FsColors.borderTertiary,
            width: FsStroke.thin,
          ),
          borderRadius: BorderRadius.circular(FsRadius.md),
        ),
        child: FittedBox(
          fit: BoxFit.scaleDown,
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              SvgPicture.asset(FsAssets.calendar, width: 16, height: 16),
              const SizedBox(width: FsSpacing.gapContentsMd),
              Text(
                text,
                style: FsTypography.mediumH7L20.copyWith(
                  color: FsColors.contentsSecondary,
                  height: 1.0,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
