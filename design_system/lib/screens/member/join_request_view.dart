import 'package:flutter/material.dart';

import '../../components/app_bar/fs_app_bar.dart';
import '../../components/button/fs_button.dart';
import '../../components/toast/fs_toast.dart';
import '../../theme/fs_tokens.dart';

/// 가입 신청 카드 한 장.
class JoinRequestCardData {
  const JoinRequestCardData({
    required this.name,
    required this.statText,
    required this.metaText,
  });

  final String name;

  /// '누적 5라운드 · 평균 79.4타 · 11/9 신청'
  final String statText;

  /// '소속 클럽 없음 · 주 활동 지역 경기'
  final String metaText;
}

/// E2 가입 신청에 보이는 값 (화면 뷰 약속).
class JoinRequestViewData {
  const JoinRequestViewData({
    required this.titleText,
    required this.noticeText,
    required this.cardList,
    required this.rejectText,
    required this.approveText,
    this.emptyText,
    this.toastText,
  });

  /// '가입 신청 2건'
  final String titleText;

  /// '지금 멤버 10/30명 · 20명 더 받을 수 있어요'
  final String noticeText;
  final List<JoinRequestCardData> cardList;
  final String rejectText;
  final String approveText;

  /// 신청이 없을 때 가운데 문구
  final String? emptyText;

  /// 승인 · 거절 뒤 아래 토스트
  final String? toastText;
}

/// E2 가입 신청 — 시안 18:1947.
class JoinRequestView extends StatelessWidget {
  const JoinRequestView({
    super.key,
    required this.data,
    this.onBackTap,
    this.onRejectTap,
    this.onApproveTap,
  });

  final JoinRequestViewData data;
  final VoidCallback? onBackTap;
  final ValueChanged<int>? onRejectTap;
  final ValueChanged<int>? onApproveTap;

  @override
  Widget build(BuildContext context) {
    final secondary = FsTypography.mediumC1.copyWith(
      color: FsColors.contentsSecondary,
    );
    final children = <Widget>[
      Container(
        padding: const EdgeInsets.symmetric(
          horizontal: FsSpacing.paddingContainerSm,
          vertical: 18,
        ),
        color: FsColors.surfaceSecondary,
        child: Text(
          data.noticeText,
          textAlign: TextAlign.center,
          style: secondary,
        ),
      ),
      for (var i = 0; i < data.cardList.length; i++)
        _RequestCard(
          data: data.cardList[i],
          rejectText: data.rejectText,
          approveText: data.approveText,
          onRejectTap: onRejectTap == null ? null : () => onRejectTap!(i),
          onApproveTap: onApproveTap == null ? null : () => onApproveTap!(i),
        ),
      if (data.cardList.isEmpty && data.emptyText != null)
        Padding(
          padding: const EdgeInsets.symmetric(
            vertical: FsSpacing.paddingContainerMd,
          ),
          child: Text(
            data.emptyText!,
            textAlign: TextAlign.center,
            style: secondary,
          ),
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
            ],
          ),
          if (data.toastText != null)
            Positioned(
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

/// 가입 신청 카드 — 회색 테두리 · 둥근 lg · 안쪽 16 (시안 18:1924).
class _RequestCard extends StatelessWidget {
  const _RequestCard({
    required this.data,
    required this.rejectText,
    required this.approveText,
    this.onRejectTap,
    this.onApproveTap,
  });

  final JoinRequestCardData data;
  final String rejectText;
  final String approveText;
  final VoidCallback? onRejectTap;
  final VoidCallback? onApproveTap;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(FsSpacing.paddingContentsXl),
      decoration: BoxDecoration(
        border: Border.all(
          color: FsColors.borderSecondary,
          width: FsStroke.default_,
        ),
        borderRadius: BorderRadius.circular(FsRadius.lg),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            data.name,
            style: FsTypography.boldH6.copyWith(
              color: FsColors.contentsPrimary,
            ),
          ),
          const SizedBox(height: FsSpacing.gapContentsLg),
          Text(
            data.statText,
            style: FsTypography.regularH11.copyWith(
              color: FsColors.contentsPrimary,
            ),
          ),
          const SizedBox(height: FsSpacing.gapContentsLg),
          Text(
            data.metaText,
            style: FsTypography.mediumC1.copyWith(
              color: FsColors.contentsSecondary,
            ),
          ),
          const SizedBox(height: FsSpacing.gapContentsLg),
          Row(
            children: [
              FsButton(
                size: FsButtonSize.sm,
                type: FsButtonType.line,
                btnText: rejectText,
                onTap: onRejectTap,
              ),
              const SizedBox(width: FsSpacing.gapContentsLg),
              Expanded(
                child: FsButton(
                  size: FsButtonSize.sm,
                  btnText: approveText,
                  onTap: onApproveTap,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
