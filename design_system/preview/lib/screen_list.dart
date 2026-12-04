import 'package:design_system/design_system.dart';
import 'package:flutter/material.dart';

/// 화면 뷰 리스트의 한 줄 (03 folder-rules 7장).
///
/// 번호_화면명 · 화면 뷰 · 상태 · Figma 노드 id · 프로토타입 경로 · 골든.
class ScreenEntry {
  const ScreenEntry({
    required this.number,
    required this.name,
    required this.menu,
    required this.screen,
    required this.viewName,
    required this.nodeId,
    required this.states,
    required this.builder,
    this.golden,
  });

  /// 번호 — 시안 프레임 번호. 시안에 번호가 없으면 메뉴 안 순서.
  final String number;

  /// 화면명 — 시안 프레임 이름 (없으면 APS 메뉴 제목).
  final String name;

  /// 메뉴 (snake_case) — 경로 #/{menu}/{screen}
  final String menu;

  /// 화면 (snake_case) — 경로 #/{menu}/{screen}
  final String screen;

  /// 화면 뷰 클래스 이름 (예: TimeSelectView)
  final String viewName;

  /// Figma 노드 id (FRIENDS-SCREEN-GUILD · Wireframe 2:8)
  final String nodeId;

  /// 그릴 수 있는 상태 — 첫 값이 기본. ?state= 로 연다.
  final List<String> states;

  /// 상태 이름으로 화면을 만든다.
  final Widget Function(BuildContext context, String state) builder;

  /// 골든 기준 이미지 경로 (없으면 null)
  final String? golden;

  String get title => '${number}_$name';
  String get path => '/$menu/$screen';
}

/// ?state= 값 → 화면 상태.
ViewState viewStateOf(String state) =>
    state == 'empty' ? ViewState.empty : ViewState.loaded;

/// 메뉴 표시 이름 (클럽 앱 IA 기준).
const menuTitles = <String, String>{
  'common': '공통 · 홈',
  'ranking': '랭킹',
  'explore': '탐색 · 가입',
  'club_home': '내 클럽 홈',
  'competition': '대회',
  'club_ranking': '내부 랭킹',
  'member': '멤버',
  'settings': '설정',
  'share': '공유 · 신고',
};

