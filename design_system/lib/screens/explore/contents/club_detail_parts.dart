import 'package:flutter/material.dart';

import '../../../theme/fs_tokens.dart';

/// 정보 표 한 줄 — 라벨 · 값 (시안 '정보 행' 27:83).
class InfoRowData {
  const InfoRowData({required this.labelText, required this.valueText});

  final String labelText;
  final String valueText;
}

/// 정보 표 — 클럽 상세 본문 · 가입 확인 시트 요약 박스.
///
/// 줄마다 아래 테두리 border/secondary, 라벨 칸 80.
class InfoTable extends StatelessWidget {
  const InfoTable({super.key, required this.rowList});

  final List<InfoRowData> rowList;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        for (final row in rowList)
          Container(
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
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(
                  // 시안 라벨 칸 80 (토큰 대기)
                  width: 80,
                  child: Text(
                    row.labelText,
                    style: FsTypography.mediumC1.copyWith(
                      color: FsColors.contentsSecondary,
                    ),
                  ),
                ),
                const SizedBox(width: FsSpacing.gapContents2xl),
                Expanded(
                  child: Text(
                    row.valueText,
                    style: FsTypography.regularH11.copyWith(
                      color: FsColors.contentsPrimary,
                    ),
                  ),
                ),
              ],
            ),
          ),
      ],
    );
  }
}
