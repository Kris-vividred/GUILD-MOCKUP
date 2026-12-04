import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../assets.dart';
import '../../components/app_bar/fs_app_bar.dart';
import '../../components/button/fs_button.dart';
import '../../components/chips/fs_chips.dart';
import '../../components/toast/fs_toast.dart';
import '../../theme/fs_tokens.dart';
import '../common/contents/common_home_cards.dart';
import 'contents/club_detail_parts.dart';

/// 클럽 상세 아래 고정 칸 모양.
enum ClubDetailBottomType {
  /// A2 — 초록 버튼 하나 ('추가 가입')
  join,

  /// A2-M — 초록 버튼 하나 ('내 클럽으로 가기')
  member,

  /// A2-R — '승인 대기 중'(회색) + '신청 취소'(테두리)
  requested,
}

/// 최근 대회 한 줄 (시안 '대회 행' 27:324).
class CompetitionRowData {
  const CompetitionRowData({
    required this.titleText,
    required this.subText,
    required this.statusText,
    this.isOngoing = false,
  });

  final String titleText;

  /// 예: '11/9~11/10 · 완주 6명 · 스트로크'
  final String subText;

  /// 예: '진행 중' · '종료'
  final String statusText;

  /// 진행 중 — 초록 배지, 아니면 회색 배지
  final bool isOngoing;
}

/// A2 · A2-M · A2-R 클럽 상세에 보이는 값 (화면 뷰 약속).
class ClubDetailViewData {
  const ClubDetailViewData({
    required this.clubName,
    required this.infoText,
    this.rankBadgeList = const [],
    this.introText,
    this.infoRowList = const [],
    this.competitionTitleText,
    this.competitionList = const [],
    this.competitionEmptyText,
    this.monthlyTitleText,
    this.monthlyMemberName,
    this.monthlyRankText,
    required this.bottomType,
    required this.primaryText,
    this.cancelRequestText,
    this.toastText,
  });

  final String clubName;

  /// 예: '서울 · 멤버 15/30'
  final String infoText;

  /// 회색 순위 배지 — '이번 달 전국 4위' …
  final List<String> rankBadgeList;

  /// 아래 본문 칸은 비울 수 있다 (A2-R · A2-C 시안은 본문을 축약 상자로만 그림)
  final String? introText;
  final List<InfoRowData> infoRowList;

  /// '최근 대회' — 목록이 비면 [competitionEmptyText] 를 보인다
  final String? competitionTitleText;
  final List<CompetitionRowData> competitionList;
  final String? competitionEmptyText;

  /// '10월 이달의 멤버' 트로피 카드
  final String? monthlyTitleText;
  final String? monthlyMemberName;
  final String? monthlyRankText;

  final ClubDetailBottomType bottomType;

  /// 초록 버튼 글자 ('추가 가입' · '내 클럽으로 가기'), requested 는 '승인 대기 중'
  final String primaryText;

  /// requested — '신청 취소'
  final String? cancelRequestText;

  /// 있으면 아래 고정 칸 위에 토스트 (A2-R '가입 신청했어요…')
  final String? toastText;
}

/// A2 클럽 상세 — 시안 27:61 · A2-M 27:289 · A2-R 41:568.
class ClubDetailView extends StatelessWidget {
  const ClubDetailView({
    super.key,
    required this.data,
    this.onBackTap,
    this.onShareTap,
    this.onMenuTap,
    this.onPrimaryTap,
    this.onCancelRequestTap,
    this.onCompetitionTap,
  });

  final ClubDetailViewData data;
  final VoidCallback? onBackTap;
  final VoidCallback? onShareTap;
  final VoidCallback? onMenuTap;

  /// 추가 가입 (A2-1 시트) · 내 클럽으로 가기
  final VoidCallback? onPrimaryTap;

  /// 신청 취소 — A2-C 확인 팝업
  final VoidCallback? onCancelRequestTap;
  final ValueChanged<int>? onCompetitionTap;

