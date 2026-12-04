import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../theme/fs_tokens.dart';

/// FS 스코어카드 — Figma R&D Scorecard 페이지 (3210:8161) · Section 2.
/// Jade 구현 (토비 작업 인계, 정식 Code & API). 변수명은 디자인 콘솔 그대로.
///
/// - Report/scorecard (3394:4521) — 프로필 + 점수 영역(slot)
/// - Report/scorecardProfile (3016:1303)
/// - Report/scorecardHoleILabel (3015:2940) · scorecardHoleInfo (3390:3684) · strokeScore (3390:3640)
///   · scorecardStrokeScore (3390:3654) · matchScore (3390:3746) · scorecardPutt (3390:3626)
/// - Scorecard/personal (3015:2989) · Scorecard/match (3098:7523)
/// - Report/scorecardFooter (3404:7234)

/// mid/c1 12/18 — 셀 · 범례 · 칩 글자
const _caption = FsTypography.mediumC1;

/// bold/c0 12 줄 높이 100% — 합계
const _captionBold = FsTypography.boldC0L12;

// ─────────────────────────────────────────────
// 셀
// ─────────────────────────────────────────────

/// Figma Scorecard/personal State — Default · Eagle · Birdie · Par · Bogey · Double_Bogey · ScoreB(합계)
enum FsScoreState { default_, eagle, birdie, par, bogey, doubleBogey, scoreB }

/// 파 대비 타수로 셀 모양을 고른다 — -2 이하 이글 · -1 버디 · 0 파 · +1 보기 · +2 이상 더블보기 (개발 추가)
FsScoreState getScoreState(int score, int par) {
  final d = score - par;
  if (d <= -2) return FsScoreState.eagle;
  if (d == -1) return FsScoreState.birdie;
  if (d == 0) return FsScoreState.par;
  if (d == 1) return FsScoreState.bogey;
  return FsScoreState.doubleBogey;
}

/// 파 대비 타수 표기 — 0 은 E (개발 추가)
String formatScoreDiff(int d) => d == 0 ? 'E' : (d > 0 ? '+$d' : '$d');

/// 20 칸 공통 — 위 1, 가운데
class _Cell extends StatelessWidget {
  const _Cell({required this.child, this.decoration});

  final Widget child;
  final BoxDecoration? decoration;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 20,
      height: 20,
      padding: const EdgeInsets.only(top: 1),
      alignment: Alignment.center,
      decoration: decoration,
      child: child,
    );
  }
}

/// Scorecard/personal — 20×20 · 위 1. 글자 mid/c1 12/18 contents/primary,
/// Default(홀 번호 · 파 · 퍼트)는 contents/secondary, ScoreB(합계)는 bold/c0.
/// 이글 · 버디 원(score/ScoreEagle · ScoreBirdie), 보기 테두리 1(score/ScoreBogey), 더블보기 사각(score/ScoreDB)
class FsScorecardCell extends StatelessWidget {
  const FsScorecardCell({
    super.key,
    this.state = FsScoreState.default_,
    this.scoreNum = '-2',
  });

  final FsScoreState state;

  /// Figma ScoreNum
  final String scoreNum;

  @override
  Widget build(BuildContext context) {
    final box = switch (state) {
      FsScoreState.eagle => const BoxDecoration(
        color: FsColors.scoreEagle,
        shape: BoxShape.circle,
      ),
      FsScoreState.birdie => const BoxDecoration(
        color: FsColors.scoreBirdie,
        shape: BoxShape.circle,
      ),
      FsScoreState.bogey => BoxDecoration(
        border: Border.all(
          color: FsColors.scoreBogey,
          width: 1,
          strokeAlign: BorderSide.strokeAlignInside,
        ),
      ),
      FsScoreState.doubleBogey => const BoxDecoration(
        color: FsColors.scoreDoubleBogey,
      ),
      _ => null,
    };
    final style = switch (state) {
      FsScoreState.scoreB => _captionBold.copyWith(
        color: FsColors.contentsPrimary,
      ),
      FsScoreState.default_ => _caption.copyWith(
        color: FsColors.contentsSecondary,
      ),
      _ => _caption.copyWith(color: FsColors.contentsPrimary),
    };
    return _Cell(
      decoration: box,
      child: Text(scoreNum, maxLines: 1, softWrap: false, style: style),
    );
  }
}

