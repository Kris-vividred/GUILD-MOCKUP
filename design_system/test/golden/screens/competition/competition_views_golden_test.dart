import 'package:design_system/design_system.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../golden_helper.dart';

/// 크기 = 시안 프레임 높이 − 상태바 40, 폭 360.
void main() {
  final cases = <(String, String, double, Widget)>[
    (
      'competition_list_view_ongoing',
      '19:749',
      987,
      const CompetitionListView(data: CompetitionSamples.listOngoing),
    ),
    (
      'competition_list_view_ended',
      '19:856',
      1005,
      const CompetitionListView(data: CompetitionSamples.listEnded),
    ),
    (
      'competition_detail_view_default',
      '19:408',
      858,
      const CompetitionDetailView(data: CompetitionSamples.detail),
    ),
    (
      'competition_result_view_default',
      '19:486',
      858,
      const CompetitionResultView(data: CompetitionSamples.result),
    ),
    (
      'competition_create_view_default',
      '19:611',
      1448,
      const CompetitionCreateView(data: CompetitionSamples.create),
    ),
    (
      'competition_create_confirm_view_default',
      '19:655',
      858,
      const CompetitionCreateConfirmView(
        data: CompetitionSamples.createConfirm,
      ),
    ),
    (
      'competition_detail_view_member',
      '37:264',
      858,
      const CompetitionDetailView(data: CompetitionSamples.detailMember),
    ),
    (
      'competition_cancel_popup_default',
      '37:349',
      858,
      const Scaffold(
        backgroundColor: FsColors.surfaceSecondary,
        body: Center(
          child: CompetitionCancelPopup(data: CompetitionSamples.cancel),
        ),
      ),
    ),
    (
      'competition_share_sheet_default',
      '37:441',
      860,
      const Scaffold(
        backgroundColor: FsColors.surfaceSecondary,
        body: Align(
          alignment: Alignment.bottomCenter,
          child: CompetitionShareSheet(data: CompetitionSamples.share),
        ),
      ),
    ),
    (
      'competition_date_picker_default',
      '37:577',
      852,
      const Scaffold(
        backgroundColor: FsColors.surfaceSecondary,
        body: Center(
          child: CompetitionDatePicker(data: CompetitionSamples.datePicker),
        ),
      ),
    ),
    (
      'competition_option_menu_course',
      '37:841',
      852,
      const Scaffold(
        backgroundColor: FsColors.surfaceSecondary,
        body: Padding(
          // 시안 위치 — 코스 드롭다운 바로 아래 (x 18 · y 470, 상태바 40 뺌)
          padding: EdgeInsets.fromLTRB(18, 430, 16, 0),
          child: Align(
            alignment: Alignment.topCenter,
            child: CompetitionOptionMenu(
              optionList: CompetitionSamples.courseOptionList,
              selectedIndex: 0,
            ),
          ),
        ),
      ),
    ),
    (
      'competition_store_sheet_default',
      '37:981',
      852,
      const Scaffold(
        backgroundColor: FsColors.surfaceSecondary,
        body: Align(
          alignment: Alignment.bottomCenter,
          child: CompetitionStoreSheet(data: CompetitionSamples.storeSheet),
        ),
      ),
    ),
    (
      'competition_list_view_upcoming',
      '42:927',
      987,
      const CompetitionListView(data: CompetitionSamples.listUpcoming),
    ),
    (
      'competition_list_view_canceled',
      '42:1027',
      987,
      const CompetitionListView(data: CompetitionSamples.listCanceled),
    ),
    (
      'competition_detail_view_upcoming',
      '42:700',
      844,
      const Stack(
        children: [
          CompetitionDetailView(data: CompetitionSamples.detailUpcoming),
          Positioned(
            // 시안 메뉴 자리 — 오른쪽 16 · 위 55.5 (상태바 40 뺌)
            right: 16,
            top: 55.5,
            child: CompetitionMenuPopover(
              itemList: CompetitionSamples.upcomingMenuList,
            ),
          ),
        ],
      ),
    ),
    (
      'competition_detail_view_canceled',
      '42:1129',
      812,
      const CompetitionDetailView(data: CompetitionSamples.detailCanceled),
    ),
    (
      'competition_create_view_edit',
      '42:798',
      1367,
      const CompetitionCreateView(data: CompetitionSamples.edit),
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
