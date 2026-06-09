import 'package:flutter/material.dart';
import '../../../src/core/theme_manager/theme_manager.dart';

import '../../core/style_manager/style_manager.dart';

class AppButton extends StatelessWidget {
  const AppButton({
    super.key,
    required this.onPressed,
    required this.title,
    this.titleStyle,
    this.padding,
    this.backgroundColor,
    this.foregroundColor,
    this.borderColor,
    this.borderWidth,
    this.landing,
    this.trailing,
  });

  final String title;
  final TextStyle? titleStyle;
  final EdgeInsets? padding;
  final VoidCallback? onPressed;

  final Color? backgroundColor;
  final Color? foregroundColor;
  final Color? borderColor;
  final double? borderWidth;

  final Widget? trailing;
  final Widget? landing;

  BorderSide? _getButtonBorderSide(BuildContext context) {
    if (borderColor == null) return null;
    return BorderSide(
      width: borderWidth ?? 2,
      color: borderColor ?? context.theme.appColors.primary,
    );
  }

  @override
  Widget build(BuildContext context) {
    return TextButton(
      onPressed: onPressed,
      style: TextButton.styleFrom(
        backgroundColor: backgroundColor ?? context.theme.appColors.primary,
        overlayColor: context.theme.appColors.surface,
        padding: padding ??
            const EdgeInsets.symmetric(
              vertical: AppPadding.p12,
              horizontal: AppPadding.p24,
            ),
        side: _getButtonBorderSide(context),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (landing != null)
            Padding(
              padding: const EdgeInsets.only(right: AppPadding.p6),
              child: landing,
            ),
          Padding(
            padding: landing != null
                ? const EdgeInsets.only(right: AppPadding.p6)
                : EdgeInsets.zero,
            child: Text(
              title,
              textAlign: TextAlign.center,
              style: titleStyle ??
                  TextStyleManager.medium(
                    fontSize: FontSize.s16,
                    color: foregroundColor ?? context.theme.appColors.onPrimary,
                  ),
            ),
          ),
          if (trailing != null)
            Padding(
              padding: const EdgeInsets.only(left: AppPadding.p12),
              child: trailing,
            ),
        ],
      ),
    );
  }
}