/// 퍼블한 화면 뷰 — 화면 하나당 한 줄.
/// 화면 뷰를 퍼블하면 여기에 추가한다 (/publish-screen 6단계).
final screenList = <ScreenEntry>[
  ScreenEntry(
    number: 'H1',
    name: '공통 홈',
    menu: 'common',
    screen: 'common_home',
    viewName: 'CommonHomeView',
    nodeId: '18:2035',
    states: const ['default', 'no_club', 'new_notice'],
    golden: 'test/golden/screens/common/goldens/common_home_view_default.png',
    builder: (context, state) => Scaffold(
      body: SafeArea(
        bottom: false,
        child: CommonHomeView(
          data: switch (state) {
            'no_club' => CommonSamples.noClub,
            'new_notice' => CommonSamples.newNotice,
            _ => CommonSamples.home,
          },
          onBackTap: () => Navigator.of(context).maybePop(),
          onAlarmTap: () =>
              Navigator.of(context).pushNamed('/common/notification_list'),
          onViewAllTap: () =>
              Navigator.of(context).pushNamed('/ranking/ranking'),
          onPrimaryClubTap: () =>
              Navigator.of(context).pushNamed('/club_home/club_home'),
        ),
      ),
    ),
  ),
  ScreenEntry(
    number: 'B3',
    name: '알림 목록',
    menu: 'common',
    screen: 'notification_list',
    viewName: 'NotificationListView',
    nodeId: '18:2262',
    states: const ['default', 'empty'],
    golden:
        'test/golden/screens/common/goldens/notification_list_view_default.png',
    builder: (context, state) => _stage(
      context,
      NotificationListView(
        data: state == 'empty'
            ? CommonSamples.notificationListEmpty
            : CommonSamples.notificationList,
        viewState: viewStateOf(state),
        onBackTap: () => Navigator.of(context).maybePop(),
        onSettingTap: () =>
            Navigator.of(context).pushNamed('/common/notification_setting'),
      ),
    ),
  ),
  ScreenEntry(
    number: 'B3-1',
    name: '알림 설정',
    menu: 'common',
    screen: 'notification_setting',
    viewName: 'NotificationSettingView',
    nodeId: '18:2311',
    states: const ['default'],
    golden:
        'test/golden/screens/common/goldens/notification_setting_view_default.png',
    builder: (context, _) => _stage(
      context,
      NotificationSettingView(
        data: CommonSamples.notificationSetting,
        onBackTap: () => Navigator.of(context).maybePop(),
      ),
    ),
  ),
  ScreenEntry(
    number: 'B4',
    name: '내 클럽 빈 상태',
    menu: 'common',
    screen: 'my_club_empty',
    viewName: 'MyClubEmptyView',
    nodeId: '18:2352',
    states: const ['default', 'waiting'],
    golden: 'test/golden/screens/common/goldens/my_club_empty_view_default.png',
    builder: (context, state) => _stage(
      context,
      MyClubEmptyView(
        data: state == 'waiting'
            ? CommonSamples.myClubWaiting
            : CommonSamples.myClubEmpty,
        onBackTap: () => Navigator.of(context).maybePop(),
        onAlarmTap: () =>
            Navigator.of(context).pushNamed('/common/notification_list'),
      ),
    ),
  ),
  ScreenEntry(
    number: 'H2',
    name: '랭킹',
    menu: 'ranking',
    screen: 'ranking',
    viewName: 'RankingView',
    nodeId: '19:1073',
    states: const ['monthly', 'yearly', 'region', 'region_preparing'],
    golden:
        'test/golden/screens/ranking/goldens/ranking_view_national_monthly.png',
    builder: (context, state) => _stage(
      context,
      RankingView(
        data: switch (state) {
          'yearly' => RankingSamples.nationalYearly,
          'region' => RankingSamples.regionRanking,
          'region_preparing' => RankingSamples.regionPreparing,
          _ => RankingSamples.nationalMonthly,
        },
        viewState: state == 'region_preparing'
            ? ViewState.empty
            : ViewState.loaded,
        onBackTap: () => Navigator.of(context).maybePop(),
        onAlarmTap: () =>
            Navigator.of(context).pushNamed('/common/notification_list'),
        onTabTap: (i) => _replace(context, switch (i) {
          1 => '/ranking/ranking?state=region',
          2 => '/ranking/region_top',
          _ => '/ranking/ranking',
        }),
        onPeriodTap: (i) => _replace(
          context,
          i == 1 ? '/ranking/ranking?state=yearly' : '/ranking/ranking',
        ),
        onCriteriaTap: () => _showScoreCriteria(context),
      ),
    ),
  ),
  ScreenEntry(
    number: 'C3-1',
    name: '지역 1위 모음',
    menu: 'ranking',
    screen: 'region_top',
    viewName: 'RegionTopView',
    nodeId: '19:1494',
    states: const ['default'],
    golden: 'test/golden/screens/ranking/goldens/region_top_view_default.png',
    builder: (context, _) => _stage(
      context,
      RegionTopView(
        data: RankingSamples.regionTop,
        onBackTap: () => Navigator.of(context).maybePop(),
        onAlarmTap: () =>
            Navigator.of(context).pushNamed('/common/notification_list'),
        onTabTap: (i) => _replace(
          context,
          i == 1 ? '/ranking/ranking?state=region' : '/ranking/ranking',
        ),
      ),
    ),
  ),
  ScreenEntry(
    number: 'H2-D',
    name: '점수 기준 다이얼로그',
    menu: 'ranking',
    screen: 'score_criteria',
    viewName: 'ScoreCriteriaPopup',
    nodeId: '19:1644',
    states: const ['default'],
    golden:
        'test/golden/screens/ranking/goldens/score_criteria_popup_default.png',
    builder: (context, _) => PopupStage(
      popup: ScoreCriteriaPopup(
        data: RankingSamples.scoreCriteria,
        onConfirm: () => Navigator.of(context).maybePop(),
      ),
    ),
  ),
  ScreenEntry(
    number: 'A1',
    name: '클럽 탐색',
    menu: 'explore',
    screen: 'explore_list',
    viewName: 'ExploreListView',
    nodeId: '25:8',
    states: const ['default'],
    golden: 'test/golden/screens/explore/goldens/explore_list_view_default.png',
    builder: (context, _) => _stage(
      context,
      ExploreListView(
        data: ExploreSamples.list,
        onBackTap: () => Navigator.of(context).maybePop(),
        onSegmentTap: (i) {
          if (i == 1) _replace(context, '/explore/club_map?state=nation');
        },
        onAlarmTap: () =>
            Navigator.of(context).pushNamed('/common/notification_list'),
        onCreateClubTap: () =>
            Navigator.of(context).pushNamed('/explore/club_create'),
        onInviteCodeTap: () => _showSheet(
          context,
          (sheetContext) => _InviteCodeDemo(sheetContext: sheetContext),
        ),
        onChangeStoreTap: () => _showSheet(
          context,
          (sheetContext) => StoreSelectSheet(
            data: ExploreSamples.storeSelect,
            onCloseTap: () => Navigator.of(sheetContext).pop(),
            onStoreTap: (_) => Navigator.of(sheetContext).pop(),
          ),
        ),
        onStoreClubTap: (_) => Navigator.of(
          context,
        ).pushNamed('/explore/club_detail?state=member'),
        onPopularClubTap: (_) =>
            Navigator.of(context).pushNamed('/explore/club_detail'),
        onNavBackTap: () => Navigator.of(context).maybePop(),
      ),
    ),
  ),
  ScreenEntry(
    number: 'A1-S',
    name: '기준 매장 바꾸기 시트',
    menu: 'explore',
    screen: 'store_select',
    viewName: 'StoreSelectSheet',
    nodeId: '25:128',
    states: const ['default'],
    golden:
        'test/golden/screens/explore/goldens/store_select_sheet_default.png',
    builder: (context, _) => SheetStage(
      sheet: StoreSelectSheet(
        data: ExploreSamples.storeSelect,
        onCloseTap: () => Navigator.of(context).maybePop(),
      ),
    ),
  ),
  ScreenEntry(
    number: 'A1-1',
    name: '클럽 지도',
    menu: 'explore',
    screen: 'club_map',
    viewName: 'ClubMapView',
    nodeId: '25:200',
    states: const ['region', 'nation'],
    golden: 'test/golden/screens/explore/goldens/club_map_view_region.png',
    builder: (context, state) {
      final isNation = state == 'nation';
      return _stage(
        context,
        ClubMapView(
          data: isNation ? ExploreSamples.mapNation : ExploreSamples.mapRegion,
          onBackTap: () => Navigator.of(context).maybePop(),
          onSegmentTap: (i) {
            if (i == 0) _replace(context, '/explore/explore_list');
          },
          onTopChipTap: (i) {
            if (isNation && i == 1) {
              _showSheet(
                context,
                (sheetContext) => NoAgitClubSheet(
                  data: ExploreSamples.noAgitClub,
                  onCloseTap: () => Navigator.of(sheetContext).pop(),
                ),
              );
            } else if (isNation) {
              _replace(context, '/explore/club_map?state=region');
            } else if (i == 1) {
              _replace(context, '/explore/club_map?state=nation');
            } else {
              _showSheet(
                context,
                (sheetContext) => RegionInfoSheet(
                  data: ExploreSamples.regionInfo,
                  onCloseTap: () => Navigator.of(sheetContext).pop(),
                ),
              );
            }
          },
          onStoreMarkerTap: (_) => _showSheet(
            context,
            (sheetContext) => StoreClubSheet(
              data: ExploreSamples.storeClub,
              onCloseTap: () => Navigator.of(sheetContext).pop(),
            ),
          ),
          onRegionMarkerTap: (_) =>
              _replace(context, '/explore/club_map?state=region'),
        ),
      );
    },
  ),
  ScreenEntry(
    number: 'A1-1a',
    name: '매장 클럽 시트',
    menu: 'explore',
    screen: 'store_club',
    viewName: 'StoreClubSheet',
    nodeId: '25:326',
    states: const ['default'],
    golden: 'test/golden/screens/explore/goldens/store_club_sheet_default.png',
    builder: (context, _) => SheetStage(
      sheet: StoreClubSheet(
        data: ExploreSamples.storeClub,
        onCloseTap: () => Navigator.of(context).maybePop(),
      ),
    ),
  ),
  ScreenEntry(
    number: 'A1-1b',
    name: '지역 정보 시트',
    menu: 'explore',
    screen: 'region_info',
    viewName: 'RegionInfoSheet',
    nodeId: '25:394',
    states: const ['default'],
    golden: 'test/golden/screens/explore/goldens/region_info_sheet_default.png',
    builder: (context, _) => SheetStage(
      sheet: RegionInfoSheet(
        data: ExploreSamples.regionInfo,
        onCloseTap: () => Navigator.of(context).maybePop(),
      ),
    ),
  ),
  ScreenEntry(
    number: 'A1-1c',
    name: '아지트 없는 클럽 시트',
    menu: 'explore',
    screen: 'no_agit_club',
    viewName: 'NoAgitClubSheet',
    nodeId: '27:8',
    states: const ['default'],
    golden:
        'test/golden/screens/explore/goldens/no_agit_club_sheet_default.png',
    builder: (context, _) => SheetStage(
      sheet: NoAgitClubSheet(
        data: ExploreSamples.noAgitClub,
        onCloseTap: () => Navigator.of(context).maybePop(),
      ),
    ),
  ),
  ScreenEntry(
    number: 'A2',
    name: '클럽 상세',
    menu: 'explore',
    screen: 'club_detail',
    viewName: 'ClubDetailView',
    nodeId: '27:61',
    states: const ['join', 'member', 'requested'],
    golden: 'test/golden/screens/explore/goldens/club_detail_view_join.png',
    builder: (context, state) => _stage(
      context,
      ClubDetailView(
        data: switch (state) {
          'member' => ExploreSamples.clubDetailMember,
          'requested' => ExploreSamples.clubDetailRequested,
          _ => ExploreSamples.clubDetailJoin,
        },
        onBackTap: () => Navigator.of(context).maybePop(),
        onShareTap: () => _showSheet(
          context,
          (sheetContext) => ShareSheet(
            data: ShareSamples.share,
            onCloseTap: () => Navigator.of(sheetContext).pop(),
            onCopyLinkTap: () {
              Navigator.of(sheetContext).pop();
              Navigator.of(context).pushNamed('/share/share_preview');
            },
          ),
        ),
        onMenuTap: () => _showSheet(
          context,
          (sheetContext) =>
              _ReportSheetDemo(onClose: () => Navigator.of(sheetContext).pop()),
        ),
        onPrimaryTap: switch (state) {
          'member' => () => Navigator.of(
            context,
          ).pushNamed('/common/common_home'),
          'requested' => null,
          _ => () => _showSheet(
            context,
            (sheetContext) => JoinConfirmSheet(
              data: ExploreSamples.joinConfirm,
              onCloseTap: () => Navigator.of(sheetContext).pop(),
              onCancelTap: () => Navigator.of(sheetContext).pop(),
              onConfirmTap: () {
                Navigator.of(sheetContext).pop();
                _replace(context, '/explore/club_detail?state=requested');
              },
            ),
          ),
        },
        onCancelRequestTap: () => showDialog<void>(
          context: context,
          builder: (dialogContext) => Center(
            child: CancelRequestPopup(
              data: ExploreSamples.cancelRequest,
              onCancelTap: () => Navigator.of(dialogContext).pop(),
              onConfirmTap: () {
                Navigator.of(dialogContext).pop();
                _replace(context, '/explore/club_detail');
              },
            ),
          ),
        ),
      ),
    ),
  ),
  ScreenEntry(
    number: 'A2-1',
    name: '가입 신청 확인 시트',
    menu: 'explore',
    screen: 'join_confirm',
    viewName: 'JoinConfirmSheet',
    nodeId: '27:199',
    states: const ['default'],
    golden:
        'test/golden/screens/explore/goldens/join_confirm_sheet_default.png',
    builder: (context, _) => SheetStage(
      sheet: JoinConfirmSheet(
        data: ExploreSamples.joinConfirm,
        onCloseTap: () => Navigator.of(context).maybePop(),
        onCancelTap: () => Navigator.of(context).maybePop(),
      ),
    ),
  ),
  ScreenEntry(
    number: 'A2-C',
    name: '가입 신청 취소 확인',
    menu: 'explore',
    screen: 'cancel_request',
    viewName: 'CancelRequestPopup',
    nodeId: '41:643',
    states: const ['default'],
    golden:
        'test/golden/screens/explore/goldens/cancel_request_popup_default.png',
    builder: (context, _) => PopupStage(
      popup: CancelRequestPopup(
        data: ExploreSamples.cancelRequest,
        onCancelTap: () => Navigator.of(context).maybePop(),
        onConfirmTap: () => Navigator.of(context).maybePop(),
      ),
    ),
  ),
  ScreenEntry(
    number: 'A4',
    name: '초대 코드로 가입 시트',
    menu: 'explore',
    screen: 'invite_code',
    viewName: 'InviteCodeSheet',
    nodeId: '28:320',
    states: const ['default', 'link'],
    golden: 'test/golden/screens/explore/goldens/invite_code_sheet_default.png',
    builder: (context, state) => SheetStage(
      sheet: InviteCodeSheet(
        data: state == 'link'
            ? ExploreSamples.inviteLink
            : ExploreSamples.inviteCode,
        onCloseTap: () => Navigator.of(context).maybePop(),
        onPrimaryTap: () => Navigator.of(context).maybePop(),
      ),
    ),
  ),
  ScreenEntry(
    number: 'A4-L',
    name: '초대 링크로 진입',
    menu: 'explore',
    screen: 'invite_link',
    viewName: 'InviteCodeSheet',
    nodeId: '28:371',
    states: const ['default'],
    golden: 'test/golden/screens/explore/goldens/invite_code_sheet_link.png',
    builder: (context, _) => SheetStage(
      sheet: InviteCodeSheet(
        data: ExploreSamples.inviteLink,
        onCloseTap: () => Navigator.of(context).maybePop(),
        onPrimaryTap: () => Navigator.of(context).maybePop(),
      ),
    ),
  ),
  ScreenEntry(
    number: 'A3',
    name: '클럽 만들기',
    menu: 'explore',
    screen: 'club_create',
    viewName: 'ClubCreateView',
    nodeId: '28:112',
    states: const ['default', 'blocked'],
    golden: 'test/golden/screens/explore/goldens/club_create_view_default.png',
    builder: (context, state) => _stage(
      context,
      ClubCreateView(
        data: ExploreSamples.clubCreate,
        state: state == 'blocked'
            ? ClubCreateState.blocked
            : ClubCreateState.default_,
        onBackTap: () => Navigator.of(context).maybePop(),
        onBrowseTap: () => _replace(context, '/explore/explore_list'),
      ),
    ),
  ),
  ScreenEntry(
    number: 'B1',
    name: '내 클럽 홈',
    menu: 'club_home',
    screen: 'club_home',
    viewName: 'ClubHomeView',
    nodeId: '18:130',
    // posted — B1-P 43:715 공지 올린 직후 (토스트)
    states: const ['default', 'member', 'posted'],
    golden: 'test/golden/screens/club_home/goldens/club_home_view_default.png',
    builder: (context, state) => _stage(
      context,
      ClubHomeView(
        onSettingTap: () =>
            Navigator.of(context).pushNamed('/settings/club_setting'),
        data: switch (state) {
          'member' => ClubSamples.homeMember,
          'posted' => ClubSamples.homePosted,
          _ => ClubSamples.home,
        },
        onBackTap: () => Navigator.of(context).maybePop(),
        onAlarmTap: () =>
            Navigator.of(context).pushNamed('/common/notification_list'),
        onClubSwitchTap: () => _showSheet(
          context,
          (sheetContext) => ClubSwitchSheet(
            data: ClubSamples.clubSwitch,
            onCloseTap: () => Navigator.of(sheetContext).pop(),
            onClubTap: (_) => Navigator.of(sheetContext).pop(),
            onExploreTap: () {
              Navigator.of(sheetContext).pop();
              Navigator.of(context).pushNamed('/explore/explore_list');
            },
          ),
        ),
        onWriteNoticeTap: () =>
            Navigator.of(context).pushNamed('/club_home/notice_write'),
        onNoticeMenuTap: (_) =>
            Navigator.of(context).pushNamed('/club_home/notice_write'),
        onNoticeTap: (_) => showDialog<void>(
          context: context,
          builder: (dialogContext) => Center(
            child: ClubNoticePopup(
              data: ClubSamples.notice,
              onReportTap: () {
                Navigator.of(dialogContext).pop();
                _showSheet(
                  context,
                  (sheetContext) => _ReportSheetDemo(
                    data: ShareSamples.reportNotice,
                    onClose: () => Navigator.of(sheetContext).pop(),
                  ),
                );
              },
              onCloseTap: () => Navigator.of(dialogContext).pop(),
            ),
          ),
        ),
        onTabTap: (i) {
          if (i == 1) _replace(context, '/club_ranking/club_ranking');
          if (i == 2) _replace(context, '/competition/competition_list');
          if (i == 3) _replace(context, '/member/member_list');
        },
        onNavBackTap: () => Navigator.of(context).maybePop(),
      ),
    ),
  ),
  ScreenEntry(
    number: 'B1-N',
    name: '공지 보기',
    menu: 'club_home',
    screen: 'club_notice',
    viewName: 'ClubNoticePopup',
    nodeId: '18:220',
    states: const ['default'],
    golden:
        'test/golden/screens/club_home/goldens/club_notice_popup_default.png',
    builder: (context, _) => PopupStage(
      popup: ClubNoticePopup(
        data: ClubSamples.notice,
        onReportTap: () => Navigator.of(context).maybePop(),
        onCloseTap: () => Navigator.of(context).maybePop(),
      ),
    ),
  ),
  ScreenEntry(
    number: 'B2',
    name: '클럽 전환 시트',
    menu: 'club_home',
    screen: 'club_switch',
    viewName: 'ClubSwitchSheet',
    nodeId: '18:339',
    // reserved — B2-R 43:925 대표 클럽 변경 신청 중
    states: const ['default', 'reserved'],
    golden:
        'test/golden/screens/club_home/goldens/club_switch_sheet_default.png',
    builder: (context, state) => SheetStage(
      sheet: ClubSwitchSheet(
        data: state == 'reserved'
            ? ClubSamples.clubSwitchReserved
            : ClubSamples.clubSwitch,
        onCloseTap: () => Navigator.of(context).maybePop(),
      ),
    ),
  ),
  ScreenEntry(
    number: 'F5',
    name: '공지 쓰기 · 공지 관리',
    menu: 'club_home',
    screen: 'notice_write',
    viewName: 'NoticeWriteView',
    nodeId: '18:394',
    // deleted — F5-X 43:870 공지를 지운 뒤 (토스트)
    states: const ['default', 'deleted'],
    golden:
        'test/golden/screens/club_home/goldens/notice_write_view_default.png',
    builder: (context, state) => _stage(
      context,
      NoticeWriteView(
        data: state == 'deleted'
            ? ClubSamples.noticeWriteDeleted
            : ClubSamples.noticeWrite,
        onBackTap: () => Navigator.of(context).maybePop(),
        // 올리면 B1-P (공지를 올렸어요)
        onPostTap: () => _replace(context, '/club_home/club_home?state=posted'),
        onMenuItemTap: (_, m) {
          // 마지막 칸 '삭제' → F5-D
          if (m !=
              ClubSamples.noticeWrite.pastNoticeList[0].menuTextList.length -
                  1) {
            return;
          }
          showDialog<void>(
            context: context,
            builder: (dialogContext) => Center(
              child: NoticeDeletePopup(
                data: ClubSamples.noticeDelete,
                onCancelTap: () => Navigator.of(dialogContext).pop(),
                onConfirmTap: () {
                  Navigator.of(dialogContext).pop();
                  _replace(context, '/club_home/notice_write?state=deleted');
                },
              ),
            ),
          );
        },
      ),
    ),
  ),
  ScreenEntry(
    number: 'F5-D',
    name: '공지 지우기 확인',
    menu: 'club_home',
    screen: 'notice_delete',
    viewName: 'NoticeDeletePopup',
    nodeId: '36:938',
    states: const ['default'],
    golden:
        'test/golden/screens/club_home/goldens/notice_delete_popup_default.png',
    builder: (context, _) => PopupStage(
      popup: NoticeDeletePopup(
        data: ClubSamples.noticeDelete,
        onCancelTap: () => Navigator.of(context).maybePop(),
        onConfirmTap: () => Navigator.of(context).maybePop(),
      ),
    ),
  ),
  ScreenEntry(
    number: 'D1',
    name: '대회 목록',
    menu: 'competition',
    screen: 'competition_list',
    viewName: 'CompetitionListView',
    nodeId: '19:749',
    // upcoming — D1-U 42:927 진행 예정 · canceled — D1-C 42:1027 취소한 뒤 토스트
    states: const ['ongoing', 'ended', 'upcoming', 'canceled'],
    golden:
        'test/golden/screens/competition/goldens/competition_list_view_ongoing.png',
    builder: (context, state) => _stage(
      context,
      CompetitionListView(
        onSettingTap: () =>
            Navigator.of(context).pushNamed('/settings/club_setting'),
        data: switch (state) {
          'ended' => CompetitionSamples.listEnded,
          'upcoming' => CompetitionSamples.listUpcoming,
          'canceled' => CompetitionSamples.listCanceled,
          _ => CompetitionSamples.listOngoing,
        },
        onBackTap: () => Navigator.of(context).maybePop(),
        onAlarmTap: () =>
            Navigator.of(context).pushNamed('/common/notification_list'),
        onClubSwitchTap: () => _showSheet(
          context,
          (sheetContext) => ClubSwitchSheet(
            data: ClubSamples.clubSwitch,
            onCloseTap: () => Navigator.of(sheetContext).pop(),
            onClubTap: (_) => Navigator.of(sheetContext).pop(),
          ),
        ),
        onTabTap: (i) {
          if (i == 0) _replace(context, '/club_home/club_home');
          if (i == 1) _replace(context, '/club_ranking/club_ranking');
          if (i == 3) _replace(context, '/member/member_list');
        },
        onFilterTap: (i) => _replace(
          context,
          i == 2
              ? '/competition/competition_list?state=ended'
              : '/competition/competition_list',
        ),
        onOpenTap: () =>
            Navigator.of(context).pushNamed('/competition/competition_create'),
        onCompetitionTap: (_) => Navigator.of(context).pushNamed(
          state == 'ended'
              ? '/competition/competition_result'
              : '/competition/competition_detail',
        ),
      ),
    ),
  ),
  ScreenEntry(
    number: 'D2',
    name: '대회 상세',
    menu: 'competition',
    screen: 'competition_detail',
    viewName: 'CompetitionDetailView',
    nodeId: '19:408',
    // member — D2-M 37:264 · upcoming — D2-U 42:700 진행 예정 · canceled — D2-X 42:1129 취소됨
    states: const ['default', 'member', 'upcoming', 'canceled'],
    golden:
        'test/golden/screens/competition/goldens/competition_detail_view_default.png',
    builder: (context, state) => _stage(
      context,
      CompetitionDetailView(
        // member — D2-M 37:264 일반 멤버 참가 전
        data: switch (state) {
          'member' => CompetitionSamples.detailMember,
          'upcoming' => CompetitionSamples.detailUpcoming,
          'canceled' => CompetitionSamples.detailCanceled,
          _ => CompetitionSamples.detail,
        },
        onBackTap: () => Navigator.of(context).maybePop(),
        onMenuTap: () => _showCompetitionMenu(context),
      ),
    ),
  ),
  ScreenEntry(
    number: 'D2-C',
    name: '대회 취소 확인',
    menu: 'competition',
    screen: 'competition_cancel',
    viewName: 'CompetitionCancelPopup',
    nodeId: '37:349',
    states: const ['default'],
    golden:
        'test/golden/screens/competition/goldens/competition_cancel_popup_default.png',
    builder: (context, _) => PopupStage(
      popup: CompetitionCancelPopup(
        data: CompetitionSamples.cancel,
        onCancelTap: () => Navigator.of(context).maybePop(),
        onConfirmTap: () => Navigator.of(context).maybePop(),
      ),
    ),
  ),
  ScreenEntry(
    number: 'D3',
    name: '대회 결과',
    menu: 'competition',
    screen: 'competition_result',
    viewName: 'CompetitionResultView',
    nodeId: '19:486',
    states: const ['default'],
    golden:
        'test/golden/screens/competition/goldens/competition_result_view_default.png',
    builder: (context, _) => _stage(
      context,
      CompetitionResultView(
        data: CompetitionSamples.result,
        onBackTap: () => Navigator.of(context).maybePop(),
        onShareTap: () => _showSheet(
          context,
          (sheetContext) => CompetitionShareSheet(
            data: CompetitionSamples.share,
            onCloseTap: () => Navigator.of(sheetContext).pop(),
          ),
        ),
      ),
    ),
  ),
  ScreenEntry(
    number: 'D3-S',
    name: '대회 결과 공유 시트',
    menu: 'competition',
    screen: 'competition_share',
    viewName: 'CompetitionShareSheet',
    nodeId: '37:441',
    states: const ['default'],
    golden:
        'test/golden/screens/competition/goldens/competition_share_sheet_default.png',
    builder: (context, _) => SheetStage(
      sheet: CompetitionShareSheet(
        data: CompetitionSamples.share,
        onCloseTap: () => Navigator.of(context).maybePop(),
      ),
    ),
  ),
  ScreenEntry(
    number: 'D4',
    name: '대회 개설',
    menu: 'competition',
    screen: 'competition_create',
    viewName: 'CompetitionCreateView',
    nodeId: '19:611',
    // edit — D4-E 42:798 대회 수정
    states: const ['default', 'edit'],
    golden:
        'test/golden/screens/competition/goldens/competition_create_view_default.png',
    builder: (context, state) => _stage(
      context,
      CompetitionCreateView(
        data: state == 'edit'
            ? CompetitionSamples.edit
            : CompetitionSamples.create,
        onBackTap: () => Navigator.of(context).maybePop(),
        onStartDateTap: () => _showDatePicker(context),
        onEndDateTap: () => _showDatePicker(context),
        onCourseTap: () => showDialog<void>(
          context: context,
          barrierColor: Colors.transparent,
          builder: (dialogContext) => Padding(
            padding: const EdgeInsets.fromLTRB(18, 470, 16, 0),
            child: Align(
              alignment: Alignment.topCenter,
              child: CompetitionOptionMenu(
                optionList: CompetitionSamples.courseOptionList,
                selectedIndex: 0,
                onOptionTap: (_) => Navigator.of(dialogContext).pop(),
              ),
            ),
          ),
        ),
        onStoreTap: (i) {
          // '다른 매장 선택' (1번 칸) → D4-S
          if (i != 1) return;
          _showSheet(
            context,
            (sheetContext) => CompetitionStoreSheet(
              data: CompetitionSamples.storeSheet,
              onCloseTap: () => Navigator.of(sheetContext).pop(),
              onStoreTap: (_) => Navigator.of(sheetContext).pop(),
            ),
          );
        },
        // 시안 상태는 '다음' 비활성 — 다 채운 상태가 오면 D5로 넘어간다
        onNextTap: () => Navigator.of(
          context,
        ).pushNamed('/competition/competition_create_confirm'),
      ),
    ),
  ),
  ScreenEntry(
    number: 'D4-P',
    name: '날짜 선택',
    menu: 'competition',
    screen: 'competition_date_picker',
    viewName: 'CompetitionDatePicker',
    nodeId: '37:577',
    states: const ['default'],
    golden:
        'test/golden/screens/competition/goldens/competition_date_picker_default.png',
    builder: (context, _) => PopupStage(
      popup: CompetitionDatePicker(
        data: CompetitionSamples.datePicker,
        onCancelTap: () => Navigator.of(context).maybePop(),
        onConfirmTap: () => Navigator.of(context).maybePop(),
      ),
    ),
  ),
  ScreenEntry(
    number: 'D4-M',
    name: '코스 드롭다운',
    menu: 'competition',
    screen: 'competition_course_menu',
    viewName: 'CompetitionOptionMenu',
    nodeId: '37:841',
    states: const ['default'],
    golden:
        'test/golden/screens/competition/goldens/competition_option_menu_course.png',
    builder: (context, _) => PopupStage(
      popup: CompetitionOptionMenu(
        optionList: CompetitionSamples.courseOptionList,
        selectedIndex: 0,
        onOptionTap: (_) => Navigator.of(context).maybePop(),
      ),
    ),
  ),
  ScreenEntry(
    number: 'D4-S',
    name: '매장 고르기 시트',
    menu: 'competition',
    screen: 'competition_store',
    viewName: 'CompetitionStoreSheet',
    nodeId: '37:981',
    states: const ['default'],
    golden:
        'test/golden/screens/competition/goldens/competition_store_sheet_default.png',
    builder: (context, _) => SheetStage(
      sheet: CompetitionStoreSheet(
        data: CompetitionSamples.storeSheet,
        onCloseTap: () => Navigator.of(context).maybePop(),
      ),
    ),
  ),
  ScreenEntry(
    number: 'D5',
    name: '대회 개설 확인',
    menu: 'competition',
    screen: 'competition_create_confirm',
    viewName: 'CompetitionCreateConfirmView',
    nodeId: '19:655',
    states: const ['default'],
    golden:
        'test/golden/screens/competition/goldens/competition_create_confirm_view_default.png',
    builder: (context, _) => _stage(
      context,
      CompetitionCreateConfirmView(
        data: CompetitionSamples.createConfirm,
        onBackTap: () => Navigator.of(context).maybePop(),
        onEditTap: () => Navigator.of(context).maybePop(),
        onConfirmTap: () =>
            _replace(context, '/competition/competition_detail?state=upcoming'),
      ),
    ),
  ),
  ScreenEntry(
    number: 'C1',
    name: '내부 랭킹',
    menu: 'club_ranking',
    screen: 'club_ranking',
    viewName: 'ClubRankingView',
    nodeId: '20:153',
    // total — C1 종합 · best — C2 20:308 부문별 · history — C1-H 37:1357 지난 달 확정
    states: const ['total', 'best', 'history'],
    golden:
        'test/golden/screens/club_ranking/goldens/club_ranking_view_total.png',
    builder: (context, state) => _stage(
      context,
      ClubRankingView(
        onSettingTap: () =>
            Navigator.of(context).pushNamed('/settings/club_setting'),
        data: switch (state) {
          'best' => ClubRankingSamples.best,
          'history' => ClubRankingSamples.history,
          _ => ClubRankingSamples.total,
        },
        onBackTap: () => Navigator.of(context).maybePop(),
        onDownloadTap: () =>
            Navigator.of(context).pushNamed('/club_ranking/ranking_export'),
        onTabTap: (i) {
          if (i == 0) _replace(context, '/club_home/club_home');
          if (i == 2) _replace(context, '/competition/competition_list');
          if (i == 3) _replace(context, '/member/member_list');
        },
        onCategoryTap: (i) => _replace(
          context,
          i == 0
              ? '/club_ranking/club_ranking'
              : '/club_ranking/club_ranking?state=best',
        ),
        onPastRankingTap: () => _showSheet(
          context,
          (sheetContext) => RankingPeriodSheet(
            data: ClubRankingSamples.periodSheet,
            onCloseTap: () => Navigator.of(sheetContext).pop(),
            onPeriodTap: (i) {
              Navigator.of(sheetContext).pop();
              _replace(
                context,
                i == 0
                    ? '/club_ranking/club_ranking'
                    : '/club_ranking/club_ranking?state=history',
              );
            },
          ),
        ),
      ),
    ),
  ),
  ScreenEntry(
    number: 'C-P',
    name: '기간 고르기 시트',
    menu: 'club_ranking',
    screen: 'ranking_period',
    viewName: 'RankingPeriodSheet',
    nodeId: '20:487',
    states: const ['default'],
    golden:
        'test/golden/screens/club_ranking/goldens/ranking_period_sheet_default.png',
    builder: (context, _) => SheetStage(
      sheet: RankingPeriodSheet(
        data: ClubRankingSamples.periodSheet,
        onCloseTap: () => Navigator.of(context).maybePop(),
      ),
    ),
  ),
  ScreenEntry(
    number: 'C4',
    name: 'CSV로 저장',
    menu: 'club_ranking',
    screen: 'ranking_export',
    viewName: 'RankingExportView',
    nodeId: '20:556',
    states: const ['default'],
    golden:
        'test/golden/screens/club_ranking/goldens/ranking_export_view_default.png',
    builder: (context, _) => _stage(
      context,
      RankingExportView(
        data: ClubRankingSamples.export,
        onBackTap: () => Navigator.of(context).maybePop(),
        onSaveTap: () => Navigator.of(context).maybePop(),
      ),
    ),
  ),
  ScreenEntry(
    number: 'E1',
    name: '멤버 목록',
    menu: 'member',
    screen: 'member_list',
    viewName: 'MemberListView',
    nodeId: '18:1281',
    // default — 운영진 이상 · member — 36:555 일반 멤버 보기
    states: const ['default', 'member'],
    golden: 'test/golden/screens/member/goldens/member_list_view_staff.png',
    builder: (context, state) => _stage(
      context,
      MemberListView(
        onSettingTap: () =>
            Navigator.of(context).pushNamed('/settings/club_setting'),
        data: state == 'member' ? MemberSamples.listMember : MemberSamples.list,
        onBackTap: () => Navigator.of(context).maybePop(),
        onTabTap: (i) {
          if (i == 0) _replace(context, '/club_home/club_home');
          if (i == 1) _replace(context, '/club_ranking/club_ranking');
          if (i == 2) _replace(context, '/competition/competition_list');
        },
        onRowTap: (_) =>
            Navigator.of(context).pushNamed('/member/member_detail'),
        onMoreTap: (_) =>
            Navigator.of(context).pushNamed('/member/member_manage'),
      ),
    ),
  ),
  ScreenEntry(
    number: 'E1-1',
    name: '멤버 상세 시트',
    menu: 'member',
    screen: 'member_detail',
    viewName: 'MemberDetailSheet',
    nodeId: '18:1506',
    states: const ['default'],
    golden:
        'test/golden/screens/member/goldens/member_detail_sheet_default.png',
    builder: (context, _) => SheetStage(
      sheet: MemberDetailSheet(
        data: MemberSamples.detail,
        onCloseTap: () => Navigator.of(context).maybePop(),
        onCompetitionTap: (_) =>
            Navigator.of(context).pushNamed('/competition/competition_detail'),
        onMasterActionTap: (i) => Navigator.of(context).pushNamed(
          i == 0 ? '/member/member_dismiss' : '/member/member_transfer',
        ),
        onDangerTap: () =>
            Navigator.of(context).pushNamed('/member/member_kick'),
        onReportTap: () =>
            Navigator.of(context).pushNamed('/member/member_report'),
      ),
    ),
  ),
  ScreenEntry(
    number: 'E2',
    name: '가입 신청',
    menu: 'member',
    screen: 'join_request',
    viewName: 'JoinRequestView',
    nodeId: '18:1947',
    states: const ['default'],
    golden: 'test/golden/screens/member/goldens/join_request_view_default.png',
    builder: (context, _) => _stage(
      context,
      JoinRequestView(
        data: MemberSamples.joinRequest,
        onBackTap: () => Navigator.of(context).maybePop(),
      ),
    ),
  ),
  ScreenEntry(
    number: 'E3',
    name: '멤버 관리 시트',
    menu: 'member',
    screen: 'member_manage',
    viewName: 'MemberManageSheet',
    nodeId: '18:1656',
    states: const ['default'],
    golden:
        'test/golden/screens/member/goldens/member_manage_sheet_default.png',
    builder: (context, _) => SheetStage(
      sheet: MemberManageSheet(
        data: MemberSamples.manage,
        onCloseTap: () => Navigator.of(context).maybePop(),
        onActionTap: (i) => Navigator.of(context).pushNamed(switch (i) {
          0 => '/member/member_appoint',
          1 => '/member/member_transfer',
          _ => '/member/member_kick',
        }),
      ),
    ),
  ),
  ScreenEntry(
    number: 'E3-K',
    name: '강퇴 확인',
    menu: 'member',
    screen: 'member_kick',
    viewName: 'MemberConfirmPopup',
    nodeId: '18:1779',
    states: const ['default'],
    golden: 'test/golden/screens/member/goldens/member_kick_popup_default.png',
    builder: (context, _) => PopupStage(
      popup: MemberConfirmPopup(
        data: MemberSamples.kick,
        onCancelTap: () => Navigator.of(context).maybePop(),
        onConfirmTap: () => Navigator.of(context).maybePop(),
      ),
    ),
  ),
  ScreenEntry(
    number: 'E3-M',
    name: '마스터 넘기기 확인',
    menu: 'member',
    screen: 'member_transfer',
    viewName: 'MemberConfirmPopup',
    nodeId: '18:1908',
    states: const ['default'],
    golden:
        'test/golden/screens/member/goldens/member_transfer_popup_default.png',
    builder: (context, _) => PopupStage(
      popup: MemberConfirmPopup(
        data: MemberSamples.transferMaster,
        onCancelTap: () => Navigator.of(context).maybePop(),
        onConfirmTap: () => Navigator.of(context).maybePop(),
      ),
    ),
  ),
  ScreenEntry(
    number: 'E3-A',
    name: '운영진 임명 확인',
    menu: 'member',
    screen: 'member_appoint',
    viewName: 'MemberConfirmPopup',
    nodeId: '36:131',
    states: const ['default'],
    golden:
        'test/golden/screens/member/goldens/member_appoint_popup_default.png',
    builder: (context, _) => PopupStage(
      popup: MemberConfirmPopup(
        data: MemberSamples.appoint,
        onCancelTap: () => Navigator.of(context).maybePop(),
        onConfirmTap: () => Navigator.of(context).maybePop(),
      ),
    ),
  ),
  ScreenEntry(
    number: 'E3-D',
    name: '운영진 해임 확인',
    menu: 'member',
    screen: 'member_dismiss',
    viewName: 'MemberConfirmPopup',
    nodeId: '36:264',
    states: const ['default'],
    golden:
        'test/golden/screens/member/goldens/member_dismiss_popup_default.png',
    builder: (context, _) => PopupStage(
      popup: MemberConfirmPopup(
        data: MemberSamples.dismiss,
        onCancelTap: () => Navigator.of(context).maybePop(),
        onConfirmTap: () => Navigator.of(context).maybePop(),
      ),
    ),
  ),
  ScreenEntry(
    number: 'G1-M',
    name: '신고하기 · 멤버',
    menu: 'member',
    screen: 'member_report',
    viewName: 'ReportSheet',
    nodeId: '36:397',
    states: const ['default'],
    golden:
        'test/golden/screens/member/goldens/member_report_sheet_default.png',
    builder: (context, _) => SheetStage(
      sheet: _ReportSheetDemo(
        data: MemberSamples.report,
        onClose: () => Navigator.of(context).maybePop(),
      ),
    ),
  ),
  ScreenEntry(
    number: 'F1',
    name: '클럽 설정',
    menu: 'settings',
    screen: 'club_setting',
    viewName: 'ClubSettingView',
    nodeId: '19:82',
    // default — 마스터 · member — 36:681 일반 멤버 보기
    states: const ['default', 'member'],
    golden: 'test/golden/screens/settings/goldens/club_setting_view_master.png',
    builder: (context, state) => _stage(
      context,
      ClubSettingView(
        data: state == 'member'
            ? SettingsSamples.settingMember
            : SettingsSamples.setting,
        onBackTap: () => Navigator.of(context).maybePop(),
        onLeaveTap: () =>
            Navigator.of(context).pushNamed('/settings/club_leave'),
        onRowTap: (row) => _openSettingRow(context, row),
      ),
    ),
  ),
  ScreenEntry(
    number: 'F1-I',
    name: '클럽 정보 수정',
    menu: 'settings',
    screen: 'club_info_edit',
    viewName: 'ClubInfoEditView',
    nodeId: '19:225',
    states: const ['default'],
    golden:
        'test/golden/screens/settings/goldens/club_info_edit_view_default.png',
    builder: (context, _) => _stage(
      context,
      ClubInfoEditView(
        data: SettingsSamples.infoEdit,
        onBackTap: () => Navigator.of(context).maybePop(),
        onSaveTap: () => _replace(context, '/settings/club_info_edit_saved'),
      ),
    ),
  ),
  ScreenEntry(
    number: 'F2',
    name: '아지트',
    menu: 'settings',
    screen: 'base_store',
    viewName: 'BaseStoreView',
    nodeId: '19:263',
    states: const ['default'],
    golden: 'test/golden/screens/settings/goldens/base_store_view_default.png',
    builder: (context, _) => _stage(
      context,
      BaseStoreView(
        data: SettingsSamples.baseStore,
        onBackTap: () => Navigator.of(context).maybePop(),
      ),
    ),
  ),
  ScreenEntry(
    number: 'F3',
    name: '가입 방식 · 초대 코드 · 정원',
    menu: 'settings',
    screen: 'join_setting',
    viewName: 'JoinSettingView',
    nodeId: '19:324',
    states: const ['default'],
    golden:
        'test/golden/screens/settings/goldens/join_setting_view_default.png',
    builder: (context, _) => _stage(
      context,
      JoinSettingView(
        data: SettingsSamples.joinSetting,
        onBackTap: () => Navigator.of(context).maybePop(),
      ),
    ),
  ),
  ScreenEntry(
    number: 'F1-T',
    name: '마스터 넘기기 시트',
    menu: 'settings',
    screen: 'master_transfer',
    viewName: 'MasterTransferSheet',
    nodeId: '19:946',
    states: const ['default'],
    golden:
        'test/golden/screens/settings/goldens/master_transfer_sheet_default.png',
    builder: (context, _) => SheetStage(
      sheet: MasterTransferSheet(
        data: SettingsSamples.transfer,
        onCloseTap: () => Navigator.of(context).maybePop(),
        onMemberTap: (_) =>
            Navigator.of(context).pushNamed('/member/member_transfer'),
      ),
    ),
  ),
  ScreenEntry(
    number: 'F6',
    name: '클럽 해산 확인 · 막힘',
    menu: 'settings',
    screen: 'dissolve_blocked',
    viewName: 'DissolveBlockedView',
    nodeId: '19:977',
    states: const ['default'],
    golden:
        'test/golden/screens/settings/goldens/dissolve_blocked_view_default.png',
    builder: (context, _) => _stage(
      context,
      DissolveBlockedView(
        data: SettingsSamples.dissolveBlocked,
        onBackTap: () => Navigator.of(context).maybePop(),
      ),
    ),
  ),
  ScreenEntry(
    number: 'F1-L',
    name: '클럽 탈퇴 확인',
    menu: 'settings',
    screen: 'club_leave',
    viewName: 'MemberConfirmPopup',
    nodeId: '19:1007',
    states: const ['default'],
    golden: 'test/golden/screens/settings/goldens/club_leave_popup_default.png',
    builder: (context, _) => PopupStage(
      popup: MemberConfirmPopup(
        data: SettingsSamples.leave,
        onCancelTap: () => Navigator.of(context).maybePop(),
        onConfirmTap: () => Navigator.of(context).maybePop(),
      ),
    ),
  ),
  ScreenEntry(
    number: 'F4',
    name: '대표 클럽 바꾸기',
    menu: 'settings',
    screen: 'primary_club',
    viewName: 'PrimaryClubView',
    nodeId: '19:1052',
    states: const ['default'],
    golden:
        'test/golden/screens/settings/goldens/primary_club_view_default.png',
    builder: (context, _) => _stage(
      context,
      PrimaryClubView(
        data: SettingsSamples.primaryClub,
        onBackTap: () => Navigator.of(context).maybePop(),
        onSubmitTap: () => _replace(context, '/settings/primary_club_reserved'),
      ),
    ),
  ),
  ScreenEntry(
    number: 'E2-N',
    name: '가입 신청 · 새 신청',
    menu: 'member',
    screen: 'join_request_new',
    viewName: 'JoinRequestView',
    nodeId: '44:71',
    states: const ['default'],
    golden: 'test/golden/screens/member/goldens/join_request_view_new.png',
    builder: (context, _) => _stage(
      context,
      JoinRequestView(
        data: MemberSamples.joinRequestNew,
        onBackTap: () => Navigator.of(context).maybePop(),
      ),
    ),
  ),
  ScreenEntry(
    number: 'E1-1-P',
    name: '대표 클럽으로 정하기 확인',
    menu: 'member',
    screen: 'set_primary',
    viewName: 'MemberConfirmPopup',
    nodeId: '44:498',
    states: const ['default'],
    golden: 'test/golden/screens/member/goldens/set_primary_popup_default.png',
    builder: (context, _) => PopupStage(
      popup: MemberConfirmPopup(
        data: MemberSamples.setPrimary,
        onCancelTap: () => Navigator.of(context).maybePop(),
        onConfirmTap: () =>
            _replace(context, '/settings/club_setting_reserved'),
      ),
    ),
  ),
  ScreenEntry(
    number: 'F3-S',
    name: '클럽 설정 · 가입 방식 저장 뒤',
    menu: 'settings',
    screen: 'club_setting_saved',
    viewName: 'ClubSettingView',
    nodeId: '44:113',
    states: const ['default'],
    golden: 'test/golden/screens/settings/goldens/club_setting_view_saved.png',
    builder: (context, _) => _stage(
      context,
      ClubSettingView(
        data: SettingsSamples.settingSaved,
        onBackTap: () => Navigator.of(context).maybePop(),
        onLeaveTap: () =>
            Navigator.of(context).pushNamed('/settings/club_leave'),
        onRowTap: (row) => _openSettingRow(context, row),
      ),
    ),
  ),
  ScreenEntry(
    number: 'F1-I-S',
    name: '클럽 정보 저장 뒤',
    menu: 'settings',
    screen: 'club_info_edit_saved',
    viewName: 'ClubInfoEditView',
    nodeId: '44:206',
    states: const ['default'],
    golden:
        'test/golden/screens/settings/goldens/club_info_edit_view_saved.png',
    builder: (context, _) => _stage(
      context,
      ClubInfoEditView(
        data: SettingsSamples.infoEditSaved,
        onBackTap: () => Navigator.of(context).maybePop(),
      ),
    ),
  ),
  ScreenEntry(
    number: 'F4-R',
    name: '대표 클럽 · 변경 신청 뒤',
    menu: 'settings',
    screen: 'primary_club_reserved',
    viewName: 'PrimaryClubView',
    nodeId: '44:396',
    states: const ['default'],
    golden:
        'test/golden/screens/settings/goldens/primary_club_view_reserved.png',
    builder: (context, _) => _stage(
      context,
      PrimaryClubView(
        data: SettingsSamples.primaryClubReserved,
        onBackTap: () => Navigator.of(context).maybePop(),
        onReservedCancelTap: () =>
            Navigator.of(context).pushNamed('/settings/primary_club_cancel'),
      ),
    ),
  ),
  ScreenEntry(
    number: 'F4-C',
    name: '대표 클럽 변경 신청 취소 확인',
    menu: 'settings',
    screen: 'primary_club_cancel',
    viewName: 'MemberConfirmPopup',
    nodeId: '44:435',
    states: const ['default'],
    golden:
        'test/golden/screens/settings/goldens/primary_club_cancel_popup_default.png',
    builder: (context, _) => PopupStage(
      popup: MemberConfirmPopup(
        data: SettingsSamples.primaryClubCancel,
        onCancelTap: () => Navigator.of(context).maybePop(),
        onConfirmTap: () => Navigator.of(context).maybePop(),
      ),
    ),
  ),
  ScreenEntry(
    number: 'F1-R',
    name: '클럽 설정 · 대표 클럽 신청 뒤',
    menu: 'settings',
    screen: 'club_setting_reserved',
    viewName: 'ClubSettingView',
    nodeId: '44:468',
    states: const ['default'],
    golden:
        'test/golden/screens/settings/goldens/club_setting_view_reserved.png',
    builder: (context, _) => _stage(
      context,
      ClubSettingView(
        data: SettingsSamples.settingReserved,
        onBackTap: () => Navigator.of(context).maybePop(),
        onLeaveTap: () =>
            Navigator.of(context).pushNamed('/settings/club_leave'),
        onRowTap: (row) => Navigator.of(context).pushNamed(
          row.titleText == '대표 클럽'
              ? '/settings/primary_club_reserved'
              : '/common/notification_setting',
        ),
      ),
    ),
  ),
  ScreenEntry(
    number: 'G1',
    name: '신고하기 시트',
    menu: 'share',
    screen: 'report',
    viewName: 'ReportSheet',
    nodeId: '27:370',
    states: const ['default'],
    golden: 'test/golden/screens/share/goldens/report_sheet_default.png',
    builder: (context, _) => SheetStage(
      sheet: _ReportSheetDemo(onClose: () => Navigator.of(context).maybePop()),
    ),
  ),
  ScreenEntry(
    number: 'G1-N',
    name: '신고하기 — 공지 대상',
    menu: 'share',
    screen: 'report_notice',
    viewName: 'ReportSheet',
    nodeId: '36:819',
    states: const ['default'],
    golden: 'test/golden/screens/share/goldens/report_sheet_notice.png',
    builder: (context, _) => SheetStage(
      sheet: _ReportSheetDemo(
        data: ShareSamples.reportNotice,
        onClose: () => Navigator.of(context).maybePop(),
      ),
    ),
  ),
  ScreenEntry(
    number: 'G2',
    name: '공유 시트',
    menu: 'share',
    screen: 'share',
    viewName: 'ShareSheet',
    nodeId: '28:8',
    states: const ['default'],
    golden: 'test/golden/screens/share/goldens/share_sheet_default.png',
    builder: (context, _) => SheetStage(
      sheet: ShareSheet(
        data: ShareSamples.share,
        onCloseTap: () => Navigator.of(context).maybePop(),
        onCopyLinkTap: () =>
            Navigator.of(context).pushNamed('/share/share_preview'),
      ),
    ),
  ),
  ScreenEntry(
    number: 'G2-1',
    name: '링크 미리보기',
    menu: 'share',
    screen: 'share_preview',
    viewName: 'SharePreviewView',
    nodeId: '28:84',
    states: const ['default'],
    golden: 'test/golden/screens/share/goldens/share_preview_view_default.png',
    builder: (context, _) => _stage(
      context,
      SharePreviewView(
        data: ShareSamples.preview,
        onOpenAppTap: () =>
            Navigator.of(context).pushNamed('/explore/club_detail'),
      ),
    ),
  ),
];

