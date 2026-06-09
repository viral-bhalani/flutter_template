import 'dart:io';

import 'package:flutter/material.dart';
import '../../../../../generated/locale_keys.g.dart';
import '../../../../../src/core/extentions/ui_helper_extension.dart';
import '../../../../../src/core/helper/media_selector.dart';
import '../../../../../src/shared/repositories/user_repository.dart';
import 'package:provider/provider.dart';

import '../../../../core/helper/localization_helper.dart';
import '../../../../core/style_manager/style_manager.dart';
import '../../../../core/theme_manager/theme_manager.dart';
import '../../../../shared/widgets/app_custom_dialog.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  static Route<void> route() {
    return MaterialPageRoute<void>(builder: (_) => const HomePage());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        backgroundColor: context.theme.appColors.secondary,
        title: Text(
          "Home Page",
          style: TextStyleManager.semiBold(
            fontSize: FontSize.s18,
            color: context.theme.appColors.surface,
          ),
        ),
        actions: [
          IconButton(
            onPressed: () {
              _showLogoutDialog(context);
            },
            icon: Icon(Icons.logout),
            color: context.theme.appColors.surface,
          ),
        ],
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            InkWell(
              onTap: () {
                MediaSelector().openPhotoPickerDialog(
                  context,
                  isCropperEnable: true,
                  isRoundedCropper: false,
                  callBack: (File? files) {},
                );
              },
              child: Image.asset(ImageAssets.logo),
            ),
            SizedBoxConstants.h10,
            Text(
              "Home Page",
              key: ValueKey("home_page_text"),
              style: TextStyleManager.semiBold(
                fontSize: FontSize.s18,
                color: context.theme.appColors.onSurface,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

void _showLogoutDialog(BuildContext context) {
  showDialog(
    context: context,
    builder: (context) {
      return CustomDialog(
        title: LocaleKeys.str_logout.tr(),
        content: Text(
          LocaleKeys.msg_logout_confirmation.tr(),
          style: TextStyleManager.medium(
            fontSize: FontSize.s14,
            color: context.theme.appColors.onSurface,
          ),
          textAlign: TextAlign.center,
        ),
        message: "",
        actionButton1Text: LocaleKeys.btn_no.tr(),
        actionButton2Text: LocaleKeys.btn_yes.tr(),
        onActionButton1Pressed: () {
          context.navigateBack(false);
        },
        onActionButton2Pressed: () {
          context.read<UserRepository>().logOut();
        },
      );
    },
  );
}