/// Figma Scorecard/match State — DN · UP · AS(글자) · scoreDN · scoreUP · scoreAS(숫자, Figma 표기 acoreUP)
enum FsMatchState { dn, up, as_, scoreDN, scoreUP, scoreAS }

/// Scorecard/match — 20×20. DN · UP · AS 는 mid/c1 글자, score* 는 bold/c0 숫자.
/// 색 DN score/ScoreDN · UP score/ScoreUP · AS score/ScoreAS
class FsScorecardMatchCell extends StatelessWidget {
  const FsScorecardMatchCell({
    super.key,
    this.state = FsMatchState.dn,
    this.scoreNum = '-2',
  });

  final FsMatchState state;

  /// Figma ScoreNum — scoreDN · scoreUP · scoreAS 에서 보인다
  final String scoreNum;

  @override
  Widget build(BuildContext context) {
    final color = switch (state) {
      FsMatchState.dn || FsMatchState.scoreDN => FsColors.scoreDown,
      FsMatchState.up || FsMatchState.scoreUP => FsColors.scoreUp,
      FsMatchState.as_ || FsMatchState.scoreAS => FsColors.scoreAllSquare,
    };
    final isScore =
        state == FsMatchState.scoreDN ||
        state == FsMatchState.scoreUP ||
        state == FsMatchState.scoreAS;
    final label = switch (state) {
      FsMatchState.dn => 'DN',
      FsMatchState.up => 'UP',
      FsMatchState.as_ => 'AS',
      _ => scoreNum,
    };
    return _Cell(
      child: Text(
        label,
        maxLines: 1,
        softWrap: false,
        style: (isScore ? _captionBold : _caption).copyWith(color: color),
      ),
    );
  }
}

// ─────────────────────────────────────────────
// 줄
// ─────────────────────────────────────────────

/// 한 줄 — 높이 36 · 좌우 padding/global 18 · 제목과 값 사이 16.
/// 제목 칸은 글자 폭대로 33~52(콘솔 min-w 33 · max-w 52 와 동일 — "MATCH" 가 33 을 넘는다),
/// 값 칸은 나머지(≥290)에 20 칸 10개(9홀 + 합계)를 양끝 정렬한다
class FsScoreRow extends StatelessWidget {
  const FsScoreRow({
    super.key,
    this.title,
    this.background = FsColors.surfacePrimary,
    required this.cells,
  });

  final String? title;
  final Color background;
  final List<Widget> cells;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 36,
      color: background,
      padding: const EdgeInsets.symmetric(horizontal: FsSpacing.paddingGlobal),
      child: Row(
        children: [
          // 콘솔 flex-1 min 33 · max 52 — 375 폭에선 33 고정이고 글자는 칸 밖으로 넘친다.
          // 가변 폭으로 두면 값 칸이 5~7 줄어 콘솔과 어긋나므로 33 고정 + overflow 로 맞춘다.
          SizedBox(
            width: 33,
            child: OverflowBox(
              alignment: Alignment.centerLeft,
              minWidth: 33,
              maxWidth: double.infinity,
              child: title == null
                  ? const SizedBox(width: 33)
                  : Text(
                      title!.toUpperCase(),
                      maxLines: 1,
                      softWrap: false,
                      style: _caption.copyWith(
                        color: FsColors.contentsSecondary,
                      ),
                    ),
            ),
          ),
          const SizedBox(width: FsSpacing.gapContents3xl),
          Expanded(
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: cells,
            ),
          ),
        ],
      ),
    );
  }
}