/// 탭 · 칩 이동 — 같은 메뉴 안에서는 쌓지 않고 바꾼다.
void _replace(BuildContext context, String route) =>
    Navigator.of(context).pushReplacementNamed(route);

/// H2-D — 랭킹 위에 띄운다.
void _showScoreCriteria(BuildContext context) => showDialog<void>(
  context: context,
  builder: (dialogContext) => Center(
    child: ScoreCriteriaPopup(
      data: RankingSamples.scoreCriteria,
      onConfirm: () => Navigator.of(dialogContext).pop(),
    ),
  ),
);

/// G1 신고 시트 — 이유를 누르면 라디오가 켜지게 미리보기에서만 상태를 든다.
class _ReportSheetDemo extends StatefulWidget {
  const _ReportSheetDemo({
    required this.onClose,
    this.data = ShareSamples.report,
  });

  final VoidCallback onClose;
  final ReportSheetData data;

  @override
  State<_ReportSheetDemo> createState() => _ReportSheetDemoState();
}

class _ReportSheetDemoState extends State<_ReportSheetDemo> {
  int? _selected;

  @override
  Widget build(BuildContext context) {
    final d = widget.data;
    return ReportSheet(
      data: ReportSheetData(
        titleText: d.titleText,
        targetText: d.targetText,
        questionText: d.questionText,
        reasonList: d.reasonList,
        selectedReasonIndex: _selected,
        inputPlaceholderText: d.inputPlaceholderText,
        noticeText: d.noticeText,
        cancelText: d.cancelText,
        confirmText: d.confirmText,
      ),
      onCloseTap: widget.onClose,
      onCancelTap: widget.onClose,
      onConfirmTap: widget.onClose,
      onReasonTap: (i) => setState(() => _selected = i),
    );
  }
}

