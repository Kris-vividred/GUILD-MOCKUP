import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../theme/fs_tokens.dart';
import '../button/fs_button.dart';

/// FS 입력창 — Figma Textfields 페이지 (35:9066), 2027 Friends Screen Library.
/// 변수명은 디자인 콘솔(Figma 변형 속성) 그대로. 허브 React(FsTextfield.tsx)와 1:1.
///
///   Input     FsInputDefault (4254:8086) · FsInputButton (4254:8653) · FsInputMulti (6006:2584) · FsInputBox (2165:8861)
///   Search    FsInputSearchCourse (6009:2824) · FsInputSearchAppbar (6009:3053)
///   Comment   FsInputComment (2165:9074) · FsCommentContainer (2165:9083)
///   Dropdown  FsDropdownUnderline (2165:9067) · FsDropdownUnderlineMultiple (2165:9028) · FsDropdownBox (2165:9056)
///
/// 폭은 부모를 채운다. Figma 선은 안쪽 선이라 밑줄 1 만큼 아래 여백을 10 → 9 로 줄여 시안 높이(58 · 40)에 맞춘다.
/// state 를 default 로 두면 실제 포커스를 따라 Focus 모습이 된다.

/// Figma state — Default | Focus | Disabled
enum FsTextfieldState { default_, focus, disabled }

/// 안내 문구 종류 (개발 추가 — 2023 통합앱 Textfields 의 error · success · default_fill 문구).
/// 2027 시안은 문구 색이 state 에 묶여 있지만 state 와 따로 고른다.
///   error contents/error · success contents/brand · info contents/secondary
enum FsTextfieldMessageType { error, success, info }

// ── 색 · 글자 ──────────────────────────────────────────────────────
// contents/brand · border/brand 는 action/primary 와 같은 값(#22BB5F)이라 그대로 쓴다(다른 컴포넌트와 같음).
const _brand = FsColors.actionPrimary; // contents/brand · border/brand
const _muted = Color(0xFFECEFF1); // contents/muted

/// regular/h5 — 16 · 자동(1.25) · -0.3
const _regH5 = TextStyle(
  fontFamily: FsTypography.family,
  fontSize: 16,
  fontWeight: FontWeight.w400,
  height: 1.25,
  letterSpacing: -0.3,
);

/// medium/h7 — 14 · 자동(1.25) · -0.2
const _medH7 = TextStyle(
  fontFamily: FsTypography.family,
  fontSize: 14,
  fontWeight: FontWeight.w500,
  height: 1.25,
  letterSpacing: -0.2,
);

const _svgDir = 'assets/fs/input';

Widget _svg(String name, double size, Color color) => SvgPicture.asset(
  '$_svgDir/$name.svg',
  width: size,
  height: size,
  colorFilter: ColorFilter.mode(color, BlendMode.srcIn),
);

/// input/trailing 16 — 원 border/secondary + 흰 X (원본 색 그대로라 colorFilter 를 쓰지 않는다)
Widget _erase(VoidCallback? onTap) => GestureDetector(
  onTap: onTap,
  behavior: HitTestBehavior.opaque,
  child: Semantics(
    button: true,
    label: '입력 지우기',
    child: SvgPicture.asset('$_svgDir/trailing.svg', width: 16, height: 16),
  ),
);

/// 컨트롤러 · 포커스를 들고 보이는 상태를 정하는 공통 mixin
mixin _FieldState<T extends StatefulWidget> on State<T> {
  late final TextEditingController controller = TextEditingController(
    text: initialText,
  );
  final FocusNode focusNode = FocusNode();

  String get initialText => '';
  FsTextfieldState get fixedState;
  ValueChanged<String>? get onChanged;

  bool get disabled => fixedState == FsTextfieldState.disabled;
  bool get focused =>
      !disabled && (fixedState == FsTextfieldState.focus || focusNode.hasFocus);

  @override
  void initState() {
    super.initState();
    focusNode.addListener(() => setState(() {}));
    controller.addListener(() => setState(() {}));
  }

  @override
  void dispose() {
    controller.dispose();
    focusNode.dispose();
    super.dispose();
  }

  /// 입력 폼 지우기 — 값이 있고 포커스일 때만 (2023 typing · error · success)
  bool get showErase => focused && controller.text.isNotEmpty;

  /// 검색창 지우기 — 값이 있으면 늘 (결과를 보다가 바로 지우고 다시 찾게). Disabled 면 숨김
  bool get showEraseAlways => !disabled && controller.text.isNotEmpty;

  void clear() {
    controller.clear();
    onChanged?.call('');
  }

  Widget field({
    required String placeholder,
    required TextStyle style,
    Color placeholderColor = FsColors.contentsTertiary,
    int? maxLength,
    bool obscure = false,
    TextInputType? keyboardType,
    TextAlign textAlign = TextAlign.start,
    List<TextInputFormatter>? formatters,
    ValueChanged<String>? onSubmitted,
    int? maxLines = 1,
  }) {
    return TextField(
      controller: controller,
      focusNode: focusNode,
      enabled: !disabled,
      obscureText: obscure,
      keyboardType: keyboardType,
      textAlign: textAlign,
      maxLines: maxLines,
      inputFormatters: [
        if (maxLength != null) LengthLimitingTextInputFormatter(maxLength),
        ...?formatters,
      ],
      onChanged: onChanged,
      onSubmitted: onSubmitted,
      cursorColor: _brand,
      cursorWidth: 2,
      // Disabled 는 입력값도 contents/tertiary 로 흐린다 (2023 disabled)
      style: style.copyWith(
        color: disabled ? FsColors.contentsTertiary : FsColors.contentsPrimary,
      ),
      decoration: InputDecoration.collapsed(
        hintText: placeholder,
        hintStyle: style.copyWith(color: placeholderColor),
      ),
    );
  }
}

