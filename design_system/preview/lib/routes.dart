import 'package:design_system/design_system.dart';
import 'package:flutter/material.dart';

import 'screen_list.dart';

/// 프로토타입 경로 (03 folder-rules 7장).
///
/// - `#/screens` — 화면 뷰 리스트 (첫 화면)
/// - `#/{메뉴}/{화면}?state=…` — 화면 하나, 상태는 쿼리로
Route<void> onGenerateRoute(RouteSettings settings) {
  final uri = Uri.parse(settings.name ?? '/screens');
  final path = uri.path;

  if (path == '/' || path == '/screens') {
    return _page(settings, const ScreenListPage());
  }

  for (final entry in screenList) {
    if (entry.path == path) {
      final state = uri.queryParameters['state'] ?? entry.states.first;
      return _page(
        settings,
        Builder(builder: (context) => entry.builder(context, state)),
      );
    }
  }

  return _page(settings, _NotFoundPage(path: path));
}

MaterialPageRoute<void> _page(RouteSettings settings, Widget child) =>
    MaterialPageRoute<void>(settings: settings, builder: (_) => child);

/// 화면 뷰 리스트 — 메뉴별 묶음, 상태별 바로가기.
class ScreenListPage extends StatelessWidget {
  const ScreenListPage({super.key});

  @override
  Widget build(BuildContext context) {
    final menus = <String, List<ScreenEntry>>{};
    for (final e in screenList) {
      menus.putIfAbsent(e.menu, () => []).add(e);
    }

    return Scaffold(
      backgroundColor: FsColors.surfacePrimary,
      appBar: AppBar(title: const Text('화면 뷰 리스트')),
      body: screenList.isEmpty
          ? const Center(child: Text('아직 퍼블한 화면 뷰가 없습니다.'))
          : ListView(
              children: [
                for (final menu in menus.entries) ...[
                  Padding(
                    padding: const EdgeInsets.fromLTRB(
                      FsSpacing.paddingGlobal,
                      FsSpacing.gapContainerSm,
                      FsSpacing.paddingGlobal,
                      FsSpacing.gapContentsLg,
                    ),
                    child: Text(
                      menuTitles[menu.key] ?? menu.key,
                      style: FsTypography.boldH2.copyWith(
                        color: FsColors.contentsPrimary,
                      ),
                    ),
                  ),
                  for (final e in menu.value) _EntryTile(entry: e),
                ],
              ],
            ),
    );
  }
}

class _EntryTile extends StatelessWidget {
  const _EntryTile({required this.entry});

  final ScreenEntry entry;

  @override
  Widget build(BuildContext context) {
    final sub = FsTypography.regularH8.copyWith(
      color: FsColors.contentsSecondary,
    );
    return InkWell(
      onTap: () => Navigator.of(context).pushNamed(entry.path),
      child: Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: FsSpacing.paddingGlobal,
          vertical: FsSpacing.gapContentsLg,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              entry.title,
              style: FsTypography.boldH6.copyWith(
                color: FsColors.contentsPrimary,
              ),
            ),
            Text(
              '${entry.viewName} · ${entry.nodeId} · #${entry.path}',
              style: sub,
            ),
            Wrap(
              spacing: FsSpacing.gapContentsLg,
              children: [
                for (final s in entry.states)
                  TextButton(
                    onPressed: () => Navigator.of(
                      context,
                    ).pushNamed('${entry.path}?state=$s'),
                    child: Text(s),
                  ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _NotFoundPage extends StatelessWidget {
  const _NotFoundPage({required this.path});

  final String path;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: Center(child: Text('시안 없음 — $path')),
    );
  }
}
