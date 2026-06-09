import 'package:flutter/material.dart';
import '../../../src/core/theme_manager/theme_manager.dart';
import '../../core/style_manager/style_manager.dart';

class CustomDialog extends StatelessWidget {
  final String? title;
  final String message;
  final String actionButton1Text;
  final String actionButton2Text;
  final Widget? content;
  final double? fontSize;
  final VoidCallback onActionButton1Pressed;
  final VoidCallback onActionButton2Pressed;

  const CustomDialog({
    super.key,
    this.title,
    required this.message,
    required this.actionButton1Text,
    required this.actionButton2Text,
    this.content,
    required this.onActionButton1Pressed,
    required this.onActionButton2Pressed,
    this.fontSize,
  });

  @override
  Widget build(BuildContext context) {
    return AlertDialog.adaptive(
      backgroundColor: context.theme.appColors.surface,
      insetPadding: const EdgeInsets.symmetric(horizontal: AppPadding.p8),
      actionsAlignment: MainAxisAlignment.spaceAround,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppSize.s4),
      ),
      title:
          title != null
              ? Text(
                title ?? "",
                style: TextStyleManager.medium(
                  fontSize: FontSize.s20,
                  color: context.theme.appColors.onSurface,
                ),
              )
              : null,
      content:
          content ??
          Text(
            message,
            style: TextStyleManager.regular(
              fontSize: fontSize ?? FontSize.s16,
              color: context.theme.appColors.onSurface,
            ),
          ),
      actions: [
        TextButton(
          onPressed: () => onActionButton1Pressed(),
          child: Text(
            actionButton1Text,
            style: TextStyleManager.medium(
              fontSize: FontSize.s16,
              color: context.theme.appColors.onSurface,
            ),
          ),
        ),
        TextButton(
          onPressed: () => onActionButton2Pressed(),
          child: Text(
            actionButton2Text,
            style: TextStyleManager.medium(
              fontSize: FontSize.s16,
              color: context.theme.appColors.onSurface,
            ),
          ),
        ),
      ],
    );
  }
}