/// Figma Hole_Info Out(1~9) · In(10~18)
enum FsScorecardHoleSide { out, in_ }

/// Report/scorecardHoleILabel — surface/secondary 바탕, HOLE · 홀 번호 · T
class FsScorecardHoleLabel extends StatelessWidget {
  const FsScorecardHoleLabel({
    super.key,
    this.holeInfo = FsScorecardHoleSide.out,
  });

  final FsScorecardHoleSide holeInfo;

  @override
  Widget build(BuildContext context) {
    final start = holeInfo == FsScorecardHoleSide.out ? 1 : 10;
    return FsScoreRow(
      title: 'HOLE',
      background: FsColors.surfaceSecondary,
      cells: [
        for (var i = 0; i < 9; i++) FsScorecardCell(scoreNum: '${start + i}'),
        const FsScorecardCell(scoreNum: 'T'),
      ],
    );
  }
}

/// Report/scorecardHoleInfo — PAR 줄. 값 · 합계 모두 contents/secondary
class FsScorecardHoleInfo extends StatelessWidget {
  const FsScorecardHoleInfo({
    super.key,
    this.title = 'PAR',
    this.values = const ['5', '4', '3', '4', '4', '5', '4', '3', '4'],
    this.total = '36',
  });

  /// 줄 제목 (Figma title)
  final String title;

  /// 9홀 값
  final List<String> values;
  final String total;

  @override
  Widget build(BuildContext context) {
    return FsScoreRow(
      title: title,
      cells: [
        for (final v in values) FsScorecardCell(scoreNum: v),
        FsScorecardCell(scoreNum: total),
      ],
    );
  }
}

/// Report/scorecardPutt — PUTT 줄. 합계만 bold
class FsScorecardPutt extends StatelessWidget {
  const FsScorecardPutt({
    super.key,
    this.title = 'PUTT',
    this.values = const ['0', '1', '1', '2', '2', '1', '1', '1', '1'],
    this.total = '10',
  });

  final String title;
  final List<String> values;
  final String total;

  @override
  Widget build(BuildContext context) {
    return FsScoreRow(
      title: title,
      cells: [
        for (final v in values) FsScorecardCell(scoreNum: v),
        _Cell(
          child: Text(
            total,
            style: _captionBold.copyWith(color: FsColors.contentsSecondary),
          ),
        ),
      ],
    );
  }
}

/// 9홀 타수 한 칸 — 값과 셀 모양
typedef FsScoreEntry = ({String scoreNum, FsScoreState state});

const List<FsScoreEntry> _sampleScores = [
  (scoreNum: '3', state: FsScoreState.eagle),
  (scoreNum: '3', state: FsScoreState.birdie),
  (scoreNum: '3', state: FsScoreState.par),
  (scoreNum: '5', state: FsScoreState.bogey),
  (scoreNum: '6', state: FsScoreState.doubleBogey),
  (scoreNum: '5', state: FsScoreState.par),
  (scoreNum: '5', state: FsScoreState.bogey),
  (scoreNum: '3', state: FsScoreState.par),
  (scoreNum: '2', state: FsScoreState.eagle),
];

/// Report/strokeScore · Report/scorecardStrokeScore — SCORE 줄(+ 파 대비 줄).
/// 파 대비 줄은 제목 없이 값만 — 부호 · 숫자 contents/secondary, E 는 contents/tertiary, 합계는 bold/c0(음수 contents/error)
class FsScorecardStrokeScore extends StatelessWidget {
  const FsScorecardStrokeScore({
    super.key,
    this.title = 'SCORE',
    this.scores = _sampleScores,
    this.total = '35',
    this.hasDiff = false,
    this.diffs = const ['-2', '-1', 'E', '+1', '+2', 'E', '+1', 'E', '-2'],
    this.totalDiff = '-1',
  });

