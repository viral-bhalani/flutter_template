import 'package:flutter/material.dart';

import '../../core/style_manager/style_manager.dart';

class AppScrollContainerColumn extends StatelessWidget {
  const AppScrollContainerColumn({
    super.key,
    this.padding = const EdgeInsets.symmetric(horizontal: AppPadding.p24),
    this.crossAxisAlignment = CrossAxisAlignment.center,
    this.fullScreen = false,
    required this.children,
  });

  final EdgeInsetsGeometry? padding;
  final CrossAxisAlignment crossAxisAlignment;
  final bool fullScreen;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    if (fullScreen) {
      return LayoutBuilder(
        builder: (BuildContext context, BoxConstraints constraints) {
          return _getScrollView(
            constraints: BoxConstraints(
              minHeight: constraints.maxHeight,
              maxHeight: double.infinity,
            ),
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
          );
        },
      );
    } else {
      return _getScrollView();
    }
  }

  SingleChildScrollView _getScrollView({
    BoxConstraints? constraints,
    MainAxisAlignment mainAxisAlignment = MainAxisAlignment.start,
  }) {
    return SingleChildScrollView(
      child: Container(
        constraints: constraints,
        padding: padding,
        child: Column(
          mainAxisAlignment: mainAxisAlignment,
          crossAxisAlignment: crossAxisAlignment,
          children: children,
        ),
      ),
    );
  }
}
