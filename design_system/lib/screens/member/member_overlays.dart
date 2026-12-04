import 'package:flutter/material.dart';

import '../../components/popup/fs_popup.dart';

/// E3-K · E3-M · E3-A · E3-D 멤버 관리 확인창에 보이는 값.
class MemberConfirmPopupData {
  const MemberConfirmPopupData({
    required this.titleText,
    this.descriptionText,
    required this.cancelText,
    required this.confirmText,
  });

  /// '새벽골퍼님을 강퇴할까요?'
  final String titleText;

  /// null — 제목만 있는 확인창 (F4-C)
  final String? descriptionText;
  final String cancelText;

  /// '강퇴하기' · '마스터 넘기기' · '임명하기' · '해임하기'
  final String confirmText;
}

/// 멤버 관리 확인창 — 시안 E3-K 18:1779 · E3-M 18:1908 · E3-A 36:131 ·
/// E3-D 36:264. 모두 허브 팝업(제목 · 설명 · 취소 · 확인) 한 생김이다.
class MemberConfirmPopup extends StatelessWidget {
  const MemberConfirmPopup({
    super.key,
    required this.data,
    this.onCancelTap,
    this.onConfirmTap,
  });

  final MemberConfirmPopupData data;
  final VoidCallback? onCancelTap;
  final VoidCallback? onConfirmTap;

  @override
  Widget build(BuildContext context) {
    return FsPopup(
      title: data.titleText,
      hasContents: false,
      description: data.descriptionText,
      cancelText: data.cancelText,
      confirmText: data.confirmText,
      onCancel: onCancelTap,
      onConfirm: onConfirmTap,
    );
  }
}
