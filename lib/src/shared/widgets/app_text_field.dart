import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../core/style_manager/style_manager.dart';

class AppTextField extends StatelessWidget {
  const AppTextField({
    super.key,
    this.initialValue,
    this.onChanged,
    this.labelText,
    this.hintText,
    this.errorText,
    this.obscureText = false,
    this.keyboardType,
    this.prefixIcon,
    this.suffixIcon,
    this.minLines,
    this.maxLines = 1,
    this.inputController,
    this.textCapitalization = TextCapitalization.none,
    this.autofocus = false,
    this.inputBorder,
    this.disableBorder,
    this.enableBorder,
    this.focusBorder,
    this.focusNode,
    this.hintStyle,
    this.readOnly,
    this.removePadding = false,
    this.onTap,
    this.mainAxisSize = MainAxisSize.max,
    this.autocorrect = true,
    this.inputDecoration,
    this.inputFormatters,
  });

  final String? initialValue;
  final ValueChanged<String>? onChanged;

  final String? labelText;
  final String? hintText;
  final String? errorText;
  final int? minLines;
  final int? maxLines;

  final bool obscureText;
  final TextInputType? keyboardType;
  final TextCapitalization textCapitalization;

  final Widget? prefixIcon;
  final Widget? suffixIcon;

  final TextEditingController? inputController;
  final bool autofocus;
  final FocusNode? focusNode;
  final InputBorder? inputBorder;
  final InputBorder? focusBorder;
  final InputBorder? enableBorder;
  final InputBorder? disableBorder;
  final TextStyle? hintStyle;

  final bool removePadding;
  final bool? readOnly;
  final MainAxisSize mainAxisSize;
  final GestureTapCallback? onTap;
  final bool autocorrect;
  final InputDecoration? inputDecoration;
  final List<TextInputFormatter>? inputFormatters;
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: removePadding ? 0 : 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: mainAxisSize,
        children: [
          // if (labelText != null) _getLabel(context),
          // if (!removePadding) const SizedBox(height: 8),
          _getInput(),
        ],
      ),
    );
  }

  // Widget _getLabel(BuildContext context) {
  //   return Text(
  //     labelText ?? "",
  //     textAlign: TextAlign.left,
  //     style: const TextStyle(
  //       fontSize: FontSize.s16,
  //       color: ColorManager.black,
  //     ),
  //   );
  // }

  Widget _getInput() {
    return TextFormField(
      autofocus: autofocus,
      focusNode: focusNode,
      controller: inputController,
      initialValue: inputController == null ? initialValue : null,
      onChanged: onChanged,
      obscureText: obscureText,
      keyboardType: keyboardType,
      readOnly: readOnly ?? false,
      onTap: onTap,
      textCapitalization: textCapitalization,
      inputFormatters: inputFormatters,
      decoration: inputDecoration ??
          InputDecoration(
            hintStyle: hintStyle,
            border: inputBorder,
            focusedBorder: focusBorder,
            enabledBorder: enableBorder,
            disabledBorder: disableBorder,
            labelText: labelText,
            hintText: hintText,
            errorText: errorText,
            suffixIcon: suffixIcon,
            suffixIconConstraints: const BoxConstraints(maxHeight: 40),
            prefixIcon: prefixIcon,
            prefixIconConstraints: const BoxConstraints(maxHeight: 40),
            errorMaxLines: 5,
          ),
      style: TextStyleManager.regular(fontSize: FontSize.s16),
      minLines: minLines,
      maxLines: maxLines,
      autocorrect: autocorrect,
    );
  }
}