  final String title;
  final List<FsScoreEntry> scores;

  /// 합계 (ScoreB)
  final String total;

  /// 아래에 파 대비 타수 줄 — Figma scorecardStrokeScore (개발 추가: 두 컴포넌트를 하나로)
  final bool hasDiff;

  /// 9홀 파 대비 — "-2" · "E" · "+1"
  final List<String> diffs;
  final String totalDiff;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        FsScoreRow(
          title: title,
          cells: [
            for (final s in scores)
              FsScorecardCell(state: s.state, scoreNum: s.scoreNum),
            FsScorecardCell(state: FsScoreState.scoreB, scoreNum: total),
          ],
        ),
        if (hasDiff) ...[
          const FsScorecardDivider(),
          FsScoreRow(
            cells: [
              for (final d in diffs)
                _Cell(
                  child: Text(
                    d,
                    style: _caption.copyWith(
                      color: d == 'E'
                          ? FsColors.contentsTertiary
                          : FsColors.contentsSecondary,
                    ),
                  ),
                ),
              _Cell(
                child: Text(
                  totalDiff,
                  style: _captionBold.copyWith(
                    color: totalDiff.startsWith('-')
                        ? FsColors.contentsError
                        : FsColors.contentsPrimary,
                  ),
                ),
              ),
            ],
          ),
        ],
      ],
    );
  }
}

typedef FsMatchEntry = ({FsMatchState state, String scoreNum});

/// Report/matchScore — MATCH 줄
class FsScorecardMatchScore extends StatelessWidget {
  const FsScorecardMatchScore({
    super.key,
    this.title = 'Match',
    this.results = const [
      (state: FsMatchState.dn, scoreNum: ''),
      (state: FsMatchState.up, scoreNum: ''),
      (state: FsMatchState.as_, scoreNum: ''),
      (state: FsMatchState.scoreAS, scoreNum: '-2'),
      (state: FsMatchState.scoreUP, scoreNum: '-2'),
      (state: FsMatchState.scoreDN, scoreNum: '-2'),
      (state: FsMatchState.dn, scoreNum: ''),
      (state: FsMatchState.dn, scoreNum: ''),
      (state: FsMatchState.dn, scoreNum: ''),
    ],
    this.total = (state: FsMatchState.scoreDN, scoreNum: '7DN'),
  });

  /// Figma title "Match" — 대문자로 보인다
  final String title;
  final List<FsMatchEntry> results;

  /// 합계 — 예: scoreDN "7DN"
  final FsMatchEntry total;

  @override
  Widget build(BuildContext context) {
    return FsScoreRow(
      title: title,
      cells: [
        for (final r in results)
          FsScorecardMatchCell(state: r.state, scoreNum: r.scoreNum),
        FsScorecardMatchCell(state: total.state, scoreNum: total.scoreNum),
      ],
    );
  }
}

/// dividerDefault — border/primary 1. strong 은 전 · 후반 경계 border/secondary
class FsScorecardDivider extends StatelessWidget {
  const FsScorecardDivider({super.key, this.strong = false});

  final bool strong;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: FsStroke.divider,
      color: strong ? FsColors.borderSecondary : FsColors.borderPrimary,
    );
  }
}

/// 전반(out) · 후반(in) 한 묶음 — border/secondary → HOLE 줄 → (border/primary → 줄) 반복 (개발 추가)
/// Figma Report/scorecard 의 Score slot 안 순서와 같다
class FsScorecardHalf extends StatelessWidget {
  const FsScorecardHalf({
    super.key,
    required this.holeInfo,
    required this.children,
  });

  final FsScorecardHoleSide holeInfo;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        const FsScorecardDivider(strong: true),
        FsScorecardHoleLabel(holeInfo: holeInfo),
        for (final row in children) ...[const FsScorecardDivider(), row],
      ],
    );
  }
}

