import 'dart:async';
import 'dart:io';

import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';

/// 골든 테스트에서 시안과 같은 글꼴로 그리도록 Spoqa Han Sans Neo 를 올린다.
/// (flutter test 기본 글꼴은 네모 칸 Ahem 이라 글자 비교가 안 된다.)
Future<void> testExecutable(FutureOr<void> Function() testMain) async {
  TestWidgetsFlutterBinding.ensureInitialized();
  final loader = FontLoader('SpoqaHanSansNeo');
  for (final w in ['Light', 'Regular', 'Medium', 'Bold']) {
    final bytes = File('lib/fonts/SpoqaHanSansNeo-$w.otf').readAsBytesSync();
    loader.addFont(Future.value(ByteData.view(bytes.buffer)));
  }
  await loader.load();

  // 허브 컴포넌트 일부가 Material 아이콘(Icons.check 등)을 써서 함께 올린다.
  final root = Platform.environment['FLUTTER_ROOT'];
  if (root != null) {
    final icons = File(
      '$root/bin/cache/artifacts/material_fonts/MaterialIcons-Regular.otf',
    ).readAsBytesSync();
    await (FontLoader(
      'MaterialIcons',
    )..addFont(Future.value(ByteData.view(icons.buffer)))).load();
  }
  await testMain();
}
