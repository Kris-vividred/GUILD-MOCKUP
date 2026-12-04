import 'package:design_system/design_system.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../golden_helper.dart';

/// 크기 = 시안 프레임 높이 − 상태바 40, 폭 360.
/// 시트는 지도 대신 회색 바탕 아래쪽에 붙여 그린다 (pumpSheet 와 같은 무대).
Widget _sheet(Widget sheet) => Scaffold(
  backgroundColor: FsColors.surfaceSecondary,
  body: Align(alignment: Alignment.bottomCenter, child: sheet),
);

void main() {
  final cases = <(String, String, double, Widget)>[
    (
      'explore_list_view_default',
      '25:8',
      1047,
      const ExploreListView(data: ExploreSamples.list),
    ),
    (
      'club_map_view_region',
      '25:200',
      852,
      const ClubMapView(data: ExploreSamples.mapRegion),
    ),
    (
      'club_map_view_nation',
      '25:246',
      852,
      const ClubMapView(data: ExploreSamples.mapNation),
    ),
    (
      'store_select_sheet_default',
      '25:128',
      852,
      _sheet(const StoreSelectSheet(data: ExploreSamples.storeSelect)),
    ),
    (
      'store_club_sheet_default',
      '25:326',
      852,
      _sheet(const StoreClubSheet(data: ExploreSamples.storeClub)),
    ),
    (
      'region_info_sheet_default',
      '25:394',
      852,
      _sheet(const RegionInfoSheet(data: ExploreSamples.regionInfo)),
    ),
    (
      'no_agit_club_sheet_default',
      '27:8',
      852,
      _sheet(const NoAgitClubSheet(data: ExploreSamples.noAgitClub)),
    ),
    (
      'club_detail_view_join',
      '27:61',
      852,
      const ClubDetailView(data: ExploreSamples.clubDetailJoin),
    ),
    (
      'club_detail_view_member',
      '27:289',
      852,
      const ClubDetailView(data: ExploreSamples.clubDetailMember),
    ),
    (
      'club_detail_view_requested',
      '41:568',
      852,
      const ClubDetailView(data: ExploreSamples.clubDetailRequested),
    ),
    (
      'join_confirm_sheet_default',
      '27:199',
      852,
      _sheet(const JoinConfirmSheet(data: ExploreSamples.joinConfirm)),
    ),
    (
      'cancel_request_popup_default',
      '41:643',
      852,
      const Scaffold(
        backgroundColor: FsColors.surfaceSecondary,
        body: Center(
          child: CancelRequestPopup(data: ExploreSamples.cancelRequest),
        ),
      ),
    ),
    (
      'invite_code_sheet_default',
      '28:320',
      852,
      _sheet(const InviteCodeSheet(data: ExploreSamples.inviteCode)),
    ),
    (
      'invite_code_sheet_link',
      '28:371',
      852,
      _sheet(const InviteCodeSheet(data: ExploreSamples.inviteLink)),
    ),
    (
      'club_create_view_default',
      '28:112',
      1515,
      const ClubCreateView(data: ExploreSamples.clubCreate),
    ),
    (
      'club_create_view_blocked',
      '28:306',
      852,
      const ClubCreateView(
        data: ExploreSamples.clubCreate,
        state: ClubCreateState.blocked,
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
