import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../assets.dart';
import '../../components/app_bar/fs_app_bar.dart';
import '../../components/button/fs_button.dart';
import '../../theme/fs_tokens.dart';
import '../explore/contents/club_detail_parts.dart' show InfoRowData;
import 'contents/competition_parts.dart';

/// D5 대회 개설 확인에 보이는 값 (화면 뷰 약속).
class CompetitionCreateConfirmViewData {
  const CompetitionCreateConfirmViewData({
    required this.titleText,
    required this.headlineText,
    required this.questionText,
    required this.infoRowList,
    required this.alarmText,
    required this.noticeText,
    required this.editText,
    required this.confirmText,
  });

  /// 앱바 — '대회 개설'
  final String titleText;

  /// '[강남 버디클럽] 테스트'
  final String headlineText;

  /// '이대로 대회를 개설할까요?'
  final String questionText;

  /// 대회 이름 · 기간 · 코스 · 참가 횟수 · 매장
  final List<InfoRowData> infoRowList;

  /// 벨 상자 — '개설하면 멤버 16명에게 알림이 가요. …'
  final String alarmText;

  /// '대회가 시작되기 전까지는 …'
  final String noticeText;

  /// '수정'
  final String editText;

  /// '대회 개설'
  final String confirmText;
}

/// D5 대회 개설 확인 — 시안 Wireframe 19:655.
class CompetitionCreateConfirmView extends StatelessWidget {
  const CompetitionCreateConfirmView({
    super.key,
    required this.data,
    this.onBackTap,
    this.onEditTap,
    this.onConfirmTap,
  });

  final CompetitionCreateConfirmViewData data;
  final VoidCallback? onBackTap;
  final VoidCallback? onEditTap;
  final VoidCallback? onConfirmTap;

  @override
  Widget build(BuildContext context) {
    final children = <Widget>[
      Text(
        data.headlineText,
        style: FsTypography.boldH1.copyWith(color: FsColors.contentsPrimary),
      ),
      Text(
        data.questionText,
        style: FsTypography.regularH8.copyWith(color: FsColors.contentsPrimary),
      ),
      CompetitionInfoCard(
        rowList: data.infoRowList,
        rowGap: FsSpacing.gapContentsXl,
      ),
      Container(
        padding: const EdgeInsets.all(FsSpacing.paddingContentsMd),
        decoration: BoxDecoration(
          color: FsColors.contentsMuted,
          borderRadius: BorderRadius.circular(FsRadius.md),
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(
              width: 20,
              height: 20,
              child: Center(
                child: SvgPicture.asset(
                  FsAssets.bellThin,
                  width: 16,
                  height: 16,
                  colorFilter: const ColorFilter.mode(
                    FsColors.contentsPrimary,
                    BlendMode.srcIn,
                  ),
                ),
              ),
            ),
            const SizedBox(width: FsSpacing.gapContentsLg),
            Expanded(
              child: Text(
                data.alarmText,
                style: FsTypography.regularH11.copyWith(
                  color: FsColors.contentsPrimary,
                ),
              ),
            ),
          ],
        ),
      ),
      Text(
        data.noticeText,
        style: FsTypography.mediumC1.copyWith(
          color: FsColors.contentsSecondary,
        ),
      ),
    ];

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
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(FsSpacing.paddingContentsXl),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  for (var i = 0; i < children.length; i++) ...[
                    if (i > 0) const SizedBox(height: FsSpacing.gapContents2xl),
                    children[i],
                  ],
                ],
              ),
            ),
          ),
          CompetitionBottomBar(
            child: Row(
              children: [
                SizedBox(
                  // 시안 '수정' 폭 104 (토큰 대기)
                  width: 104,
                  child: FsButton(
                    type: FsButtonType.line,
                    color: FsButtonColor.grey,
                    btnText: data.editText,
                    onTap: onEditTap,
                  ),
                ),
                const SizedBox(width: FsSpacing.gapContentsLg),
                Expanded(
                  child: FsButton(
                    btnText: data.confirmText,
                    onTap: onConfirmTap,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
