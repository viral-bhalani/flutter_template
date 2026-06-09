import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:formz/formz.dart';
import '../../../../../core/extentions/ui_helper_extension.dart';
import '../../../../../core/style_manager/style_manager.dart';
import '../../../../../core/theme_manager/theme_manager.dart';
import '../../../../../../generated/locale_keys.g.dart';
import '../../../../../shared/widgets/widgets.dart';
import '../../splash.dart';

extension on BuildContext {
  SplashCubit get cubit => read();
}

class SplashPage extends StatelessWidget {
  const SplashPage({super.key});

  static Route<void> route() {
    return MaterialPageRoute<void>(
      builder: (_) => BlocProvider(
        lazy: false,
        create: (BuildContext context) => SplashCubit(
          userRepository: context.read(),
          sessionRepository: context.read(),
        ),
        child: const SplashPage(),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: Stack(
        children: [
          Positioned(
            child: Align(
              child: AppLogo(),
            ),
          ),
          Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            child: SafeArea(
              child: Align(
                alignment: Alignment.bottomCenter,
                child: _LoadingView(),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _LoadingView extends StatelessWidget {
  const _LoadingView();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(AppPadding.p12),
      child: BlocBuilder<SplashCubit, SplashState>(builder: (context, state) {
        if (state.status.isInProgress) {
          return SizedBox(
              width: AppSize.s40,
              height: AppSize.s40,
              child: AppProgressLoader());
        } else if (state.status.isFailure) {
          return Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Text(
                state.errorMessage ?? "",
                textAlign: TextAlign.center,
                style: TextStyleManager.regular(
                  color: context.theme.appColors.onSurface,
                  fontSize: FontSize.s16,
                ),
              ),
              SizedBoxConstants.h20,
              AppButton(
                title: LocaleKeys.btnRetry.tr(),
                onPressed: () => context.cubit.loadData(),
              ),
            ],
          );
        } else {
          return const SizedBox();
        }
      }),
    );
  }
}