/// 바텀시트 화면 뷰를 화면 위에 띄운다 (딤은 시스템 바텀시트 것).
/// D2 앱바 '목록' → 작은 메뉴 (D2-U 42:785). 수정 → D4-E · 취소 → D2-C → D1-C.
void _showCompetitionMenu(BuildContext context) => showDialog<void>(
  context: context,
  barrierColor: Colors.transparent,
  builder: (dialogContext) => Stack(
    children: [
      Positioned(
        right: 16,
        top: MediaQuery.paddingOf(dialogContext).top + 55.5,
        child: CompetitionMenuPopover(
          itemList: CompetitionSamples.upcomingMenuList,
          onItemTap: (i) {
            Navigator.of(dialogContext).pop();
            if (i == 0) {
              Navigator.of(
                context,
              ).pushNamed('/competition/competition_create?state=edit');
              return;
            }
            showDialog<void>(
              context: context,
              builder: (popupContext) => Center(
                child: CompetitionCancelPopup(
                  data: CompetitionSamples.cancel,
                  onCancelTap: () => Navigator.of(popupContext).pop(),
                  onConfirmTap: () {
                    Navigator.of(popupContext).pop();
                    _replace(
                      context,
                      '/competition/competition_list?state=canceled',
                    );
                  },
                ),
              ),
            );
          },
        ),
      ),
    ],
  ),
);

