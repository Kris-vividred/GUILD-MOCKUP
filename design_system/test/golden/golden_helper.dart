import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:design_system/design_system.dart';

/// 화면 폭 360 기준 (02 flutter-publish 5장) 으로 화면 뷰를 그린다.
const goldenScreenSize = Size(360, 800);

Future<void> pumpScreen(
  WidgetTester tester,
  Widget child, {
  Size size = goldenScreenSize,
  bool settle = true,
}) async {
  tester.view.physicalSize = size;
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  await tester.pumpWidget(
    MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(fontFamily: FsTypography.family),
      home: child,
    ),
  );
  // 끝없는 애니메이션(로딩 스피너)은 pumpAndSettle 이 끝나지 않아 한 프레임만 찍는다
  if (settle) {
    await tester.pumpAndSettle();
  } else {
    await tester.pump();
  }
}

/// 바텀시트 화면 뷰 — 회색 바탕 아래쪽에 시트를 붙여 그린다.
Future<void> pumpSheet(WidgetTester tester, Widget sheet) => pumpScreen(
  tester,
  Scaffold(
    backgroundColor: FsColors.surfaceSecondary,
    body: Align(alignment: Alignment.bottomCenter, child: sheet),
  ),
);

/// 팝업 화면 뷰 — 회색 바탕 가운데에 팝업을 그린다.
/// [settle] 을 끄면 애니메이션을 기다리지 않는다 (ProgressPopupView 스피너).
Future<void> pumpPopup(
  WidgetTester tester,
  Widget popup, {
  bool settle = true,
}) => pumpScreen(
  tester,
  Scaffold(
    backgroundColor: FsColors.surfaceSecondary,
    body: Center(child: popup),
  ),
  settle: settle,
);

/// 리포트 섹션 화면 뷰 — 흰 바탕 위에서 위부터 그린다 (360 폭).
Future<void> pumpSection(WidgetTester tester, Widget section) => pumpScreen(
  tester,
  Scaffold(
    backgroundColor: FsColors.surfacePrimary,
    body: SingleChildScrollView(child: section),
  ),
);

/// 사진(PNG)이 있는 화면 뷰 — 그린 뒤 Image 를 실제로 읽어 들이고 다시 그린다.
/// (테스트에서는 이미지 디코딩이 비동기라 그냥 찍으면 빈칸으로 남는다.)
Future<void> pumpScreenWithImages(
  WidgetTester tester,
  Widget child, {
  Size size = goldenScreenSize,
}) async {
  await pumpScreen(tester, child, size: size);
  await tester.runAsync(() async {
    for (final element in find.byType(Image).evaluate()) {
      final image = element.widget as Image;
      await precacheImage(image.image, element);
    }
  });
  await tester.pumpAndSettle();
}
