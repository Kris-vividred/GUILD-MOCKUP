import 'package:flutter/material.dart';

import '../../../components/chips/fs_chips.dart';
import '../../../theme/fs_tokens.dart';

/// 순위 한 줄 — 시안 '순위 행' (19:1135 등).
class RankRowData {
  const RankRowData({
    required this.rankText,
    required this.changeText,
    required this.clubName,
    this.subText,
    required this.scoreText,
    this.emblemCaptionText,
    this.isTopRank = false,
    this.isHighlighted = false,
  });

  final String rankText;

  /// 등락 — '–' · '↑6' · '↓1' · 'NEW'
  final String changeText;
  final String clubName;
  final String? subText;
  final String scoreText;

  /// 엠블럼 아래 작은 글자 (예: '2025년 1위')
  final String? emblemCaptionText;

  /// 1~3위 — 순위를 원 배지로 그린다
  final bool isTopRank;

  /// 우리 클럽 — 회색 바탕 · 둥근 모서리
  final bool isHighlighted;
}

/// 순위 행.
class RankRow extends StatelessWidget {
  const RankRow({super.key, required this.data, this.onTap});

  final RankRowData data;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final hi = data.isHighlighted;
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: Container(
        padding: EdgeInsets.symmetric(
          horizontal: hi ? FsSpacing.paddingContentsXs : 0,
          vertical: FsSpacing.paddingContentsXs,
        ),
        decoration: BoxDecoration(
          color: hi ? FsColors.contentsMuted : null,
          borderRadius: hi ? BorderRadius.circular(FsRadius.md) : null,
          border: hi
              ? null
              : const Border(
                  bottom: BorderSide(
                    color: FsColors.borderSecondary,
                    width: FsStroke.default_,
                  ),
                ),
        ),
        child: Row(
          children: [
            SizedBox(
              width: 22,
              child: data.isTopRank
                  ? RankCircle(text: data.rankText, size: 22)
                  : Text(
                      data.rankText,
                      textAlign: TextAlign.center,
                      style: FsTypography.boldH12.copyWith(
                        color: FsColors.contentsPrimary,
                      ),
                    ),
            ),
            const SizedBox(width: FsSpacing.gapContentsLg),
            SizedBox(
              width: 26,
              child: Text(
                data.changeText,
                textAlign: TextAlign.center,
                style: FsTypography.regularC3L13.copyWith(
                  color: FsColors.contentsSecondary,
                ),
              ),
            ),
            const SizedBox(width: FsSpacing.gapContentsLg),
            Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  width: 32,
                  height: 32,
                  decoration: BoxDecoration(
                    // 시안: 강조 행에서도 gray/100 (바탕과 같은 색)
                    color: FsColors.contentsMuted,
                    borderRadius: BorderRadius.circular(FsRadius.md),
                  ),
                ),
                if (data.emblemCaptionText != null) ...[
                  const SizedBox(height: FsSpacing.gapContentsXs),
                  Text(
                    data.emblemCaptionText!,
                    style: FsTypography.regularC3L13.copyWith(
                      color: FsColors.contentsSecondary,
                    ),
                  ),
                ],
              ],
            ),
            const SizedBox(width: FsSpacing.gapContentsLg),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    data.clubName,
                    style: FsTypography.boldH12.copyWith(
                      color: FsColors.contentsPrimary,
                    ),
                  ),
                  if (data.subText != null) ...[
                    const SizedBox(height: FsSpacing.gapContentsXs),
                    Text(
                      data.subText!,
                      style: FsTypography.regularC3L13.copyWith(
                        color: FsColors.contentsSecondary,
                      ),
                    ),
                  ],
                ],
              ),
            ),
            const SizedBox(width: FsSpacing.gapContentsLg),
            Text(
              data.scoreText,
              style: FsTypography.boldH6.copyWith(
                color: FsColors.contentsPrimary,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// 순위 원 배지 — 시안 1~3위 (gray/200 원 · regular/c3).
class RankCircle extends StatelessWidget {
  const RankCircle({super.key, required this.text, this.size = 20});

  final String text;
  final double size;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: const BoxDecoration(
        color: FsColors.borderSecondary,
        shape: BoxShape.circle,
      ),
      alignment: Alignment.center,
      child: Text(
        text,
        style: FsTypography.regularC3L13.copyWith(
          color: FsColors.contentsPrimary,
        ),
      ),
    );
  }
}

