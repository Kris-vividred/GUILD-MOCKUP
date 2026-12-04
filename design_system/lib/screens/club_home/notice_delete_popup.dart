import 'package:flutter/material.dart';

import '../../components/popup/fs_popup.dart';

/// F5-D 공지 지우기 확인에 보이는 값.
class NoticeDeletePopupData {
  const NoticeDeletePopupData({
    required this.titleText,
    required this.cancelText,
    required this.confirmText,
  });

  /// '이 공지를 삭제할까요?'
  final String titleText;
  final String cancelText;

  /// '삭제'
  final String confirmText;
}

/// F5-D 공지 지우기 확인 — 시안 36:938 다이얼로그 107:5482.
class NoticeDeletePopup extends StatelessWidget {
  const NoticeDeletePopup({
    super.key,
    required this.data,
    this.onCancelTap,
    this.onConfirmTap,
  });

  final NoticeDeletePopupData data;
  final VoidCallback? onCancelTap;
  final VoidCallback? onConfirmTap;

  @override
  Widget build(BuildContext context) {
    return FsPopup(
      title: data.titleText,
      hasContainer: false,
      hasDescription: false,
      hasContents: false,
      cancelText: data.cancelText,
      confirmText: data.confirmText,
      onCancel: onCancelTap,
      onConfirm: onConfirmTap,
    );
  }
}
