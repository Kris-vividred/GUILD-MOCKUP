import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../theme/fs_tokens.dart';

/// 로딩 팝업 — **예외 케이스, PopupDefault 가 아니다.** 콘솔 Examples 의 PopupProgress.
///
/// 324 · px 18 · py 40 · 스피너 60 → gap 20 → "1/31"(bold/h2 + Regular) → gap 10 →
/// 설명(reg/h8). 전부 가운데 정렬, 버튼 없음. [FsPopup.present] 로 띄운다.
class FsPopupProgress extends StatelessWidget {
  const FsPopupProgress({
    super.key,
    required this.current,
    required this.total,
    this.description,
  });

  final int current;
  final int total;
  final String? description;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 324,
      decoration: BoxDecoration(
        color: FsColors.surfacePrimary,
        borderRadius: BorderRadius.circular(FsRadius.xl),
      ),
      padding: const EdgeInsets.symmetric(
        horizontal: FsSpacing.paddingGlobal,
        vertical: FsSpacing.paddingScreenBottom, // 40
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          const _LoadingSpinner(),
          const SizedBox(height: FsSpacing.gapContainerSm),
          Text.rich(
            TextSpan(
              children: [
                TextSpan(
                  text: '$current',
                  style: FsTypography.boldH2.copyWith(
                    color: FsColors.contentsPrimary,
                  ),
                ),
                TextSpan(
                  // 분모는 Regular — 시안이 한 줄 안에서 굵기를 나눠 뒀다
                  text: '/$total',
                  style: FsTypography.boldH2.copyWith(
                    color: FsColors.contentsPrimary,
                    fontWeight: FontWeight.w400,
                  ),
                ),
              ],
            ),
            textAlign: TextAlign.center,
          ),
          if (description != null) ...[
            const SizedBox(height: FsSpacing.gapContentsXl),
            Text(
              description!,
              textAlign: TextAlign.center,
              style: FsTypography.regularH8.copyWith(
                color: FsColors.contentsPrimary,
              ),
            ),
          ],
        ],
      ),
    );
  }
}

/// 시안 SVG(`assets/images/popup/loading.svg`, 60×60, stroke 6)를 그대로 쓰고
/// 회전만 코드로 준다 — 시안에는 정지 이미지만 있다.
class _LoadingSpinner extends StatefulWidget {
  const _LoadingSpinner();

  @override
  State<_LoadingSpinner> createState() => _LoadingSpinnerState();
}

class _LoadingSpinnerState extends State<_LoadingSpinner>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 1200),
  )..repeat();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return RotationTransition(
      turns: _controller,
      child: SvgPicture.asset(
        'assets/images/popup/loading.svg',
        width: 60,
        height: 60,
      ),
    );
  }
}
