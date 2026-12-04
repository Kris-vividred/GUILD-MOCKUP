import 'package:design_system/design_system.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../golden_helper.dart';

/// 크기 = 시안 프레임 높이 − 상태바 40, 폭 360.
void main() {
  final cases = <(String, String, double, Widget)>[
    (
      'club_setting_view_master',
      '19:82',
      852,
      const ClubSettingView(data: SettingsSamples.setting),
    ),
    (
      'club_setting_view_member',
      '36:681',
      852,
      const ClubSettingView(data: SettingsSamples.settingMember),
    ),
    (
      'club_info_edit_view_default',
      '19:225',
      1023,
      const ClubInfoEditView(data: SettingsSamples.infoEdit),
    ),
    (
      'base_store_view_default',
      '19:263',
      852,
      const BaseStoreView(data: SettingsSamples.baseStore),
    ),
    (
      'join_setting_view_default',
      '19:324',
      852,
      const JoinSettingView(data: SettingsSamples.joinSetting),
    ),
  ];
  for (final (name, node, frameHeight, view) in cases) {
    testWidgets('$name — $node', (tester) async {
      await pumpScreen(tester, view, size: Size(360, frameHeight - 40));
      await expectLater(
        find.byWidget(view),
        matchesGoldenFile('goldens/$name.png'),
      );
    });
  }
}
