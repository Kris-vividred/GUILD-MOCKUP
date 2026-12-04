import 'package:flutter/material.dart';

import '../../components/bottom_sheet/fs_bottom_sheet.dart';
import '../../components/button/fs_button.dart';
import '../../components/chips/fs_chips.dart';
import '../../components/divider/fs_divider.dart';
import '../../theme/fs_tokens.dart';
import 'contents/member_parts.dart';

/// E3 멤버 관리 시트의 동작 한 줄.
class MemberActionData {
  const MemberActionData({
    required this.iconText,
    required this.text,
    this.isBold = false,
  });

  /// 아이콘 자리 글자 — '방패' · '리본' · '강퇴' (아이콘 대기)
  final String iconText;

  /// '운영진으로 임명 (1/3)' · '마스터 넘기기' · '강퇴하기'
  final String text;

  /// 강퇴하기 — 굵게
  final bool isBold;
}

/// E3 멤버 관리 시트에 보이는 값 (화면 뷰 약속).
class MemberManageSheetData {
  const MemberManageSheetData({
    required this.titleText,
    required this.name,
    required this.infoText,
    required this.actionList,
    required this.noticeText,
  });

  final String titleText;
  final String name;

  /// '멤버 · 가입 6개월째 · 이번 달 7라운드'
  final String infoText;

  /// 마스터: 임명 · 넘기기 · 강퇴 / 운영진: 강퇴만
  final List<MemberActionData> actionList;

  /// '누르면 확인창이 한 번 더 떠요.'
  final String noticeText;
}

/// E3 멤버 관리 시트 — 시안 18:1656 (시트 209:5907).
class MemberManageSheet extends StatelessWidget {
  const MemberManageSheet({
    super.key,
    required this.data,
    this.onCloseTap,
    this.onActionTap,
  });

  final MemberManageSheetData data;
  final VoidCallback? onCloseTap;
  final ValueChanged<int>? onActionTap;