/// Label — medium/c1 12/18. Default · Disabled contents/secondary, Focus contents/brand
Widget _label(String text, bool focus) => Text(
  text,
  style: FsTypography.mediumC1.copyWith(
    color: focus ? _brand : FsColors.contentsSecondary,
  ),
);

Color _messageColor(FsTextfieldMessageType t) => switch (t) {
  FsTextfieldMessageType.error => FsColors.contentsError,
  FsTextfieldMessageType.success => _brand,
  FsTextfieldMessageType.info => FsColors.contentsSecondary,
};

/// 안내 문구 · 글자 수 — 오른쪽 여백 10. 안내 문구 색은 messageType, 글자 수는 contents/tertiary
Widget _foot({
  required FsTextfieldMessageType messageType,
  required bool hasMessage,
  required String message,
  required bool hasCount,
  required String count,
}) {
  return Padding(
    padding: const EdgeInsets.only(right: FsSpacing.paddingContentsSm),
    child: Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          child: hasMessage
              ? Text(
                  message,
                  style: FsTypography.mediumC1.copyWith(
                    color: _messageColor(messageType),
                  ),
                )
              : const SizedBox.shrink(),
        ),
        if (hasCount)
          Text(
            count,
            style: FsTypography.regularH8.copyWith(
              color: FsColors.contentsTertiary,
            ),
          ),
      ],
    ),
  );
}

/// 밑줄 — Default · Disabled border/tertiary, Focus border/brand
BoxDecoration _underline(bool focus) => BoxDecoration(
  border: Border(
    bottom: BorderSide(
      color: focus ? _brand : FsColors.borderTertiary,
      width: FsStroke.default_,
    ),
  ),
);

// ═══════════════════════════════════════════════════════════════════
// Input
// ═══════════════════════════════════════════════════════════════════

/// Figma inputDefault (4254:8086) — 밑줄 입력
/// [Label → 10 → 입력 줄(간격 8)] 아래 9 · 밑줄 1 → 12 → 안내 문구 · 글자 수
class FsInputDefault extends StatefulWidget {
  const FsInputDefault({
    super.key,
    // ── 디자인 콘솔 변수 ──
    this.state = FsTextfieldState.default_,
    this.hasLabel = true,
    this.label = 'Label',
    this.textPlaceholder = 'Placeholder text',
    this.hasErase = true,
    this.hasTime = false,
    this.hasView = false,
    this.hasFoot = true,
    this.hasMessage = true,
    this.message = '비밀번호 형식이 맞지 않아요',
    this.messageType = FsTextfieldMessageType.error,
    this.hasCount = true,
    this.count,
    // ── 개발 추가 ──
    this.timeText = '02:58',
    this.maxLength = 12,
    this.initialValue = '',
    this.keyboardType,
    this.onChanged,
  });

  final FsTextfieldState state;
  final bool hasLabel;
  final String label;
  final String textPlaceholder;
  final bool hasErase;
  final bool hasTime;
  final bool hasView;
  final bool hasFoot;
  final bool hasMessage;
  final String message;

  /// 개발 추가 — 안내 문구 종류
  final FsTextfieldMessageType messageType;
  final bool hasCount;

  /// 비우면 `글자 수/maxLength자`
  final String? count;
  final String timeText;
  final int maxLength;
  final String initialValue;
  final TextInputType? keyboardType;
  final ValueChanged<String>? onChanged;

  @override
  State<FsInputDefault> createState() => _FsInputDefaultState();
}

class _FsInputDefaultState extends State<FsInputDefault> with _FieldState {
  bool _revealed = false;

  @override
  String get initialText => widget.initialValue;
  @override
  FsTextfieldState get fixedState => widget.state;
  @override
  ValueChanged<String>? get onChanged => widget.onChanged;