  @override
  Widget build(BuildContext context) {
    final children = <Widget>[
      _Profile(
        clubName: data.clubName,
        infoText: data.infoText,
        rankBadgeList: data.rankBadgeList,
      ),
      if (data.introText != null)
        Text(
          data.introText!,
          style: FsTypography.regularH8.copyWith(
            color: FsColors.contentsPrimary,
          ),
        ),
      if (data.infoRowList.isNotEmpty) InfoTable(rowList: data.infoRowList),
      if (data.competitionTitleText != null) ...[
        _SectionTitle(text: data.competitionTitleText!),
        if (data.competitionList.isEmpty && data.competitionEmptyText != null)
          _CompetitionEmpty(text: data.competitionEmptyText!)
        else
          // 대회 행은 서로 붙어 있다 (gap 없음 · 아래 테두리로 나눔)
          Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              for (var i = 0; i < data.competitionList.length; i++)
                _CompetitionRow(
                  data: data.competitionList[i],
                  onTap: onCompetitionTap == null
                      ? null
                      : () => onCompetitionTap!(i),
                ),
            ],
          ),
      ],
      if (data.monthlyTitleText != null) ...[
        _SectionTitle(text: data.monthlyTitleText!),
        _MonthlyMemberCard(
          nameText: data.monthlyMemberName ?? '',
          rankText: data.monthlyRankText ?? '',
        ),
      ],
    ];

    return Material(
      color: FsColors.backgroundPrimary,
      child: Stack(
        children: [
          Column(
            children: [
              FsAppBar(
                state: FsAppBarState.center,
                hasTitle: false,
                iconRight1st: FsAssets.appbarShare,
                iconRight2nd: FsAssets.appbarList,
                onIconLeft: onBackTap,
                onIconRight1st: onShareTap,
                onIconRight2nd: onMenuTap,
              ),
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.all(FsSpacing.paddingContentsXl),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      for (var i = 0; i < children.length; i++) ...[
                        if (i > 0)
                          const SizedBox(height: FsSpacing.gapContents3xl),
                        children[i],
                      ],
                    ],
                  ),
                ),
              ),
              _BottomBar(
                type: data.bottomType,
                primaryText: data.primaryText,
                cancelRequestText: data.cancelRequestText,
                onPrimaryTap: onPrimaryTap,
                onCancelRequestTap: onCancelRequestTap,
              ),
            ],
          ),
          if (data.toastText != null)
            Positioned(
              // 허브 토스트 자리 — 아래 40 · 좌우 12
              left: FsSpacing.paddingContentsMd,
              right: FsSpacing.paddingContentsMd,
              bottom: FsSpacing.paddingScreenBottom,
              child: FsToast(textNotice: data.toastText!),
            ),
        ],
      ),
    );
  }
}

/// 프로필 — 엠블럼 72 · 이름 · 정보 · 순위 배지 (시안 27:70).
class _Profile extends StatelessWidget {
  const _Profile({
    required this.clubName,
    required this.infoText,
    required this.rankBadgeList,
  });

  final String clubName;
  final String infoText;
  final List<String> rankBadgeList;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        const EmblemPlaceholder(size: 72),
        const SizedBox(width: FsSpacing.gapContents3xl),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                clubName,
                style: FsTypography.boldH1.copyWith(
                  color: FsColors.contentsPrimary,
                ),
              ),
              const SizedBox(height: FsSpacing.gapContentsSm),
              Text(
                infoText,
                style: FsTypography.mediumC1.copyWith(
                  color: FsColors.contentsSecondary,
                ),
              ),
              if (rankBadgeList.isNotEmpty) ...[
                const SizedBox(height: FsSpacing.gapContentsSm),
                Wrap(
                  spacing: FsSpacing.gapContentsMd,
                  runSpacing: FsSpacing.gapContentsSm,
                  children: [
                    for (final text in rankBadgeList)
                      FsBadge(text: text, color: FsBadgeColor.grey300),
                  ],
                ),
              ],
            ],
          ),
        ),
      ],
    );
  }
}

class _SectionTitle extends StatelessWidget {
  const _SectionTitle({required this.text});

  final String text;

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: FsTypography.boldH6.copyWith(color: FsColors.contentsPrimary),
    );
  }
}

/// 대회 빈 상태 — 트레이 아이콘 · 안내 글자 (시안 27:95).
class _CompetitionEmpty extends StatelessWidget {
  const _CompetitionEmpty({required this.text});

  final String text;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(
        vertical: FsSpacing.paddingContentsMd,
      ),
      child: Column(
        children: [
          SizedBox(
            width: 32,
            height: 32,
            child: Center(
              child: SvgPicture.asset(
                FsAssets.inboxThin,
                width: 22,
                height: 22,
                colorFilter: const ColorFilter.mode(
                  FsColors.contentsPrimary,
                  BlendMode.srcIn,
                ),
              ),
            ),
          ),
          const SizedBox(height: FsSpacing.gapContentsMd),
          Text(
            text,
            style: FsTypography.mediumC1.copyWith(
              color: FsColors.contentsSecondary,
            ),
          ),
        ],
      ),
    );
  }
}

