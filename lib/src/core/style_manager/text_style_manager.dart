part of "style_manager.dart";

abstract class TextStyleManager {
  static TextStyle _getTextStyle(
    double fontSize,
    FontWeight fontWeight,
    Color? color,
  ) {
    return GoogleFonts.outfit(
        textStyle: TextStyle(
      fontSize: fontSize,
      color: color,
      fontWeight: fontWeight,
    ));
  }

  // Light text style, weight: 300
  static TextStyle light({
    double fontSize = FontSize.s12,
    Color? color,
  }) {
    return _getTextStyle(
      fontSize,
      FontWeightManager.light,
      color,
    );
  }

  // Regular style, weight: 400
  static TextStyle regular({
    double fontSize = FontSize.s12,
    Color? color,
  }) {
    return _getTextStyle(
      fontSize,
      FontWeightManager.regular,
      color,
    );
  }

  // Medium text style, weight: 500
  static TextStyle medium({
    double fontSize = FontSize.s12,
    Color? color,
  }) {
    return _getTextStyle(
      fontSize,
      FontWeightManager.medium,
      color,
    );
  }

  // Semi-Bold text style, weight: 600
  static TextStyle semiBold({
    double fontSize = FontSize.s12,
    Color? color,
  }) {
    return _getTextStyle(
      fontSize,
      FontWeightManager.semiBold,
      color,
    );
  }

  // Bold text style, weight: 700
  static TextStyle bold({
    double fontSize = FontSize.s12,
    Color? color,
  }) {
    return _getTextStyle(
      fontSize,
      FontWeightManager.bold,
      color,
    );
  }
}
