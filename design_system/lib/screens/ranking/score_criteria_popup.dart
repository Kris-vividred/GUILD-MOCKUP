import 'package:flutter/material.dart';

import '../../components/popup/fs_popup.dart';

/// H2-D 점수 기준 다이얼로그에 보이는 값 (화면 뷰 약속).
class ScoreCriteriaPopupData {
  const ScoreCriteriaPopupData({
    required this.titleText,
    required this.bodyText,
    required this.confirmText,
  });

  final String titleText;

  /// 여러 줄 — 줄바꿈(\n)으로 나눈다
  final String bodyText;
  final String confirmText;
}

/// H2-D 점수 기준 다이얼로그 — 시안 19:1644. 허브 FsPopup (확인 버튼 하나).
class ScoreCriteriaPopup extends StatelessWidget {
  const ScoreCriteriaPopup({super.key, required this.data, this.onConfirm});

  final ScoreCriteriaPopupData data;
  final VoidCallback? onConfirm;

  @override
  Widget build(BuildContext context) {
    return FsPopup(
      title: data.titleText,
      description: data.bodyText,
      hasContents: false,
      hasBtnCancel: false,
      confirmText: data.confirmText,
      onConfirm: onConfirm,
    );
  }
}