/// 대회 행 — 이름 · 기간/인원 · 상태 배지 (시안 27:324).
class _CompetitionRow extends StatelessWidget {
  const _CompetitionRow({required this.data, this.onTap});

  final CompetitionRowData data;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: Container(
        padding: const EdgeInsets.symmetric(
          vertical: FsSpacing.paddingContentsXs,
        ),
        decoration: const BoxDecoration(
          border: Border(
            bottom: BorderSide(
              color: FsColors.borderSecondary,
              width: FsStroke.default_,
            ),
          ),
        ),
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    data.titleText,
                    style: FsTypography.boldH12.copyWith(
                      color: FsColors.contentsPrimary,
                    ),
                  ),
                  const SizedBox(height: FsSpacing.gapContentsXs),
                  Text(
                    data.subText,
                    style: FsTypography.regularC3L13.copyWith(
                      color: FsColors.contentsSecondary,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(width: FsSpacing.gapContentsLg),
            FsBadge(
              text: data.statusText,
              // 시안 렌더는 진행 중 = 초록 (Code Connect 값은 Grey900 — 남은 차이)
              color: data.isOngoing ? FsBadgeColor.brand : FsBadgeColor.grey300,
            ),
          ],
        ),
      ),
    );
  }
}

/// 이달의 멤버 카드 — 트로피 · 이름 · 순위 (시안 27:102).
class _MonthlyMemberCard extends StatelessWidget {
  const _MonthlyMemberCard({required this.nameText, required this.rankText});

  final String nameText;
  final String rankText;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(FsSpacing.paddingContentsMd),
      decoration: BoxDecoration(
        color: FsColors.surfaceSecondary,
        border: Border.all(
          color: FsColors.borderSecondary,
          width: FsStroke.default_,
        ),
        borderRadius: BorderRadius.circular(FsRadius.lg),
      ),
      child: Row(
        children: [
          SizedBox(
            width: 28,
            height: 28,
            child: Center(
              child: SvgPicture.asset(
                FsAssets.trophy3,
                width: 22,
                height: 22,
                colorFilter: const ColorFilter.mode(
                  FsColors.contentsPrimary,
                  BlendMode.srcIn,
                ),
              ),
            ),
          ),
          const SizedBox(width: FsSpacing.gapContentsXl),
          Expanded(
            child: Text(
              nameText,
              style: FsTypography.boldH6.copyWith(
                color: FsColors.contentsPrimary,
              ),
            ),
          ),
          const SizedBox(width: FsSpacing.gapContentsXl),
          Text(
            rankText,
            style: FsTypography.mediumC1.copyWith(
              color: FsColors.contentsSecondary,
            ),
          ),
        ],
      ),
    );
  }
}

/// 아래 고정 칸 — 위 테두리 · 버튼 42 (시안 27:107).
class _BottomBar extends StatelessWidget {
  const _BottomBar({
    required this.type,
    required this.primaryText,
    this.cancelRequestText,
    this.onPrimaryTap,
    this.onCancelRequestTap,
  });

  final ClubDetailBottomType type;
  final String primaryText;
  final String? cancelRequestText;
  final VoidCallback? onPrimaryTap;
  final VoidCallback? onCancelRequestTap;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(
        horizontal: FsSpacing.paddingContentsXl,
        vertical: FsSpacing.paddingContentsMd,
      ),
      decoration: const BoxDecoration(
        color: FsColors.backgroundPrimary,
        border: Border(
          top: BorderSide(
            color: FsColors.borderSecondary,
            width: FsStroke.default_,
          ),
        ),
      ),
      child: switch (type) {
        ClubDetailBottomType.requested => Row(
          children: [
            Expanded(
              child: FsButton(
                size: FsButtonSize.sm,
                color: FsButtonColor.grey,
                btnText: primaryText,
                onTap: onPrimaryTap,
              ),
            ),
            const SizedBox(width: FsSpacing.gapContentsLg),
            FsButton(
              size: FsButtonSize.sm,
              type: FsButtonType.line,
              btnText: cancelRequestText ?? '',
              onTap: onCancelRequestTap,
            ),
          ],
        ),
        _ => FsButton(
          size: FsButtonSize.sm,
          btnText: primaryText,
          onTap: onPrimaryTap,
        ),
      },
    );
  }
}