void _showDatePicker(BuildContext context) => showDialog<void>(
  context: context,
  builder: (dialogContext) => Center(
    child: CompetitionDatePicker(
      data: CompetitionSamples.datePicker,
      onCancelTap: () => Navigator.of(dialogContext).pop(),
      onConfirmTap: () => Navigator.of(dialogContext).pop(),
    ),
  ),
);

void _showSheet(BuildContext context, WidgetBuilder builder) =>
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: builder,
    );

/// 화면 뷰를 상태바 아래에 놓는 무대 (하단 inset 은 화면 뷰 규칙대로 비움).
Widget _stage(BuildContext context, Widget view) =>
    Scaffold(body: SafeArea(bottom: false, child: view));

/// 바텀시트 화면 뷰를 보여 주는 무대 — 회색 바탕 아래쪽에 시트를 붙인다.
/// 뒤로 가기는 미리보기 앱에서만 연결한다 (화면 뷰 안에는 이동 코드 없음).
class SheetStage extends StatelessWidget {
  const SheetStage({super.key, required this.sheet});

  final Widget sheet;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: FsColors.surfaceSecondary,
      appBar: AppBar(backgroundColor: FsColors.surfaceSecondary),
      body: Align(alignment: Alignment.bottomCenter, child: sheet),
    );
  }
}