  @override
  Widget build(BuildContext context) {
    final w = widget;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          padding: const EdgeInsets.only(bottom: 9),
          decoration: _underline(focused),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              if (w.hasLabel) ...[
                _label(w.label, focused),
                const SizedBox(height: FsSpacing.gapContentsXl),
              ],
              _InputRow(
                field: field(
                  placeholder: w.textPlaceholder,
                  style: _regH5,
                  maxLength: w.maxLength,
                  obscure: w.hasView && !_revealed,
                  keyboardType: w.keyboardType,
                ),
                hasErase: w.hasErase && showErase,
                onErase: clear,
                time: w.hasTime ? w.timeText : null,
                hasView: w.hasView,
                revealed: _revealed,
                onView: disabled
                    ? null
                    : () => setState(() => _revealed = !_revealed),
              ),
            ],
          ),
        ),
        if (w.hasFoot) ...[
          const SizedBox(height: FsSpacing.gapContents2xl),
          _foot(
            messageType: w.messageType,
            hasMessage: w.hasMessage,
            message: w.message,
            hasCount: w.hasCount,
            count: w.count ?? '${controller.text.length}/${w.maxLength}자',
          ),
        ],
      ],
    );
  }
}

/// 입력 줄 — 글자(채움) · 지우기 16 · 시간 · 눈 20, 간격 8. 높이 20
class _InputRow extends StatelessWidget {
  const _InputRow({
    required this.field,
    required this.hasErase,
    this.onErase,
    this.time,
    this.hasView = false,
    this.revealed = false,
    this.onView,
  });

  final Widget field;
  final bool hasErase;
  final VoidCallback? onErase;
  final String? time;
  final bool hasView;
  final bool revealed;
  final VoidCallback? onView;

  @override
  Widget build(BuildContext context) {
    const gap = SizedBox(width: FsSpacing.gapContentsLg);
    return SizedBox(
      height: 20,
      child: Row(
        children: [
          Expanded(child: field),
          if (hasErase) ...[gap, _erase(onErase)],
          if (time != null) ...[
            gap,
            Text(time!, style: _regH5.copyWith(color: _brand)),
          ],
          if (hasView) ...[
            gap,
            GestureDetector(
              onTap: onView,
              child: Semantics(
                button: true,
                label: revealed ? '비밀번호 가리기' : '비밀번호 보기',
                child: revealed
                    ? _svg('eyeOn', 20, FsColors.contentsTertiary)
                    : _svg('eyeOff', 20, FsColors.borderSecondary),
              ),
            ),
          ],
        ],
      ),
    );
  }
}

/// Figma inputButton (4254:8653) — 밑줄 입력 + 버튼 sm 42. 밑줄은 입력과 버튼을 함께 받친다.
/// 버튼: 글자가 있거나 포커스면 primary(포커스가 빠져도 유지) · 비어 있으면 grey · Disabled grey disable.
/// 한 번 누르면 글자가 resendButtonText('문자재발송')로 바뀐다
class FsInputButton extends StatefulWidget {
  const FsInputButton({
    super.key,
    this.state = FsTextfieldState.default_,
    this.hasLabel = true,
    this.label = 'Label',
    this.placeholder = 'Placeholder text',
    this.hasErase = true,
    this.hasView = false,
    this.hasButton = true,
    this.hasFoot = true,
    this.hasMessage = true,
    this.message = '비밀번호 형식이 맞지 않아요',
    this.messageType = FsTextfieldMessageType.error,
    this.hasCount = true,
    this.count,
    // ── 개발 추가 ──
    this.buttonText = '문자발송',
    this.resendButtonText = '문자재발송',
    this.sent,
    this.onButtonTap,
    this.maxLength = 12,
    this.keyboardType,
    this.onChanged,
  });

  final FsTextfieldState state;
  final bool hasLabel;
  final String label;
  final String placeholder;
  final bool hasErase;
  final bool hasView;
  final bool hasButton;
  final bool hasFoot;
  final bool hasMessage;
  final String message;

  /// 개발 추가 — 안내 문구 종류
  final FsTextfieldMessageType messageType;
  final bool hasCount;
  final String? count;
  final String buttonText;

  /// 개발 추가 — 한 번 누른 뒤 버튼 글자
  final String resendButtonText;

  /// 개발 추가 — 보냈는지. 주면 제어, 비우면 처음 누를 때 안에서 true
  final bool? sent;
  final VoidCallback? onButtonTap;
  final int maxLength;
  final TextInputType? keyboardType;
  final ValueChanged<String>? onChanged;

  @override
  State<FsInputButton> createState() => _FsInputButtonState();
}

class _FsInputButtonState extends State<FsInputButton> with _FieldState {
  bool _revealed = false;
  bool _sentInner = false;

  @override
  FsTextfieldState get fixedState => widget.state;
  @override
  ValueChanged<String>? get onChanged => widget.onChanged;

