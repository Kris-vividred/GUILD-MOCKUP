import 'package:flutter/material.dart';

import '../../components/button/fs_button.dart';
import '../../theme/fs_tokens.dart';
import '../common/contents/common_home_cards.dart';
import '../explore/contents/club_detail_parts.dart';

/// G2-1 링크 미리보기에 보이는 값 (화면 뷰 약속).
class SharePreviewViewData {
  const SharePreviewViewData({
    required this.addressText,
    required this.clubName,
    required this.infoText,
    required this.introText,
    required this.infoRowList,
    required this.guideText,
    required this.openAppText,
    required this.installText,
    required this.footnoteText,
  });

  /// 가짜 주소창 — '브라우저 · share/club/8'
  final String addressText;
  final String clubName;

  /// 예: '서울 · 멤버 15/30 · 누구나 바로 가입'
  final String infoText;
  final String introText;

  /// 아지트 · 이번 달 전국 순위
  final List<InfoRowData> infoRowList;

  /// '앱에서 열면 바로 가입할 수 있어요'
  final String guideText;
  final String openAppText;
  final String installText;
  final String footnoteText;
}

/// G2-1 링크 미리보기 — 시안 28:84.
///
/// 앱 밖(브라우저)에서 공유 링크를 연 웹 화면이라 앱바가 없다.
class SharePreviewView extends StatelessWidget {
  const SharePreviewView({
    super.key,
    required this.data,
    this.onOpenAppTap,
    this.onInstallTap,
  });

  final SharePreviewViewData data;
  final VoidCallback? onOpenAppTap;
  final VoidCallback? onInstallTap;

  @override
  Widget build(BuildContext context) {
    final children = <Widget>[
      _AddressBar(text: data.addressText),
      Padding(
        padding: const EdgeInsets.only(top: FsSpacing.paddingContentsXl),
        child: Column(
          children: [
            const EmblemPlaceholder(size: 80),
            const SizedBox(height: FsSpacing.gapContentsMd),
            Text(
              data.clubName,
              textAlign: TextAlign.center,
              style: FsTypography.boldH1.copyWith(
                color: FsColors.contentsPrimary,
              ),
            ),
            const SizedBox(height: FsSpacing.gapContentsMd),
            Text(
              data.infoText,
              textAlign: TextAlign.center,
              style: FsTypography.mediumC1.copyWith(
                color: FsColors.contentsSecondary,
              ),
            ),
            const SizedBox(height: FsSpacing.gapContentsMd),
            Text(
              data.introText,
              textAlign: TextAlign.center,
              style: FsTypography.regularH11.copyWith(
                color: FsColors.contentsPrimary,
              ),
            ),
          ],
        ),
      ),
      Container(
        padding: const EdgeInsets.symmetric(
          horizontal: FsSpacing.paddingContentsMd,
          vertical: FsSpacing.paddingContents3xs,
        ),
        decoration: BoxDecoration(
          color: FsColors.surfacePrimary,
          borderRadius: BorderRadius.circular(FsRadius.lg),
        ),
        child: InfoTable(rowList: data.infoRowList),
      ),
      Text(
        data.guideText,
        textAlign: TextAlign.center,
        style: FsTypography.boldH6.copyWith(color: FsColors.contentsPrimary),
      ),
      FsButton(btnText: data.openAppText, onTap: onOpenAppTap),
      FsButton(
        type: FsButtonType.line,
        btnText: data.installText,
        onTap: onInstallTap,
      ),
      Text(
        data.footnoteText,
        textAlign: TextAlign.center,
        style: FsTypography.mediumC1.copyWith(
          color: FsColors.contentsSecondary,
        ),
      ),
    ];

    return Material(
      color: FsColors.surfaceSecondary,
      child: SingleChildScrollView(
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
      ),
    );
  }
}

/// 가짜 주소창 — 흰 알약 · 회색 점 · 주소 (시안 28:86).
class _AddressBar extends StatelessWidget {
  const _AddressBar({required this.text});

  final String text;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: FsSpacing.paddingContentsMd,
        vertical: FsSpacing.paddingContentsXs,
      ),
      decoration: BoxDecoration(
        color: FsColors.surfacePrimary,
        borderRadius: BorderRadius.circular(FsRadius.full),
      ),
      child: Row(
        children: [
          Container(
            // 시안 자리 표시 점 14 (토큰 대기)
            width: 14,
            height: 14,
            decoration: const BoxDecoration(
              color: FsColors.contentsMuted,
              shape: BoxShape.circle,
            ),
          ),
          const SizedBox(width: FsSpacing.gapContentsLg),
          Expanded(
            child: Text(
              text,
              style: FsTypography.mediumC1.copyWith(
                color: FsColors.contentsSecondary,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
