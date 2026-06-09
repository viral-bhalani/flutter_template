import 'package:flutter/material.dart';
import 'package:formz/formz.dart';

import '../../shared/widgets/app_progress_hud.dart';
import '../style_manager/style_manager.dart';
import '../theme_manager/theme_manager.dart';

extension SizedBoxConstants on SizedBox {
  // Height/vertical sized box
  static const h2 = SizedBox(height: 2);
  static const h5 = SizedBox(height: 5);
  static const h8 = SizedBox(height: 8);
  static const h10 = SizedBox(height: 10);
  static const h12 = SizedBox(height: 12);
  static const h15 = SizedBox(height: 15);
  static const h18 = SizedBox(height: 18);
  static const h20 = SizedBox(height: 20);
  static const h25 = SizedBox(height: 25);
  static const h30 = SizedBox(height: 30);
  static const h40 = SizedBox(height: 40);
  static const h60 = SizedBox(height: 60);
  static const h80 = SizedBox(height: 80);

  // Width/horizontal sized box
  static const w0 = SizedBox();
  static const w5 = SizedBox(width: 5);
  static const w10 = SizedBox(width: 10);
  static const w16 = SizedBox(width: 16);
  static const w20 = SizedBox(width: 20);
}

extension TextSpanHighlight on TextSpan {
  static List<TextSpan> highlightOccurrences({
    required String source,
    required String query,
    required TextStyle highlightTextStyle,
  }) {
    if (query.isEmpty || !source.toLowerCase().contains(query.toLowerCase())) {
      return [TextSpan(text: source)];
    }
    final matches = query.toLowerCase().allMatches(source.toLowerCase());

    int lastMatchEnd = 0;

    final List<TextSpan> children = [];
    for (var i = 0; i < matches.length; i++) {
      final match = matches.elementAt(i);

      if (match.start != lastMatchEnd) {
        children.add(TextSpan(
          text: source.substring(lastMatchEnd, match.start),
        ));
      }

      children.add(TextSpan(
        text: source.substring(match.start, match.end),
        style: highlightTextStyle,
      ));

      if (i == matches.length - 1 && match.end != source.length) {
        children.add(TextSpan(
          text: source.substring(match.end, source.length),
        ));
      }

      lastMatchEnd = match.end;
    }
    return children;
  }
}

extension BuildContextNavigationManager on BuildContext {
  void navigateToRoot() {
    Navigator.of(this).popUntil((Route<dynamic> route) => route.isFirst);
  }

  Future<T?> navigateTo<T extends Object?>(Route<T> route) {
    return Navigator.of(this).push(route);
  }

  Future<T?> navigateReplace<T extends Object?, TO extends Object?>(
      Route<T> newRoute,
      {TO? result}) {
    return Navigator.of(this).pushReplacement(newRoute, result: result);
  }

  void navigateBack<T extends Object?>([T? result]) {
    return Navigator.of(this).pop(result);
  }

  void navigateBackUntil(RoutePredicate predicate) {
    return Navigator.of(this).popUntil(predicate);
  }
}

extension BuildContextStatusManager on BuildContext {
  void handleStatus({
    required FormzSubmissionStatus formStatus,
    required bool validationStatus,
    bool skipValidationStatus = false,
    String? message,
    bool popCurrentPage = true,
    Object? popItem,
  }) {
    bool showMessage = false;

    if (validationStatus || skipValidationStatus) {
      if (formStatus.isInProgress) {
        ProgressHUD.of(this)?.show();
      } else if (formStatus.isSuccess || formStatus.isFailure) {
        ProgressHUD.of(this)?.dismiss();
        showMessage = true;

        if (popCurrentPage && formStatus.isSuccess) {
          navigateBack(popItem);
        }
      }
    } else {
      showMessage = formStatus.isFailure;
    }

    if (showMessage && message?.isNotEmpty != false) {
      showSnackBar(message ?? '');
    }
  }
}

extension BuildContextSnackbarManager on BuildContext {
  void showSnackBar(
    String message, {
    int duration = 2,
    SnackBarAction? action,
  }) {
    if (message.isEmpty) {
      return;
    }

    final snackBar = SnackBar(
      content: Text(
        message,
        style: TextStyleManager.medium(
          color: theme.appColors.onPrimary,
          fontSize: FontSize.s14,
        ),
      ),
      backgroundColor: theme.appColors.primary,
      duration: Duration(seconds: duration),
      action: action,
    );

    ScaffoldMessenger.of(this)
      ..hideCurrentSnackBar()
      ..showSnackBar(snackBar);
  }
}