/// 팝업 화면 뷰를 보여 주는 무대 — 회색 바탕 가운데에 팝업을 둔다.
/// 취소 · 확인은 미리보기 앱에서만 뒤로 가기로 연결한다 (화면 뷰 안에는 이동 코드 없음).
class PopupStage extends StatelessWidget {
  const PopupStage({super.key, required this.popup});

  final Widget popup;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: FsColors.surfaceSecondary,
      appBar: AppBar(backgroundColor: FsColors.surfaceSecondary),
      body: Center(child: popup),
    );
  }
}

/// 리포트 섹션 화면 뷰를 보여 주는 무대 — 흰 바탕에 세로 스크롤.
/// 카드 · 전체보기 탭은 시안에 동작이 없어 연결하지 않는다.
class ReportStage extends StatelessWidget {
  const ReportStage({super.key, required this.section});

  final Widget section;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: FsColors.surfacePrimary,
      appBar: AppBar(backgroundColor: FsColors.surfacePrimary),
      body: SingleChildScrollView(child: section),
    );
  }
}

/// A4 데모 — '확인'을 누르면 A4-L 처럼 클럽 미리보기가 붙는다.
class _InviteCodeDemo extends StatefulWidget {
  const _InviteCodeDemo({required this.sheetContext});

  final BuildContext sheetContext;