  @override
  Widget build(BuildContext context) {
    return FsBottomSheet(
      titleText: data.titleText,
      onBtnR: onCloseTap,
      hasBottomBtn: false,
      content: Padding(
        padding: const EdgeInsets.only(
          top: FsSpacing.paddingContainerSm,
          bottom: FsSpacing.paddingContainerMd,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              data.name,
              style: FsTypography.boldH4.copyWith(
                color: FsColors.contentsPrimary,
              ),
            ),
            const SizedBox(height: FsSpacing.gapContentsSm),
            Text(
              data.infoText,
              style: FsTypography.mediumC1.copyWith(
                color: FsColors.contentsSecondary,
              ),
            ),
            const SizedBox(height: FsSpacing.gapContentsXl),
            const FsDivider(type: FsDividerType.thin),
            const SizedBox(height: FsSpacing.gapContentsXl),
            for (var i = 0; i < data.actionList.length; i++)
              GestureDetector(
                onTap: onActionTap == null ? null : () => onActionTap!(i),
                behavior: HitTestBehavior.opaque,
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    vertical: FsSpacing.paddingContentsXs,
                  ),
                  child: Row(
                    children: [
                      CirclePlaceholder(
                        size: 28,
                        text: data.actionList[i].iconText,
                      ),
                      const SizedBox(width: FsSpacing.gapContents2xl),
                      Expanded(
                        child: Text(
                          data.actionList[i].text,
                          style:
                              (data.actionList[i].isBold
                                      ? FsTypography.boldH6
                                      : FsTypography.regularH8)
                                  .copyWith(color: FsColors.contentsPrimary),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            const SizedBox(height: FsSpacing.gapContentsXl),
            Text(
              data.noticeText,
              style: FsTypography.mediumC1.copyWith(
                color: FsColors.contentsSecondary,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// E1-1 이번 달 숫자 칸 하나 — 완주 라운드 · 종합 순위 · 가장 잘한 부문.
class MemberStatData {
  const MemberStatData({
    required this.labelText,
    required this.valueText,
    this.subText,
  });

  final String labelText;
  final String valueText;

  /// '16명 중'
  final String? subText;
}

/// E1-1 주차별 내역 한 줄.
class MemberWeekData {
  const MemberWeekData({
    required this.weekText,
    required this.dateText,
    this.badgeText,
    required this.rankText,
  });

  /// '1주차'
  final String weekText;

  /// '11/1~11/1'
  final String dateText;

  /// '주간 1위'
  final String? badgeText;

  /// '1위 / 2명'
  final String rankText;
}

/// E1-1 클럽 대회 한 줄.
class MemberCompetitionData {
  const MemberCompetitionData({
    required this.titleText,
    required this.infoText,
    required this.resultText,
  });

  /// '11월 주중 번개'
  final String titleText;

  /// '11/11 · 종료'
  final String infoText;

  /// '76타 2위/6명'
  final String resultText;
}

/// E1-1 기록 한 줄 — '베스트' · 'n타'.
class MemberRecordData {
  const MemberRecordData({required this.labelText, required this.valueText});

  final String labelText;
  final String valueText;
}

/// E1-1 멤버 상세 시트에 보이는 값 (화면 뷰 약속).
class MemberDetailSheetData {
  const MemberDetailSheetData({
    required this.titleText,
    required this.initialText,
    required this.name,
    this.roleBadgeText,
    required this.profileBadgeList,
    required this.joinText,
    required this.monthText,
    required this.monthLabelText,
    required this.statList,
    required this.shareText,
    required this.shareRatio,
    this.shareBadgeText,
    required this.weekTitleText,
    required this.weekMonthText,
    required this.categoryList,
    required this.weekList,
    required this.weekNoteText,
    required this.competitionTitleText,
    required this.finishText,
    this.finishBadgeText,
    required this.medalText,
    required this.competitionList,
    required this.recordTitleText,
    required this.recordSubText,
    required this.recordList,
    required this.honorTitleText,
    required this.honorBadgeList,
    this.staffTitleText,
    this.staffText,
    this.masterActionList = const [],
    this.masterDangerText,
    required this.reportText,
  });

  /// '멤버 상세'
  final String titleText;
  final String initialText;
  final String name;

  /// 이름 옆 작은 원 — 시안 '엠'(엠블럼 자리)
  final String? roleBadgeText;

  /// '운영진' · '대표 클럽'
  final List<String> profileBadgeList;

  /// '가입 6개월째'
  final String joinText;

  /// '11월' · '이번 달 활동 멤버'
  final String monthText;
  final String monthLabelText;
  final List<MemberStatData> statList;

  /// '우리 클럽 141.5점 중 운영진박님이 20점(14%)을 모았어요'
  final String shareText;

  /// 0~1 — 막대 채움
  final double shareRatio;

  /// '이번 달 주간 1위 2회'
  final String? shareBadgeText;

  /// '주차별 내역' · '11월'
  final String weekTitleText;
  final String weekMonthText;

  /// 종합 · 베스트 스코어 · 클럽 대회 · 대회 스코어 · 활동
  final List<String> categoryList;
  final List<MemberWeekData> weekList;
  final String weekNoteText;

  /// '클럽 대회'
  final String competitionTitleText;

  /// '완주 14회' · 배지 '10회'
  final String finishText;
  final String? finishBadgeText;

  /// '메달  메달리스트 2 · 롱기스트 1 · 니어리스트 3'
  final String medalText;
  final List<MemberCompetitionData> competitionList;

  /// '기록' · '클럽 대회 18홀 n라운드'
  final String recordTitleText;
  final String recordSubText;
  final List<MemberRecordData> recordList;

  /// '명예' · ['이달의 멤버 n회']
  final String honorTitleText;
  final List<String> honorBadgeList;

  /// 운영진 이상만 — '운영진만 보여요' 상자. 일반 멤버는 null
  final String? staffTitleText;
  final String? staffText;

  /// 마스터만 — '운영진 해임' · '마스터 넘기기'
  final List<String> masterActionList;

  /// 마스터만 — 빨간 글씨 '강퇴하기'
  final String? masterDangerText;

  /// '신고하기'
  final String reportText;
}

/// E1-1 멤버 상세 시트 — 시안 18:1506 (시트 209:5603).
///
/// 시안은 시트를 끝까지 펼쳐 그렸다(1459). 허브 시트 최대 높이(630)를 넘어
/// 앱에서는 안쪽이 스크롤된다. 펼친 모습은 [MemberDetailContent] 로 확인.
class MemberDetailSheet extends StatelessWidget {
  const MemberDetailSheet({
    super.key,
    required this.data,
    this.onCloseTap,
    this.onCompetitionTap,
    this.onMasterActionTap,
    this.onDangerTap,
    this.onReportTap,
  });

  final MemberDetailSheetData data;
  final VoidCallback? onCloseTap;
  final ValueChanged<int>? onCompetitionTap;
  final ValueChanged<int>? onMasterActionTap;
  final VoidCallback? onDangerTap;
  final VoidCallback? onReportTap;

  @override
  Widget build(BuildContext context) {
    return FsBottomSheet(
      titleText: data.titleText,
      onBtnR: onCloseTap,
      hasBottomBtn: false,
      maxHeight: FsBottomSheetMaxHeight.document,
      content: MemberDetailContent(
        data: data,
        onCompetitionTap: onCompetitionTap,
        onMasterActionTap: onMasterActionTap,
        onDangerTap: onDangerTap,
        onReportTap: onReportTap,
      ),
    );
  }
}

/// E1-1 시트 안쪽 — 시안 contents 슬롯 (위 20 · 아래 30 · 사이 10).
class MemberDetailContent extends StatelessWidget {
  const MemberDetailContent({
    super.key,
    required this.data,
    this.onCompetitionTap,
    this.onMasterActionTap,
    this.onDangerTap,
    this.onReportTap,
  });

  final MemberDetailSheetData data;
  final ValueChanged<int>? onCompetitionTap;
  final ValueChanged<int>? onMasterActionTap;
  final VoidCallback? onDangerTap;
  final VoidCallback? onReportTap;

  @override
  Widget build(BuildContext context) {
    final primary = FsColors.contentsPrimary;
    final secondary = FsColors.contentsSecondary;
    final small = FsTypography.mediumC1.copyWith(color: secondary);
    final bold = FsTypography.boldH6.copyWith(color: primary);

    Widget titleRow(String title, String sub) => Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(title, style: bold),
        const SizedBox(width: FsSpacing.gapContentsMd),
        Text(sub, style: small),
      ],
    );

    Widget leftText(String text, TextStyle style) => SizedBox(
      width: double.infinity,
      child: Text(text, style: style),
    );

    final children = <Widget>[
      _Profile(data: data),
      titleRow(data.monthText, data.monthLabelText),
      IntrinsicHeight(
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            for (var i = 0; i < data.statList.length; i++) ...[
              if (i > 0) const SizedBox(width: FsSpacing.gapContentsLg),
              Expanded(child: _StatTile(data: data.statList[i])),
            ],
          ],
        ),
      ),
      SizedBox(
        width: double.infinity,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              data.shareText,
              style: FsTypography.regularH11.copyWith(color: primary),
            ),
            const SizedBox(height: FsSpacing.gapContentsMd),
            _ShareBar(ratio: data.shareRatio),
            if (data.shareBadgeText != null) ...[
              const SizedBox(height: FsSpacing.gapContentsMd),
              FsBadge(color: FsBadgeColor.grey300, text: data.shareBadgeText!),
            ],
          ],
        ),
      ),
      const FsDivider(type: FsDividerType.thin),
      titleRow(data.weekTitleText, data.weekMonthText),
      SizedBox(
        width: double.infinity,
        child: Wrap(
          spacing: FsSpacing.gapContentsMd,
          runSpacing: FsSpacing.gapContentsMd,
          children: [
            for (final text in data.categoryList)
              FsBadge(color: FsBadgeColor.grey300, text: text),
          ],
        ),
      ),
      Column(
        children: [
          for (final week in data.weekList)
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 6),
              child: Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(week.weekText, style: bold),
                        const SizedBox(height: FsSpacing.gapContentsXs),
                        Text(week.dateText, style: small),
                      ],
                    ),
                  ),
                  if (week.badgeText != null) ...[
                    FsBadge(color: FsBadgeColor.grey300, text: week.badgeText!),
                    const SizedBox(width: FsSpacing.gapContentsLg),
                  ],
                  Text(week.rankText, style: bold),
                ],
              ),
            ),
        ],
      ),
      leftText(data.weekNoteText, small),
      const FsDivider(type: FsDividerType.thin),
      leftText(data.competitionTitleText, bold),
      Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(data.finishText, style: bold),
          if (data.finishBadgeText != null) ...[
            const SizedBox(width: FsSpacing.gapContentsMd),
            FsBadge(color: FsBadgeColor.grey300, text: data.finishBadgeText!),
          ],
        ],
      ),
      leftText(data.medalText, small),
      Column(
        children: [
          for (var i = 0; i < data.competitionList.length; i++)
            GestureDetector(
              onTap: onCompetitionTap == null
                  ? null
                  : () => onCompetitionTap!(i),
              behavior: HitTestBehavior.opaque,
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 6),
                child: Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            data.competitionList[i].titleText,
                            style: FsTypography.regularH8.copyWith(
                              color: primary,
                            ),
                          ),
                          const SizedBox(height: FsSpacing.gapContentsXs),
                          Text(data.competitionList[i].infoText, style: small),
                        ],
                      ),
                    ),
                    const SizedBox(width: FsSpacing.gapContentsLg),
                    Text(
                      data.competitionList[i].resultText,
                      style: FsTypography.regularH11.copyWith(color: primary),
                    ),
                    const SizedBox(width: FsSpacing.gapContentsLg),
                    Text(
                      '>',
                      style: FsTypography.regularH8.copyWith(color: secondary),
                    ),
                  ],
                ),
              ),
            ),
        ],
      ),
      const FsDivider(type: FsDividerType.thin),
      titleRow(data.recordTitleText, data.recordSubText),
      Column(
        children: [
          for (var i = 0; i < data.recordList.length; i++) ...[
            if (i > 0) const SizedBox(height: FsSpacing.gapContentsMd),
            Row(
              children: [
                Expanded(
                  child: Text(
                    data.recordList[i].labelText,
                    style: FsTypography.regularH8.copyWith(color: secondary),
                  ),
                ),
                Text(data.recordList[i].valueText, style: bold),
              ],
            ),
          ],
        ],
      ),
      leftText(data.honorTitleText, bold),
      Wrap(
        spacing: FsSpacing.gapContentsMd,
        children: [
          for (final text in data.honorBadgeList)
            FsBadge(color: FsBadgeColor.grey300, text: text),
        ],
      ),
      if (data.staffTitleText != null && data.staffText != null)
        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(FsSpacing.paddingContentsMd),
          decoration: BoxDecoration(
            color: FsColors.contentsMuted,
            borderRadius: BorderRadius.circular(FsRadius.md),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                data.staffTitleText!,
                style: FsTypography.boldC2L13.copyWith(color: secondary),
              ),
              const SizedBox(height: FsSpacing.gapContentsSm),
              Text(
                data.staffText!,
                style: FsTypography.regularH11.copyWith(color: primary),
              ),
            ],
          ),
        ),
      const FsDivider(type: FsDividerType.thin),
      if (data.masterActionList.isNotEmpty || data.masterDangerText != null)
        Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            for (var i = 0; i < data.masterActionList.length; i++) ...[
              if (i > 0) const SizedBox(height: FsSpacing.gapContentsMd),
              FsButton(
                size: FsButtonSize.sm,
                type: FsButtonType.line,
                btnText: data.masterActionList[i],
                onTap: onMasterActionTap == null
                    ? null
                    : () => onMasterActionTap!(i),
              ),
            ],
            if (data.masterDangerText != null) ...[
              const SizedBox(height: FsSpacing.gapContentsMd),
              _DangerLineButton(
                text: data.masterDangerText!,
                onTap: onDangerTap,
              ),
            ],
          ],
        ),
      SizedBox(
        width: double.infinity,
        child: FsButton(
          size: FsButtonSize.sm,
          type: FsButtonType.line,
          btnText: data.reportText,
          onTap: onReportTap,
        ),
      ),
    ];

    return Padding(
      padding: const EdgeInsets.only(
        top: FsSpacing.paddingContainerSm,
        bottom: FsSpacing.paddingContainerMd,
      ),
      child: Column(
        children: [
          for (var i = 0; i < children.length; i++) ...[
            if (i > 0) const SizedBox(height: FsSpacing.gapContentsXl),
            children[i],
          ],
        ],
      ),
    );
  }
}

