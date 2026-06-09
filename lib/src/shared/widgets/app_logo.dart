import 'package:flutter/material.dart';

import '../../core/style_manager/style_manager.dart';

class AppLogo extends StatelessWidget {
  const AppLogo({super.key});

  @override
  Widget build(BuildContext context) {
    final logo = Image.asset(
      ImageAssets.logo,
      fit: BoxFit.fitHeight,
      height: 65,
    );
    return logo;
  }
}
