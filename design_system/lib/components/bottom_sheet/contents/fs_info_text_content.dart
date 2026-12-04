import 'package:flutter/material.dart';

import '../../../theme/fs_tokens.dart';

/// 안내문 콘텐츠 — 약관·안내 문구용 단순 텍스트 블록.
class FsInfoTextContent extends StatelessWidget {
  const FsInfoTextContent({super.key, required this.text});

  final String text;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(
        vertical: FsSpacing.paddingContentsXl,
      ),
      child: Text(
        text,
        style: FsTypography.regularH11.copyWith(
          color: FsColors.contentsSecondary,
        ),
      ),
    );
  }
}