/// 프로필 줄 — 프로필 44 · 이름 · 엠블럼 자리 18 · 배지 · 가입 기간 · 오른쪽 X.
class _Profile extends StatelessWidget {
  const _Profile({required this.data});

  final MemberDetailSheetData data;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        CirclePlaceholder(size: 44, text: data.initialText),
        const SizedBox(width: FsSpacing.gapContents2xl),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Text(
                    data.name,
                    style: FsTypography.boldH4.copyWith(
                      color: FsColors.contentsPrimary,
                    ),
                  ),
                  if (data.roleBadgeText != null) ...[
                    const SizedBox(width: FsSpacing.gapContentsMd),
                    CirclePlaceholder(size: 18, text: data.roleBadgeText),
                  ],
                ],
              ),
              const SizedBox(height: FsSpacing.gapContentsMd),
              Row(
                children: [
                  for (final text in data.profileBadgeList) ...[
                    FsBadge(color: FsBadgeColor.grey300, text: text),
                    const SizedBox(width: FsSpacing.gapContentsMd),
                  ],
                  Text(
                    data.joinText,
                    style: FsTypography.mediumC1.copyWith(
                      color: FsColors.contentsSecondary,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
        const SizedBox(width: FsSpacing.gapContents2xl),
        // 시안 자리 글자 'X' — 아이콘 대기
        Text(
          'X',
          style: FsTypography.regularH5.copyWith(
            color: FsColors.contentsPrimary,
          ),
        ),
      ],
    );
  }
}

