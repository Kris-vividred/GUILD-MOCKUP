import 'package:design_system/design_system.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../golden_helper.dart';

/// 크기 = 시안 프레임 높이 − 상태바 40, 폭 360.
void main() {
  final cases = <(String, String, double, Widget)>[
    (
      'club_home_view_default',
      '18:130',
      1263,
      const ClubHomeView(data: ClubSamples.home),
    ),
    (
      'club_notice_popup_default',
      '18:220',
      812,
      const Scaffold(
        backgroundColor: FsColors.surfaceSecondary,
        body: Center(child: ClubNoticePopup(data: ClubSamples.notice)),
      ),
    ),
    (
      'club_switch_sheet_default',
      '18:339',
      812,
      const Scaffold(
        backgroundColor: FsColors.surfaceSecondary,
        body: Align(
          alignment: Alignment.bottomCenter,
          child: ClubSwitchSheet(data: ClubSamples.clubSwitch),
        ),
      ),
    ),
    (
      'notice_write_view_default',
      '18:394',
      860,
      const NoticeWriteView(data: ClubSamples.noticeWrite),
    ),
    (
      'notice_delete_popup_default',
      '36:938',
      860,
      const Scaffold(
        backgroundColor: FsColors.surfaceSecondary,
        body: Center(child: NoticeDeletePopup(data: ClubSamples.noticeDelete)),
      ),
    ),
    (
      'club_home_view_posted',
      '43:715',
      1425,
      const ClubHomeView(data: ClubSamples.homePosted),
    ),
    (
      'notice_write_view_deleted',
      '43:870',
      860,
      const NoticeWriteView(data: ClubSamples.noticeWriteDeleted),
    ),
    (
      'club_switch_sheet_reserved',
      '43:925',
      812,
      const Scaffold(
        backgroundColor: FsColors.surfaceSecondary,
        body: Align(
          alignment: Alignment.bottomCenter,
          child: ClubSwitchSheet(data: ClubSamples.clubSwitchReserved),
        ),
      ),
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
