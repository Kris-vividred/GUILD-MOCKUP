import 'package:flutter/material.dart';

import '../../components/popup/fs_popup.dart';

/// B1-N 공지 보기에 보이는 값.
class ClubNoticePopupData {
  const ClubNoticePopupData({
    required this.titleText,
    required this.bodyText,
    required this.reportText,
    required this.closeText,
  });

  final String titleText;

  /// 본문 전체 (카드에서는 세 줄까지)
  final String bodyText;

  /// '신고' — G1-N 신고하기
  final String reportText;
  final String closeText;
}

/// B1-N 공지 보기 — 시안 18:220 다이얼로그 111:6143.
class ClubNoticePopup extends StatelessWidget {
  const ClubNoticePopup({
    super.key,
    required this.data,
    this.onReportTap,
    this.onCloseTap,
  });

  final ClubNoticePopupData data;
  final VoidCallback? onReportTap;
  final VoidCallback? onCloseTap;

  @override
  Widget build(BuildContext context) {
    return FsPopup(
      title: data.titleText,
      description: data.bodyText,
      hasContents: false,
      cancelText: data.reportText,
      confirmText: data.closeText,
      onCancel: onReportTap,
      onConfirm: onCloseTap,
    );
  }
}