/// 칩 줄 — 기간 칩 · 세로선 · 달 칩 (시안 '칩 줄').
class RankingChipRow extends StatelessWidget {
  const RankingChipRow({
    super.key,
    this.firstChipList = const [],
    this.firstSelectedIndex = 0,
    this.secondChipList = const [],
    this.secondSelectedIndex = 0,
    this.onFirstTap,
    this.onSecondTap,
  });

  final List<String> firstChipList;
  final int firstSelectedIndex;
  final List<String> secondChipList;
  final int secondSelectedIndex;
  final ValueChanged<int>? onFirstTap;
  final ValueChanged<int>? onSecondTap;

  List<Widget> _chips(
    List<String> list,
    int selected,
    ValueChanged<int>? onTap,
  ) => [
    for (var i = 0; i < list.length; i++) ...[
      if (i > 0) const SizedBox(width: FsSpacing.gapContentsLg),
      FsFilter(
        state: i == selected ? FsFilterState.sel : FsFilterState.nor,
        chipsTextA: list[i],
        hasChipsTextB: false,
        hasSymbol: false,
        onTap: onTap == null ? null : () => onTap(i),
      ),
    ],
  ];

  @override
  Widget build(BuildContext context) {
    final both = firstChipList.isNotEmpty && secondChipList.isNotEmpty;
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: [
          ..._chips(firstChipList, firstSelectedIndex, onFirstTap),
          if (both) ...[
            const SizedBox(width: FsSpacing.gapContentsLg),
            Container(width: 1, height: 20, color: FsColors.borderSecondary),
            const SizedBox(width: FsSpacing.gapContentsLg),
          ],
          ..._chips(secondChipList, secondSelectedIndex, onSecondTap),
        ],
      ),
    );
  }
}

/// 점선 테두리 상자 — 시안 '준비 중' 타일 · 엠블럼 자리 (border-dashed).
class DashedBox extends StatelessWidget {
  const DashedBox({
    super.key,
    required this.color,
    required this.borderColor,
    this.radius = FsRadius.md,
    this.width,
    this.height,
    this.child,
  });

  final Color color;
  final Color borderColor;
  final double radius;
  final double? width;
  final double? height;
  final Widget? child;

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      painter: _DashedPainter(
        color: color,
        borderColor: borderColor,
        radius: radius,
      ),
      child: SizedBox(
        width: width,
        height: height,
        child: Center(child: child),
      ),
    );
  }
}

class _DashedPainter extends CustomPainter {
  _DashedPainter({
    required this.color,
    required this.borderColor,
    required this.radius,
  });

  final Color color;
  final Color borderColor;
  final double radius;

  @override
  void paint(Canvas canvas, Size size) {
    const stroke = FsStroke.default_;
    final rect = RRect.fromRectAndRadius(
      Offset.zero & size,
      Radius.circular(radius),
    );
    canvas.drawRRect(rect, Paint()..color = color);
    final path = Path()..addRRect(rect.deflate(stroke / 2));
    final paint = Paint()
      ..color = borderColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = stroke;
    // 시안 dashed — 선 2 · 빈칸 2
    const dash = 2.0;
    for (final metric in path.computeMetrics()) {
      var d = 0.0;
      while (d < metric.length) {
        canvas.drawPath(metric.extractPath(d, d + dash), paint);
        d += dash * 2;
      }
    }
  }

  @override
  bool shouldRepaint(_DashedPainter old) =>
      old.color != color ||
      old.borderColor != borderColor ||
      old.radius != radius;
}