  @override
  State<_InviteCodeDemo> createState() => _InviteCodeDemoState();
}

class _InviteCodeDemoState extends State<_InviteCodeDemo> {
  bool _checked = false;

  @override
  Widget build(BuildContext context) {
    return InviteCodeSheet(
      data: _checked ? ExploreSamples.inviteLink : ExploreSamples.inviteCode,
      onCloseTap: () => Navigator.of(widget.sheetContext).pop(),
      onConfirmTap: () => setState(() => _checked = true),
      onPrimaryTap: () => Navigator.of(widget.sheetContext).pop(),
    );
  }
}

/// F1 클럽 설정 줄을 누르면 가는 곳.
void _openSettingRow(BuildContext context, SettingRowData row) {
  final route = switch (row.titleText) {
    '알림 설정' => '/common/notification_setting',
    '공지 관리' => '/club_home/notice_write',
    '가입 방식·초대 코드·정원' => '/settings/join_setting',
    '가입 신청 관리' => '/member/join_request',
    '클럽 정보' => '/settings/club_info_edit',
    '아지트' => '/settings/base_store',
    '마스터 넘기기' => '/settings/master_transfer',
    '클럽 해산' => '/settings/dissolve_blocked',
    '대표 클럽' => '/settings/primary_club',
    _ => null,
  };
  if (route != null) Navigator.of(context).pushNamed(route);
}