  @override
  Widget build(BuildContext context) {
    final w = widget;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          decoration: _underline(focused),
          child: Row(
            children: [
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.only(bottom: 9),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      if (w.hasLabel) ...[
                        _label(w.label, focused),
                        const SizedBox(height: FsSpacing.gapContentsXl),
                      ],
                      _InputRow(
                        field: field(
                          placeholder: w.placeholder,
                          style: _regH5,
                          maxLength: w.maxLength,
                          obscure: w.hasView && !_revealed,
                          keyboardType: w.keyboardType,
                        ),
                        hasErase: w.hasErase && showErase,
                        onErase: clear,
                        hasView: w.hasView,
                        revealed: _revealed,
                        onView: disabled
                            ? null
                            : () => setState(() => _revealed = !_revealed),
                      ),
                    ],
                  ),
                ),
              ),
              if (w.hasButton) ...[
                const SizedBox(width: FsSpacing.gapContentsLg),
                FsButton(
                  size: FsButtonSize.sm,
                  color: !disabled && (focused || controller.text.isNotEmpty)
                      ? FsButtonColor.primary
                      : FsButtonColor.grey,
                  state: disabled
                      ? FsButtonState.disable
                      : FsButtonState.enable,
                  btnText: (w.sent ?? _sentInner)
                      ? w.resendButtonText
                      : w.buttonText,
                  onTap: disabled
                      ? null
                      : () {
                          setState(() => _sentInner = true);
                          w.onButtonTap?.call();
                        },
                ),
              ],
            ],
          ),
        ),
        if (w.hasFoot) ...[
          const SizedBox(height: FsSpacing.gapContents2xl),
          _foot(
            messageType: w.messageType,
            hasMessage: w.hasMessage,
            message: w.message,
            hasCount: w.hasCount,
            count: w.count ?? '${controller.text.length}/${w.maxLength}자',
          ),
        ],
      ],
    );
  }
}

/// Figma inputMulti (6006:2584) — 날짜 세 칸(년 120 · 월 90 · 일 90, 간격 12).
/// 칸: 글자(regular/h5 가운데) + 단위(bold/h4 contents/secondary) · 아래 9 · 밑줄 1. 세 칸이 함께 Focus 가 된다
class FsInputMulti extends StatefulWidget {
  const FsInputMulti({
    super.key,
    this.state = FsTextfieldState.default_,
    this.hasLabel = true,
    this.label = 'Label',
    this.dateYear = 'Year',
    this.dateMonth = 'Month',
    this.dateDay = 'Day',
    this.hasFoot = true,
    this.hasMessage = true,
    this.message = '비밀번호 형식이 맞지 않아요',
    this.messageType = FsTextfieldMessageType.error,
    this.onChanged,
  });

  final FsTextfieldState state;
  final bool hasLabel;
  final String label;
  final String dateYear;
  final String dateMonth;
  final String dateDay;
  final bool hasFoot;
  final bool hasMessage;
  final String message;

  /// 개발 추가 — 안내 문구 종류
  final FsTextfieldMessageType messageType;

  /// 개발 추가 — (년, 월, 일)
  final void Function(String year, String month, String day)? onChanged;

  @override
  State<FsInputMulti> createState() => _FsInputMultiState();
}

class _FsInputMultiState extends State<FsInputMulti> {
  final _c = [
    TextEditingController(),
    TextEditingController(),
    TextEditingController(),
  ];
  final _f = [FocusNode(), FocusNode(), FocusNode()];

  @override
  void initState() {
    super.initState();
    for (final f in _f) {
      f.addListener(() => setState(() {}));
    }
  }

  @override
  void dispose() {
    for (final c in _c) {
      c.dispose();
    }
    for (final f in _f) {
      f.dispose();
    }
    super.dispose();
  }

  bool get _disabled => widget.state == FsTextfieldState.disabled;
  bool get _focus =>
      !_disabled &&
      (widget.state == FsTextfieldState.focus || _f.any((f) => f.hasFocus));

