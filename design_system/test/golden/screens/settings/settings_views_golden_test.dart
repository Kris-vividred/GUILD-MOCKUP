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
    (
      'master_transfer_sheet_default',
      '19:946',
      852,
      const Scaffold(
        backgroundColor: FsColors.surfaceSecondary,
        body: Align(
          alignment: Alignment.bottomCenter,
          child: MasterTransferSheet(data: SettingsSamples.transfer),
        ),
      ),
    ),
    (
      'dissolve_blocked_view_default',
      '19:977',
      852,
      const DissolveBlockedView(data: SettingsSamples.dissolveBlocked),
    ),
    (
      'club_leave_popup_default',
      '19:1007',
      852,
      const Scaffold(
        backgroundColor: FsColors.surfaceSecondary,
        body: Center(child: MemberConfirmPopup(data: SettingsSamples.leave)),
      ),
    ),
    (
      'primary_club_view_default',
      '19:1052',
      852,
      const PrimaryClubView(data: SettingsSamples.primaryClub),
    ),
    (
      'club_setting_view_saved',
      '44:113',
      852,
      const ClubSettingView(data: SettingsSamples.settingSaved),
    ),
    (
      'club_info_edit_view_saved',
      '44:206',
      1023,
      ClubInfoEditView(data: SettingsSamples.infoEditSaved),
    ),
    (
      'primary_club_view_reserved',
      '44:396',
      852,
      const PrimaryClubView(data: SettingsSamples.primaryClubReserved),
    ),
    (
      'primary_club_cancel_popup_default',
      '44:435',
      852,
      const Scaffold(
        backgroundColor: FsColors.surfaceSecondary,
        body: Center(
          child: MemberConfirmPopup(data: SettingsSamples.primaryClubCancel),
        ),
      ),
    ),
    (
      'club_setting_view_reserved',
      '44:468',
      852,
      const ClubSettingView(data: SettingsSamples.settingReserved),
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
