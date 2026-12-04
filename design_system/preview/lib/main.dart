import 'package:design_system/design_system.dart';
import 'package:flutter/material.dart';

import 'phone_frame.dart';
import 'routes.dart';

/// design_system 미리보기 앱 · Flutter Web 프로토타입.
/// 첫 화면은 #/screens (화면 뷰 리스트).
void main() => runApp(const PreviewApp());

class PreviewApp extends StatelessWidget {
  const PreviewApp({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultAssetBundle(
      bundle: FsAssetBundle(),
      child: MaterialApp(
        title: 'design_system preview',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          fontFamily: FsTypography.family,
          scaffoldBackgroundColor: FsColors.surfacePrimary,
          colorScheme: ColorScheme.fromSeed(seedColor: FsColors.actionPrimary),
        ),
        initialRoute: '/screens',
        onGenerateRoute: onGenerateRoute,
        builder: (context, child) => PhoneFrame(child: child!),
      ),
    );
  }
}
