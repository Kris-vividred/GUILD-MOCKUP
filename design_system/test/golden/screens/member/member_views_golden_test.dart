import 'package:design_system/design_system.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../golden_helper.dart';

/// 크기 = 시안 프레임 높이 − 상태바 40, 폭 360.
void main() {
  final cases = <(String, String, double, Widget)>[
    (
      'member_list_view_staff',
      '18:1281',
      911,
      const MemberListView(data: MemberSamples.list),
    ),
    (
      'member_list_view_member',
      '36:555',
      893,
      const MemberListView(data: MemberSamples.listMember),
    ),
    (
      'member_detail_sheet_default',
      '18:1506',
      852,
      const Scaffold(
        backgroundColor: FsColors.surfaceSecondary,
        body: Align(
          alignment: Alignment.bottomCenter,
          child: MemberDetailSheet(data: MemberSamples.detail),
        ),
      ),
    ),
    (
      // 시안처럼 시트 안쪽을 끝까지 펼친 모습 (헤더 56 제외)
      'member_detail_content_unrolled',
      '18:1506',
      1420,
      const Material(
        color: FsColors.surfacePrimary,
        child: Padding(
          padding: EdgeInsets.symmetric(
            horizontal: FsSpacing.paddingContainerSm,
          ),
          child: SingleChildScrollView(
            child: MemberDetailContent(data: MemberSamples.detail),
          ),
        ),
      ),
    ),
    (
      'join_request_view_default',
      '18:1947',
      852,
      const JoinRequestView(data: MemberSamples.joinRequest),
    ),
    (
      'member_manage_sheet_default',
      '18:1656',
      852,
      const Scaffold(
        backgroundColor: FsColors.surfaceSecondary,
        body: Align(
          alignment: Alignment.bottomCenter,
          child: MemberManageSheet(data: MemberSamples.manage),
        ),
      ),
    ),
    (
      'member_kick_popup_default',
      '18:1779',
      852,
      const Scaffold(
        backgroundColor: FsColors.surfaceSecondary,
        body: Center(child: MemberConfirmPopup(data: MemberSamples.kick)),
      ),
    ),
    (
      'member_transfer_popup_default',
      '18:1908',
      852,
      const Scaffold(
        backgroundColor: FsColors.surfaceSecondary,
        body: Center(
          child: MemberConfirmPopup(data: MemberSamples.transferMaster),
        ),
      ),
    ),
    (
      'member_appoint_popup_default',
      '36:131',
      852,
      const Scaffold(
        backgroundColor: FsColors.surfaceSecondary,
        body: Center(child: MemberConfirmPopup(data: MemberSamples.appoint)),
      ),
    ),
    (
      'member_dismiss_popup_default',
      '36:264',
      852,
      const Scaffold(
        backgroundColor: FsColors.surfaceSecondary,
        body: Center(child: MemberConfirmPopup(data: MemberSamples.dismiss)),
      ),
    ),
    (
      'member_report_sheet_default',
      '36:397',
      852,
      const Scaffold(
        backgroundColor: FsColors.surfaceSecondary,
        body: Align(
          alignment: Alignment.bottomCenter,
          child: ReportSheet(data: MemberSamples.report),
        ),
      ),
    ),
    (
      'join_request_view_new',
      '44:71',
      852,
      const JoinRequestView(data: MemberSamples.joinRequestNew),
    ),
    (
      'set_primary_popup_default',
      '44:498',
      852,
      const Scaffold(
        backgroundColor: FsColors.surfaceSecondary,
        body: Center(child: MemberConfirmPopup(data: MemberSamples.setPrimary)),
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
