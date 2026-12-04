import 'package:design_system/design_system.dart';
import 'package:flutter/material.dart';

/// PC 에서는 폭 375 폰 프레임 안에 창 높이에 맞춰 축소해 보여 주고,
/// 모바일에서는 전체 화면으로 보여 준다 (02 flutter-publish 8장).
class PhoneFrame extends StatelessWidget {
  const PhoneFrame({super.key, required this.child});

  final Widget child;

  static const _phoneWidth = 375.0;
  static const _phoneHeight = 812.0;

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.sizeOf(context);
    if (size.width <= _phoneWidth * 1.4) return child;

    final scale = (size.height - 48) / _phoneHeight;
    return ColoredBox(
      color: FsColors.surfaceSecondary,
      child: Center(
        child: SizedBox(
          width: _phoneWidth * scale.clamp(0.0, 1.0),
          height: _phoneHeight * scale.clamp(0.0, 1.0),
          child: FittedBox(
            child: SizedBox(
              width: _phoneWidth,
              height: _phoneHeight,
              child: ClipRRect(
                borderRadius: BorderRadius.circular(FsRadius.xl),
                child: MediaQuery(
                  data: MediaQuery.of(
                    context,
                  ).copyWith(size: const Size(_phoneWidth, _phoneHeight)),
                  child: child,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