/// 이번 달 숫자 칸 — 회색 면 · 안쪽 10 · 둥근 md · 사이 4.
class _StatTile extends StatelessWidget {
  const _StatTile({required this.data});

  final MemberStatData data;

  @override
  Widget build(BuildContext context) {
    final small = FsTypography.mediumC1.copyWith(
      color: FsColors.contentsSecondary,
    );
    return Container(
      padding: const EdgeInsets.all(FsSpacing.paddingContentsSm),
      decoration: BoxDecoration(
        color: FsColors.contentsMuted,
        borderRadius: BorderRadius.circular(FsRadius.md),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(data.labelText, style: small),
          const SizedBox(height: FsSpacing.gapContentsSm),
          Text(
            data.valueText,
            style: FsTypography.boldH4.copyWith(
              color: FsColors.contentsPrimary,
            ),
          ),
          if (data.subText != null) ...[
            const SizedBox(height: FsSpacing.gapContentsSm),
            Text(data.subText!, style: small),
          ],
        ],
      ),
    );
  }
}

/// 기여 막대 — 높이 4 · 회색 바탕 · 진한 채움 (시안 209:5711).
class _ShareBar extends StatelessWidget {
  const _ShareBar({required this.ratio});

  final double ratio;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 4,
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        color: FsColors.contentsMuted,
        borderRadius: BorderRadius.circular(FsRadius.full),
      ),
      alignment: Alignment.centerLeft,
      child: FractionallySizedBox(
        widthFactor: ratio.clamp(0.0, 1.0),
        child: Container(
          decoration: BoxDecoration(
            color: FsRawColors.grey800,
            borderRadius: BorderRadius.circular(FsRadius.full),
          ),
        ),
      ),
    );
  }
}

/// 빨간 글씨 선 버튼 — 허브 버튼에 '위험' 색이 없어 같은 생김으로 그린다
/// (높이 42 · 얇은 선 · 둥근 md · 굵은 14 · contents/error). 토큰 대기.
class _DangerLineButton extends StatelessWidget {
  const _DangerLineButton({required this.text, this.onTap});

  final String text;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: Container(
        height: 42,
        alignment: Alignment.center,
        padding: const EdgeInsets.symmetric(
          horizontal: FsSpacing.paddingContents3xl,
        ),
        decoration: BoxDecoration(
          border: Border.all(
            color: FsColors.borderTertiary,
            width: FsStroke.thin,
          ),
          borderRadius: BorderRadius.circular(FsRadius.md),
        ),
        child: Text(
          text,
          style: FsTypography.boldH6.copyWith(color: FsColors.contentsError),
        ),
      ),
    );
  }
}
