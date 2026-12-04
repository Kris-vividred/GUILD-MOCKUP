import 'package:design_system/design_system.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../golden_helper.dart';

/// 시안 프레임 852 − 상태바 40.
const _size = Size(360, 812);

void main() {
  final cases = <(String, String, Widget)>[
    (
      'notification_list_view_default',
      '18:2262',
      const NotificationListView(data: CommonSamples.notificationList),
    ),
    (
      'notification_list_view_empty',
      '18:2241',
      const NotificationListView(
        data: CommonSamples.notificationListEmpty,
        viewState: ViewState.empty,
      ),
    ),
    (
      'notification_setting_view_default',
      '18:2311',
      const NotificationSettingView(data: CommonSamples.notificationSetting),
    ),
    (
      'my_club_empty_view_default',
      '18:2352',
      const MyClubEmptyView(data: CommonSamples.myClubEmpty),
    ),
    (
      'my_club_empty_view_waiting',
      '41:694',
      const MyClubEmptyView(data: CommonSamples.myClubWaiting),
    ),
  ];
  for (final (name, node, view) in cases) {
    testWidgets('$name — $node', (tester) async {
      await pumpScreen(tester, view, size: _size);
      await expectLater(
        find.byWidget(view),
        matchesGoldenFile('goldens/$name.png'),
      );
    });
  }
}
