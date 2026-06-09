import 'package:flutter/material.dart';
import '../../core/style_manager/style_manager.dart';

class AppProgressLoader extends StatelessWidget {
  const AppProgressLoader({super.key, this.color});

  final Color? color;
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: AppSize.s40,
      height: AppSize.s40,
      child: CircularProgressIndicator(),
    );
  }
}