  @override
  Widget build(BuildContext context) {
    final w = widget;
    final parts = [
      (w.dateYear, '년', 120.0, 4),
      (w.dateMonth, '월', 90.0, 2),
      (w.dateDay, '일', 90.0, 2),
    ];
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      mainAxisSize: MainAxisSize.min,
      children: [
        if (w.hasLabel) ...[
          _label(w.label, _focus),
          const SizedBox(height: FsSpacing.gapContentsXl),
        ],
        Row(
          children: [
            for (var i = 0; i < 3; i++) ...[
              if (i > 0) const SizedBox(width: FsSpacing.gapContents2xl),
              Container(
                width: parts[i].$3,
                padding: const EdgeInsets.only(bottom: 9),
                decoration: _underline(_focus),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: SizedBox(
                        height: 24,
                        child: Center(
                          child: TextField(
                            controller: _c[i],
                            focusNode: _f[i],
                            enabled: !_disabled,
                            textAlign: TextAlign.center,
                            keyboardType: TextInputType.number,
                            inputFormatters: [
                              FilteringTextInputFormatter.digitsOnly,
                              LengthLimitingTextInputFormatter(parts[i].$4),
                            ],
                            onChanged: (_) => w.onChanged?.call(
                              _c[0].text,
                              _c[1].text,
                              _c[2].text,
                            ),
                            cursorColor: _brand,
                            cursorWidth: 2,
                            style: _regH5.copyWith(
                              color: _disabled
                                  ? FsColors.contentsTertiary
                                  : FsColors.contentsPrimary,
                            ),
                            decoration: InputDecoration.collapsed(
                              hintText: parts[i].$1,
                              hintStyle: _regH5.copyWith(
                                color: FsColors.contentsTertiary,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: FsSpacing.gapContentsLg),
                    Text(
                      parts[i].$2,
                      style: FsTypography.boldH4.copyWith(
                        color: _disabled
                            ? FsColors.contentsTertiary
                            : FsColors.contentsSecondary,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ],
        ),
        if (w.hasFoot) ...[
          const SizedBox(height: FsSpacing.gapContents2xl),
          _foot(
            messageType: w.messageType,
            hasMessage: w.hasMessage,
            message: w.message,
            hasCount: false,
            count: '',
          ),
        ],
      ],
    );
  }
}

/// Figma input · state=Box (2165:8861) — 여러 줄 상자 입력
/// Label → 10 → 상자(150 · 안쪽 18 · radius 8 · 테두리 1) → 12 → 글자 수. Label 색은 Focus 에도 바뀌지 않는다.
/// 최대 80자 (밑줄형은 12)
class FsInputBox extends StatefulWidget {
  const FsInputBox({
    super.key,
    this.valueType = FsTextfieldState.default_,
    this.hasLabel = true,
    this.label = 'Label',
    this.placeholder = 'Placeholder text',
    this.hasCount = true,
    this.count,
    this.maxLength = 80,
    this.height = 150,
    this.onChanged,
  });

  /// Figma valueType — Default | Focus (disabled 는 시안에 없다)
  final FsTextfieldState valueType;
  final bool hasLabel;
  final String label;
  final String placeholder;
  final bool hasCount;
  final String? count;
  final int maxLength;
  final double height;
  final ValueChanged<String>? onChanged;

  @override
  State<FsInputBox> createState() => _FsInputBoxState();
}

class _FsInputBoxState extends State<FsInputBox> with _FieldState {
  @override
  FsTextfieldState get fixedState => widget.valueType;
  @override
  ValueChanged<String>? get onChanged => widget.onChanged;

  @override
  Widget build(BuildContext context) {
    final w = widget;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      mainAxisSize: MainAxisSize.min,
      children: [
        if (w.hasLabel) ...[
          _label(w.label, false),
          const SizedBox(height: FsSpacing.gapContentsXl),
        ],
        Container(
          height: w.height,
          padding: const EdgeInsets.all(17), // 안쪽 18 − 테두리 1
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(FsRadius.md),
            border: Border.all(
              color: focused ? _brand : FsColors.borderTertiary,
              width: FsStroke.default_,
            ),
          ),
          child: field(
            placeholder: w.placeholder,
            style: _regH5.copyWith(height: 24 / 16),
            maxLength: w.maxLength,
            maxLines: null,
          ),
        ),
        if (w.hasCount) ...[
          const SizedBox(height: FsSpacing.gapContents2xl),
          Padding(
            padding: const EdgeInsets.only(right: FsSpacing.paddingContentsSm),
            child: Text(
              w.count ?? '${controller.text.length}/${w.maxLength}자',
              textAlign: TextAlign.right,
              style: FsTypography.regularH8.copyWith(
                color: FsColors.contentsTertiary,
              ),
            ),
          ),
        ],
      ],
    );
  }
}

// ═══════════════════════════════════════════════════════════════════
// Search
// ═══════════════════════════════════════════════════════════════════

/// Figma inputSearchCourse (6009:2824) — 회색 검색창 40
/// surface/secondary · radius 8 · 좌우 14 · 간격 10 · 돋보기 12 · medium/h7. 글자 색만 상태를 따른다
class FsInputSearchCourse extends StatefulWidget {
  const FsInputSearchCourse({
    super.key,
    this.state = FsTextfieldState.default_,
    this.hasErase = true,
    this.placeholder = 'Placeholder text',
    this.onChanged,
    this.onSubmitted,
  });

  final FsTextfieldState state;
  final bool hasErase;
  final String placeholder;
  final ValueChanged<String>? onChanged;
  final ValueChanged<String>? onSubmitted;

  @override
  State<FsInputSearchCourse> createState() => _FsInputSearchCourseState();
}

class _FsInputSearchCourseState extends State<FsInputSearchCourse>
    with _FieldState {
  @override
  FsTextfieldState get fixedState => widget.state;
  @override
  ValueChanged<String>? get onChanged => widget.onChanged;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 40,
      padding: const EdgeInsets.symmetric(
        horizontal: FsSpacing.paddingContentsLg,
      ),
      decoration: BoxDecoration(
        color: FsColors.surfaceSecondary,
        borderRadius: BorderRadius.circular(FsRadius.md),
      ),
      child: Row(
        children: [
          _svg('searchSm', 12, FsColors.contentsSecondary),
          const SizedBox(width: FsSpacing.gapContentsXl),
          Expanded(
            child: field(
              placeholder: widget.placeholder,
              style: _medH7,
              keyboardType: TextInputType.text,
              onSubmitted: widget.onSubmitted,
            ),
          ),
          if (widget.hasErase && showEraseAlways) ...[
            const SizedBox(width: FsSpacing.gapContentsXl),
            _erase(clear),
          ],
        ],
      ),
    );
  }
}

/// Figma inputSearchAppbar (6009:3053) — 앱바 안 검색창 48
/// surface/primary · 테두리 0.5 border/secondary · radius 8 · 왼쪽 6 · 오른쪽 16 · 간격 10 · 뒤로 가기 24 · bold/h4.
/// 자리 글자와 뒤로 가기는 contents/muted(시안 그대로)
class FsInputSearchAppbar extends StatefulWidget {
  const FsInputSearchAppbar({
    super.key,
    this.state = FsTextfieldState.default_,
    this.hasErase = true,
    this.placeholder = 'Placeholder text',
    this.onBack,
    this.onChanged,
    this.onSubmitted,
  });

  final FsTextfieldState state;
  final bool hasErase;
  final String placeholder;
  final VoidCallback? onBack;
  final ValueChanged<String>? onChanged;
  final ValueChanged<String>? onSubmitted;

  @override
  State<FsInputSearchAppbar> createState() => _FsInputSearchAppbarState();
}

class _FsInputSearchAppbarState extends State<FsInputSearchAppbar>
    with _FieldState {
  @override
  FsTextfieldState get fixedState => widget.state;
  @override
  ValueChanged<String>? get onChanged => widget.onChanged;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 48,
      padding: const EdgeInsets.only(
        left: FsSpacing.paddingContents2xs,
        right: FsSpacing.paddingContentsXl,
      ),
      decoration: BoxDecoration(
        color: FsColors.surfacePrimary,
        borderRadius: BorderRadius.circular(FsRadius.md),
        border: Border.all(
          color: FsColors.borderSecondary,
          width: FsStroke.thin,
        ),
      ),
      child: Row(
        children: [
          GestureDetector(
            onTap: widget.onBack,
            child: Semantics(
              button: true,
              label: '뒤로 가기',
              child: SvgPicture.asset(
                'assets/fs/appbar/appbarArrowBack.svg',
                width: 24,
                height: 24,
                colorFilter: const ColorFilter.mode(_muted, BlendMode.srcIn),
              ),
            ),
          ),
          const SizedBox(width: FsSpacing.gapContentsXl),
          Expanded(
            child: field(
              placeholder: widget.placeholder,
              style: FsTypography.boldH4,
              placeholderColor: _muted,
              onSubmitted: widget.onSubmitted,
            ),
          ),
          if (widget.hasErase && showEraseAlways) ...[
            const SizedBox(width: FsSpacing.gapContentsXl),
            _erase(clear),
          ],
        ],
      ),
    );
  }
}

// ═══════════════════════════════════════════════════════════════════
// Comment
// ═══════════════════════════════════════════════════════════════════

/// Figma inputComment (2165:9074) — 댓글 입력 40 · surface/secondary · radius 8 · 좌우 14 · medium/h7
class FsInputComment extends StatefulWidget {
  const FsInputComment({
    super.key,
    this.state = FsTextfieldState.default_,
    this.placeholder = '댓글을 남겨주세요.',
    this.controller,
    this.onChanged,
    this.onSubmitted,
  });

