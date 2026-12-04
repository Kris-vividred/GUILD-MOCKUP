import 'package:design_system/design_system.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import '../golden_helper.dart';

void main() {
  testWidgets('FsPickerMonth 상태 — 2251:3588', (tester) async {
    await pumpScreen(
      tester,
      Scaffold(
        backgroundColor: FsColors.surfacePrimary,
        body: Padding(
          padding: const EdgeInsets.all(FsSpacing.paddingContents2xl),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Default — 라이브러리처럼 이전만 갈 수 있음
              FsPickerMonth(onPrevTap: () {}),
              const SizedBox(height: FsSpacing.gapContainerSm),
              // Default — 양쪽 다 갈 수 있음
              FsPickerMonth(onPrevTap: () {}, onNextTap: () {}),
              const SizedBox(height: FsSpacing.gapContainerSm),
              // Disabled
              FsPickerMonth(
                state: FsPickerMonthState.disabled,
                onPrevTap: () {},
                onNextTap: () {},
              ),
            ],
          ),
        ),
      ),
      size: const Size(220, 160),
    );
    await expectLater(
      find.byType(Scaffold),
      matchesGoldenFile('goldens/fs_picker_month.png'),
    );
  });
}