// ─────────────────────────────────────────────
// 프로필
// ─────────────────────────────────────────────

const _sampleMembers = ['김프로24', '아테나예빈kim', '파소리', '정체불명사나이', '통통이', '고담'];

/// 팀원 칩 + 드롭다운 — APP Interaction R&D (1177:56713) team member.
/// 칩 아래 4 · 칩 왼쪽에 맞춘 카드: background/primary · 테두리 1 border/primary · radius 10 · 그림자 0 4 14 검정 6%,
/// 안쪽 위아래 12 · 왼쪽 10 · 오른쪽 20, 줄 간격 8. 줄은 사람 아이콘 12(border/primary) + 6 + 이름 mid/c1 gray/800.
/// 밖을 누르면 닫고, 200ms 로 나타난다
class _TeamChip extends StatefulWidget {
  const _TeamChip({required this.text, required this.members, this.onToggle});

  final String text;
  final List<String> members;
  final ValueChanged<bool>? onToggle;

  @override
  State<_TeamChip> createState() => _TeamChipState();
}

class _TeamChipState extends State<_TeamChip> {
  final _link = LayerLink();
  final _portal = OverlayPortalController();

  void _set(bool open) {
    open ? _portal.show() : _portal.hide();
    widget.onToggle?.call(open);
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return CompositedTransformTarget(
      link: _link,
      child: OverlayPortal(
        controller: _portal,
        overlayChildBuilder: (context) => Stack(
          children: [
            // 밖을 누르면 닫는다
            Positioned.fill(
              child: GestureDetector(
                behavior: HitTestBehavior.translucent,
                onTap: () => _set(false),
              ),
            ),
            CompositedTransformFollower(
              link: _link,
              targetAnchor: Alignment.bottomLeft,
              followerAnchor: Alignment.topLeft,
              offset: const Offset(0, 4),
              child: TweenAnimationBuilder<double>(
                tween: Tween(begin: 0, end: 1),
                duration: const Duration(milliseconds: FsMotion.colorMs),
                curve: Curves.easeOut,
                builder: (context, t, child) => Opacity(
                  opacity: t,
                  child: Transform.translate(
                    offset: Offset(0, -4 * (1 - t)),
                    child: child,
                  ),
                ),
                child: Material(
                  color: Colors.transparent,
                  child: Container(
                    padding: const EdgeInsets.fromLTRB(10, 12, 20, 12),
                    // 테두리는 foregroundDecoration — 콘솔 inset shadow 처럼 자리를 차지하지 않는다
                    foregroundDecoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(color: FsColors.borderPrimary),
                    ),
                    decoration: BoxDecoration(
                      color: FsColors.surfacePrimary,
                      borderRadius: BorderRadius.circular(10),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withValues(alpha: 0.06),
                          offset: const Offset(0, 4),
                          blurRadius: 14,
                        ),
                      ],
                    ),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        for (final (i, m) in widget.members.indexed)
                          Padding(
                            padding: EdgeInsets.only(
                              top: i == 0 ? 0 : FsSpacing.gapContentsLg,
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                SvgPicture.asset(
                                  'assets/fs/scorecard/member.svg',
                                  width: 12,
                                  height: 12,
                                ),
                                const SizedBox(width: FsSpacing.gapContentsMd),
                                Text(
                                  m,
                                  maxLines: 1,
                                  softWrap: false,
                                  style: _caption.copyWith(
                                    color: FsRawColors.grey800,
                                  ),
                                ),
                              ],
                            ),
                          ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
        // chip/player — 좌 10 · 우 8 · 위아래 4 · 간격 2 · 테두리 border/primary · radius/full
        child: GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTap: () => _set(!_portal.isShowing),
          child: Container(
            padding: const EdgeInsets.fromLTRB(10, 4, 8, 4),
            decoration: BoxDecoration(
              color: FsColors.actionTertiary,
              borderRadius: BorderRadius.circular(FsRadius.full),
            ),
            // 테두리는 foregroundDecoration — 자리를 차지하지 않아 칩 높이 26 이 콘솔과 같다
            foregroundDecoration: BoxDecoration(
              borderRadius: BorderRadius.circular(FsRadius.full),
              border: Border.all(
                color: FsColors.borderPrimary,
                strokeAlign: BorderSide.strokeAlignInside,
              ),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  widget.text,
                  maxLines: 1,
                  softWrap: false,
                  style: _caption.copyWith(color: FsColors.contentsSecondary),
                ),
                const SizedBox(width: FsSpacing.gapContentsXs),
                SvgPicture.asset(
                  'assets/fs/scorecard/filledDown.svg',
                  width: 12,
                  height: 12,
                  colorFilter: const ColorFilter.mode(
                    FsColors.contentsSecondary,
                    BlendMode.srcIn,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// Report/scorecardProfile — 위 10 · 아래 6 · 좌우 18 · 간격 10.
/// 사진 36(원) + 내 표시 18(왼쪽 22 · 아래) → 이름 bold/h4 16/24 + 인원 칩 → 타수 bold/h4 · 파 대비 reg/h5 → 화살표 24
class FsScorecardProfile extends StatelessWidget {
  const FsScorecardProfile({
    super.key,
    this.name = '라이언',
    this.scoreB = '121',
    this.scoreReg = '(+7)',
    this.showScoreReg = true,
    this.meIco = true,
    this.team = true,
    this.teamText,
    this.members = _sampleMembers,
    this.avatar,
    this.expanded = true,
    this.onToggle,
    this.onTeamClick,
  });

  /// Figma name
  final String name;

  /// Figma scoreB — 타수(굵게)
  final String scoreB;

  /// Figma scoreReg — 파 대비(보통)
  final String scoreReg;

  /// Figma ShowscoreReg
  final bool showScoreReg;

  /// Figma me_ico — 내 기록 표시
  final bool meIco;

  /// Figma Team — 인원 칩
  final bool team;

  /// 인원 칩 글자 — 비우면 "{members 수}명" (Figma chip/player 고정 "6명")
  final String? teamText;

  /// 칩을 누르면 펼치는 팀원 이름 (개발 추가)
  final List<String> members;

  /// 프로필 사진 — 없으면 이름 첫 글자 (개발 추가)
  final Widget? avatar;

  /// 펼침 상태 — 화살표 방향 (개발 추가)
  final bool expanded;
  final VoidCallback? onToggle;

  /// 칩을 누를 때 — 팀원 목록이 열리고 닫힌다 (개발 추가)
  final ValueChanged<bool>? onTeamClick;

  @override
  Widget build(BuildContext context) {
    return Container(
      color: FsColors.surfacePrimary,
      padding: const EdgeInsets.fromLTRB(
        FsSpacing.paddingGlobal,
        10,
        FsSpacing.paddingGlobal,
        6,
      ),
      child: Row(
        children: [
          SizedBox(
            width: 40,
            height: 44,
            child: Stack(
              children: [
                Positioned(
                  left: 0,
                  top: 4,
                  child: ClipOval(
                    child: Container(
                      width: 36,
                      height: 36,
                      color: FsColors.surfaceSecondary,
                      alignment: Alignment.center,
                      child:
                          avatar ??
                          Text(
                            name.isEmpty ? '' : name.substring(0, 1),
                            style: FsTypography.boldH6.copyWith(
                              color: FsColors.contentsTertiary,
                            ),
                          ),
                    ),
                  ),
                ),
                if (meIco)
                  Positioned(
                    left: 22,
                    bottom: 0,
                    child: SvgPicture.asset(
                      'assets/fs/scorecard/me.svg',
                      width: 18,
                      height: 18,
                    ),
                  ),
              ],
            ),
          ),
          const SizedBox(width: FsSpacing.gapContentsXl),
          Expanded(
            child: Row(
              children: [
                Flexible(
                  child: Text(
                    name,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: FsTypography.boldH4.copyWith(
                      color: FsColors.contentsPrimary,
                    ),
                  ),
                ),
                if (team) ...[
                  const SizedBox(width: FsSpacing.gapContentsMd),
                  _TeamChip(
                    text: teamText ?? '${members.length}명',
                    members: members,
                    onToggle: onTeamClick,
                  ),
                ],
              ],
            ),
          ),
          const SizedBox(width: FsSpacing.gapContentsXl),
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                scoreB,
                style: FsTypography.boldH4.copyWith(
                  color: FsColors.contentsPrimary,
                ),
              ),
              if (showScoreReg) ...[
                const SizedBox(width: FsSpacing.gapContentsSm),
                Text(
                  scoreReg,
                  style: FsTypography.regularH5L16.copyWith(
                    color: FsColors.contentsPrimary,
                  ),
                ),
              ],
              const SizedBox(width: FsSpacing.gapContentsMd),
              // arrow/24, scorecard — 펼침이면 위(접기), 접힘이면 아래(펼치기)
              GestureDetector(
                behavior: HitTestBehavior.opaque,
                onTap: onToggle,
                child: AnimatedRotation(
                  turns: expanded ? 0 : 0.5,
                  duration: const Duration(milliseconds: FsMotion.colorMs),
                  child: SvgPicture.asset(
                    'assets/fs/scorecard/scorecardBlackFold.svg',
                    width: 24,
                    height: 24,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

// ─────────────────────────────────────────────
// 합친 카드
// ─────────────────────────────────────────────

/// Report/scorecard — 폭 375(화면 폭), 프로필 아래 점수 영역(slot).
/// 화살표로 점수 영역을 접고 펴며 motion-smooth(350ms)로 높이가 바뀐다.
/// 카드 끝은 접었을 때도 border/primary 구분선으로 닫는다 — 접힌 모습은 Figma R&D 1654:38500 참고
class FsScorecard extends StatefulWidget {
  const FsScorecard({
    super.key,
    this.name = '라이언',
    this.scoreB = '121',
    this.scoreReg = '(+7)',
    this.showScoreReg = true,
    this.meIco = true,
    this.team = true,
    this.teamText,
    this.members = _sampleMembers,
    this.avatar,
    this.defaultExpanded = true,
    this.expanded,
    this.onExpandedChange,
    this.onTeamClick,
    required this.children,
  });

  final String name;
  final String scoreB;
  final String scoreReg;
  final bool showScoreReg;
  final bool meIco;
  final bool team;
  final String? teamText;
  final List<String> members;
  final Widget? avatar;

  /// 처음 펼침 (개발 추가)
  final bool defaultExpanded;

  /// 펼침을 밖에서 정할 때 (개발 추가)
  final bool? expanded;
  final ValueChanged<bool>? onExpandedChange;
  final ValueChanged<bool>? onTeamClick;

  /// Figma Score slot — FsScorecardHalf 들
  final List<Widget> children;

  @override
  State<FsScorecard> createState() => _FsScorecardState();
}

class _FsScorecardState extends State<FsScorecard> {
  late bool _inner = widget.defaultExpanded;

  bool get _open => widget.expanded ?? _inner;

  void _toggle() {
    setState(() => _inner = !_open);
    widget.onExpandedChange?.call(!_open);
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      color: FsColors.surfacePrimary,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          FsScorecardProfile(
            name: widget.name,
            scoreB: widget.scoreB,
            scoreReg: widget.scoreReg,
            showScoreReg: widget.showScoreReg,
            meIco: widget.meIco,
            team: widget.team,
            teamText: widget.teamText,
            members: widget.members,
            avatar: widget.avatar,
            expanded: _open,
            onToggle: _toggle,
            onTeamClick: widget.onTeamClick,
          ),
          ClipRect(
            child: AnimatedSize(
              duration: const Duration(milliseconds: FsMotion.smoothMs),
              curve: FsMotion.smoothCurve,
              alignment: Alignment.topCenter,
              child: _open
                  ? Column(
                      mainAxisSize: MainAxisSize.min,
                      children: widget.children,
                    )
                  : const SizedBox(width: double.infinity, height: 0),
            ),
          ),
          // 카드 끝은 접었을 때도 dividerDefault(border/primary)로 닫는다.
          // 접힌 모습은 R&D 1654:38500 참고 — 시안은 border/secondary 지만 너무 진해 펼침과 같은 border/primary 로 맞춘다
          const FsScorecardDivider(),
        ],
      ),
    );
  }
}

// ─────────────────────────────────────────────
// 범례
// ─────────────────────────────────────────────

/// Figma footerInfo Stack(스트로크) · Foursome(매치)
enum FsScorecardFooterInfo { stack, foursome }

/// Report/scorecardFooter — 범례 줄 + 아래 16 에 border/primary.
/// Stack 은 항목 사이 16 · 표시와 글자 4, Foursome 은 30 · 6. 표시 12, 글자 mid/c1 contents/secondary
class FsScorecardFooter extends StatelessWidget {
  const FsScorecardFooter({
    super.key,
    this.footerInfo = FsScorecardFooterInfo.stack,
  });

  final FsScorecardFooterInfo footerInfo;

  static Widget _mark(BoxDecoration d) =>
      Container(width: 12, height: 12, decoration: d);

  @override
  Widget build(BuildContext context) {
    final stack = footerInfo == FsScorecardFooterInfo.stack;
    final legends = stack
        ? <(String, BoxDecoration)>[
            (
              '이글 이하',
              const BoxDecoration(
                color: FsColors.scoreEagle,
                shape: BoxShape.circle,
              ),
            ),
            (
              '버디',
              const BoxDecoration(
                color: FsColors.scoreBirdie,
                shape: BoxShape.circle,
              ),
            ),
            (
              '파',
              BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(
                  color: FsColors.borderSecondary,
                  width: FsStroke.thin,
                  strokeAlign: BorderSide.strokeAlignInside,
                ),
              ),
            ),
            (
              '보기',
              BoxDecoration(
                border: Border.all(
                  color: FsColors.borderSecondary,
                  width: 1,
                  strokeAlign: BorderSide.strokeAlignInside,
                ),
              ),
            ),
            ('더블보기 이상', const BoxDecoration(color: FsColors.borderSecondary)),
          ]
        : <(String, BoxDecoration)>[
            (
              'UP',
              const BoxDecoration(
                color: FsColors.scoreEagle,
                shape: BoxShape.circle,
              ),
            ),
            (
              'ALL SQUARED',
              const BoxDecoration(
                color: FsRawColors.grey700,
                shape: BoxShape.circle,
              ),
            ),
            (
              'DOWN',
              const BoxDecoration(
                color: FsColors.scoreDown,
                shape: BoxShape.circle,
              ),
            ),
          ];
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Wrap(
          alignment: WrapAlignment.center,
          crossAxisAlignment: WrapCrossAlignment.center,
          spacing: stack ? FsSpacing.gapContents3xl : FsSpacing.gapContainerMd,
          runSpacing: FsSpacing.gapContentsLg,
          children: [
            for (final (label, d) in legends)
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  _mark(d),
                  SizedBox(
                    width: stack
                        ? FsSpacing.gapContentsSm
                        : FsSpacing.gapContentsMd,
                  ),
                  Text(
                    label,
                    maxLines: 1,
                    softWrap: false,
                    style: _caption.copyWith(color: FsColors.contentsSecondary),
                  ),
                ],
              ),
          ],
        ),
        const SizedBox(height: FsSpacing.gapContents3xl),
        const FsScorecardDivider(),
      ],
    );
  }
}