  /// Figma state — Default | Focus
  final FsTextfieldState state;
  final String placeholder;

  /// 개발 추가 — commentContainer 가 값을 들고 있을 때
  final TextEditingController? controller;
  final ValueChanged<String>? onChanged;
  final ValueChanged<String>? onSubmitted;

  @override
  State<FsInputComment> createState() => _FsInputCommentState();
}

class _FsInputCommentState extends State<FsInputComment> {
  late final TextEditingController _c =
      widget.controller ?? TextEditingController();
  final _f = FocusNode();

  @override
  void initState() {
    super.initState();
    _f.addListener(() => setState(() {}));
  }

  @override
  void dispose() {
    if (widget.controller == null) _c.dispose();
    _f.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 40,
      alignment: Alignment.centerLeft,
      padding: const EdgeInsets.symmetric(
        horizontal: FsSpacing.paddingContentsLg,
      ),
      decoration: BoxDecoration(
        color: FsColors.surfaceSecondary,
        borderRadius: BorderRadius.circular(FsRadius.md),
      ),
      child: TextField(
        controller: _c,
        focusNode: _f,
        autofocus: widget.state == FsTextfieldState.focus,
        textInputAction: TextInputAction.send,
        onChanged: widget.onChanged,
        onSubmitted: widget.onSubmitted,
        cursorColor: _brand,
        cursorWidth: 2,
        style: _medH7.copyWith(color: FsColors.contentsPrimary),
        decoration: InputDecoration.collapsed(
          hintText: widget.placeholder,
          hintStyle: _medH7.copyWith(color: FsColors.contentsTertiary),
        ),
      ),
    );
  }
}

