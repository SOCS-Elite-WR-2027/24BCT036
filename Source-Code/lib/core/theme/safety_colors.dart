import 'package:material_ui/material_ui.dart';

/// Semantic safety colors shared across light and dark Material 3 themes.
@immutable
class SafetyColors extends ThemeExtension<SafetyColors> {
  const SafetyColors({
    required this.pass,
    required this.passContainer,
    required this.caution,
    required this.cautionContainer,
    required this.fail,
    required this.failContainer,
    required this.info,
    required this.infoContainer,
  });

  final Color pass;
  final Color passContainer;
  final Color caution;
  final Color cautionContainer;
  final Color fail;
  final Color failContainer;
  final Color info;
  final Color infoContainer;

  static const light = SafetyColors(
    pass: Color(0xFF15803D),
    passContainer: Color(0xFFDCFCE7),
    caution: Color(0xFFB45309),
    cautionContainer: Color(0xFFFEF3C7),
    fail: Color(0xFFB91C1C),
    failContainer: Color(0xFFFEE2E2),
    info: Color(0xFF1D4ED8),
    infoContainer: Color(0xFFDBEAFE),
  );

  static const dark = SafetyColors(
    pass: Color(0xFF4ADE80),
    passContainer: Color(0xFF14351F),
    caution: Color(0xFFFBBF24),
    cautionContainer: Color(0xFF3D2A09),
    fail: Color(0xFFF87171),
    failContainer: Color(0xFF3F1717),
    info: Color(0xFF60A5FA),
    infoContainer: Color(0xFF142B4A),
  );

  @override
  ThemeExtension<SafetyColors> copyWith({
    Color? pass,
    Color? passContainer,
    Color? caution,
    Color? cautionContainer,
    Color? fail,
    Color? failContainer,
    Color? info,
    Color? infoContainer,
  }) {
    return SafetyColors(
      pass: pass ?? this.pass,
      passContainer: passContainer ?? this.passContainer,
      caution: caution ?? this.caution,
      cautionContainer: cautionContainer ?? this.cautionContainer,
      fail: fail ?? this.fail,
      failContainer: failContainer ?? this.failContainer,
      info: info ?? this.info,
      infoContainer: infoContainer ?? this.infoContainer,
    );
  }

  @override
  ThemeExtension<SafetyColors> lerp(covariant SafetyColors? other, double t) {
    if (other == null) return this;
    return SafetyColors(
      pass: Color.lerp(pass, other.pass, t)!,
      passContainer: Color.lerp(passContainer, other.passContainer, t)!,
      caution: Color.lerp(caution, other.caution, t)!,
      cautionContainer: Color.lerp(cautionContainer, other.cautionContainer, t)!,
      fail: Color.lerp(fail, other.fail, t)!,
      failContainer: Color.lerp(failContainer, other.failContainer, t)!,
      info: Color.lerp(info, other.info, t)!,
      infoContainer: Color.lerp(infoContainer, other.infoContainer, t)!,
    );
  }

  static SafetyColors of(BuildContext context) =>
      Theme.of(context).extension<SafetyColors>() ?? light;
}