/// Figma commentContainer (2165:9083) — 화면 아래 댓글 입력 줄
/// background/primary · 위 선 0.5 border/primary · 안쪽 18 · 간격 10.
/// 프로필 36 → [inputComment(채움) → 18 → "등록" medium/h7 contents/primary]
class FsCommentContainer extends StatefulWidget {
  const FsCommentContainer({
    super.key,
    this.placeholder = '댓글을 남겨주세요.',
    this.submitText = '등록',
    this.profile,
    this.onSubmitted,
  });

  final String placeholder;
  final String submitText;

  /// 개발 추가 — 프로필 이미지(36 원). 비우면 샘플 사진
  final ImageProvider? profile;
  final ValueChanged<String>? onSubmitted;

  @override
  State<FsCommentContainer> createState() => _FsCommentContainerState();
}

class _FsCommentContainerState extends State<FsCommentContainer> {
  final _c = TextEditingController();

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  void _submit([String? _]) {
    final text = _c.text.trim();
    if (text.isEmpty) return; // 빈 글은 등록하지 않는다
    widget.onSubmitted?.call(text);
    _c.clear();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(FsSpacing.paddingGlobal),
      decoration: const BoxDecoration(
        color: FsColors.backgroundPrimary,
        // stroke/thin 0.5 — 안쪽 선이라 높이를 늘리지 않는다
        border: Border(
          top: BorderSide(
            color: FsColors.borderPrimary,
            width: FsStroke.thin,
            strokeAlign: BorderSide.strokeAlignInside,
          ),
        ),
      ),
      child: Row(
        children: [
          ClipOval(
            child: Image(
              image:
                  widget.profile ??
                  const AssetImage('assets/fs/input/profileSample.png'),
              width: 36,
              height: 36,
              fit: BoxFit.cover,
            ),
          ),
          const SizedBox(width: FsSpacing.gapContentsXl),
          Expanded(
            child: FsInputComment(
              placeholder: widget.placeholder,
              controller: _c,
              onSubmitted: _submit,
            ),
          ),
          const SizedBox(width: FsSpacing.paddingGlobal),
          GestureDetector(
            onTap: _submit,
            child: Text(
              widget.submitText,
              style: _medH7.copyWith(color: FsColors.contentsPrimary),
            ),
          ),
        ],
      ),
    );
  }
}

// ═══════════════════════════════════════════════════════════════════
// Dropdown
// ═══════════════════════════════════════════════════════════════════

/// Figma dropdownUnderline (2165:9067) — 밑줄 드롭다운 40
/// 위 10 · 아래 9 · 오른쪽 10 · 간격 8 · regular/h5 · arrow/filled 12 (contents/primary).
/// Default: 자리 글자 tertiary · 밑줄 border/tertiary. Focus(열림): 글자 primary · 밑줄 border/brand
class FsDropdownUnderline extends StatelessWidget {
  const FsDropdownUnderline({
    super.key,
    this.state = FsTextfieldState.default_,
    this.placeholder = 'Placeholder',
    this.value,
    this.onTap,
  });

  /// Figma state — Default | Focus (disabled 면 누를 수 없다)
  final FsTextfieldState state;
  final String placeholder;

  /// 개발 추가 — 고른 값. 있으면 contents/primary
  final String? value;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final focus = state == FsTextfieldState.focus;
    final hasValue = value != null && value!.isNotEmpty;
    return GestureDetector(
      onTap: state == FsTextfieldState.disabled ? null : onTap,
      behavior: HitTestBehavior.opaque,
      child: Container(
        padding: const EdgeInsets.only(
          top: FsSpacing.paddingContentsSm,
          bottom: 9,
          right: FsSpacing.paddingContentsSm,
        ),
        decoration: _underline(focus),
        child: Row(
          children: [
            Expanded(
              child: Text(
                hasValue ? value! : placeholder,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: _regH5.copyWith(
                  color: focus || hasValue
                      ? FsColors.contentsPrimary
                      : FsColors.contentsTertiary,
                ),
              ),
            ),
            const SizedBox(width: FsSpacing.gapContentsLg),
            _svg('filledDown', 12, FsColors.contentsPrimary),
          ],
        ),
      ),
    );
  }
}

/// 드롭다운 칸 하나 (개발 추가)
class FsDropdownItem {
  const FsDropdownItem({
    this.placeholder = 'Placeholder',
    this.value,
    this.onTap,
  });

  final String placeholder;
  final String? value;
  final VoidCallback? onTap;
}

/// Figma dropdownUnderlineMultiple (2165:9028) — Label + 드롭다운 1 ~ 2개(채움 · 간격 12) + 안내 문구 · 글자 수.
/// Label 과 드롭다운 사이는 0 (드롭다운 위 여백 10 이 대신한다)
class FsDropdownUnderlineMultiple extends StatelessWidget {
  const FsDropdownUnderlineMultiple({
    super.key,
    this.state = FsTextfieldState.default_,
    this.hasLabel = true,
    this.label = 'Label',
    this.hasDropdown02 = true,
    this.dropdown01 = const FsDropdownItem(),
    this.dropdown02 = const FsDropdownItem(),
    this.hasFoot = true,
    this.hasMessage = true,
    this.message = '비밀번호 형식이 맞지 않아요',
    this.messageType = FsTextfieldMessageType.error,
    this.hasCount = true,
    this.count = '0/12자',
  });

  final FsTextfieldState state;
  final bool hasLabel;
  final String label;
  final bool hasDropdown02;
  final FsDropdownItem dropdown01;
  final FsDropdownItem dropdown02;
  final bool hasFoot;
  final bool hasMessage;
  final String message;

  /// 개발 추가 — 안내 문구 종류
  final FsTextfieldMessageType messageType;
  final bool hasCount;
  final String count;

  @override
  Widget build(BuildContext context) {
    final focus = state == FsTextfieldState.focus;
    Widget dd(FsDropdownItem item) => Expanded(
      child: FsDropdownUnderline(
        state: state,
        placeholder: item.placeholder,
        value: item.value,
        onTap: item.onTap,
      ),
    );
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      mainAxisSize: MainAxisSize.min,
      children: [
        if (hasLabel) _label(label, focus),
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            dd(dropdown01),
            if (hasDropdown02) ...[
              const SizedBox(width: FsSpacing.gapContents2xl),
              dd(dropdown02),
            ],
          ],
        ),
        if (hasFoot) ...[
          const SizedBox(height: FsSpacing.gapContents2xl),
          _foot(
            messageType: messageType,
            hasMessage: hasMessage,
            message: message,
            hasCount: hasCount,
            count: count,
          ),
        ],
      ],
    );
  }
}

/// Figma dropdownBox (2165:9056) — 테두리 상자 드롭다운 48
/// action/tertiary · 테두리 1 · radius 8 · 좌우 18 · 위아래 12 · 간격 8 · Label bold/h6 → 값 bold/h4(오른쪽) → 화살표 12.
/// Default(2165:9057 · 닫힘): border/primary + contents/tertiary. Focus(2165:9062 · 선택지 열림): border/brand + contents/brand
class FsDropdownBox extends StatelessWidget {
  const FsDropdownBox({
    super.key,
    this.state = FsTextfieldState.default_,
    this.label = 'Label',
    this.contents = 'Text',
    this.hasArrow = true,
    this.onTap,
  });

  /// Figma state — Default | Focus (disabled 면 누를 수 없고 Default 모습)
  final FsTextfieldState state;
  final String label;
  final String contents;
  final bool hasArrow;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final on = state == FsTextfieldState.focus;
    final color = on ? _brand : FsColors.contentsTertiary;
    return GestureDetector(
      onTap: state == FsTextfieldState.disabled ? null : onTap,
      behavior: HitTestBehavior.opaque,
      child: Container(
        padding: const EdgeInsets.symmetric(
          horizontal: 17,
          vertical: 11,
        ), // 18 · 12 − 테두리 1
        decoration: BoxDecoration(
          color: FsColors.actionTertiary,
          borderRadius: BorderRadius.circular(FsRadius.md),
          border: Border.all(
            color: on ? _brand : FsColors.borderPrimary,
            width: FsStroke.default_,
          ),
        ),
        child: Row(
          children: [
            Text(label, style: FsTypography.boldH6.copyWith(color: color)),
            const SizedBox(width: FsSpacing.paddingContentsXs),
            Expanded(
              child: Text(
                contents,
                textAlign: TextAlign.right,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: FsTypography.boldH4.copyWith(color: color),
              ),
            ),
            if (hasArrow) ...[
              const SizedBox(width: FsSpacing.gapContentsLg),
              _svg('filledDown', 12, color),
            ],
          ],
        ),
      ),
    );
  }
}
