import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:provider/provider.dart';
import '../../../../../core/extentions/ui_helper_extension.dart';
import '../../../../../core/helper/localization_helper.dart';
import '../../../../../core/style_manager/style_manager.dart';
import '../../../../../core/theme_manager/theme_manager.dart';
import '../../../../../../generated/locale_keys.g.dart';
import '../../../../../shared/widgets/widgets.dart';
import '../../login.dart';

typedef _LoginBlocBuilder = BlocBuilder<LoginCubit, LoginState>;
typedef _LoginBlocListener = BlocListener<LoginCubit, LoginState>;

class LoginPage extends StatelessWidget {
  const LoginPage({super.key});

  static Route<void> route() {
    return MaterialPageRoute<void>(
      builder:
          (_) => BlocProvider<LoginCubit>(
            create:
                (BuildContext context) =>
                    LoginCubit(userRepository: context.read()),
            child: const LoginPage(),
          ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: context.theme.appColors.surface,
        actions: [
          IconButton(
            icon: Icon(Icons.brightness_6),
            onPressed: () {
              late AppTheme provider;

              provider = Provider.of<AppTheme>(context, listen: false);

              provider.themeMode =
                  (provider.currentTheme == AppTheme.dark
                      ? ThemeMode.light
                      : ThemeMode.dark);
            },
          ),
        ],
      ),
      body: ProgressHUD(
        child: _LoginBlocListener(
          listenWhen: (previous, current) => previous.status != current.status,
          listener: (context, state) {
            context.handleStatus(
              formStatus: state.status,
              validationStatus: state.validationStatus,
              message: state.errorMessage,
              popCurrentPage: false,
            );
          },
          child: const SafeArea(
            child: AppScrollContainerColumn(
              fullScreen: true,
              children: [
                Column(
                  children: [
                    _HeaderView(),
                    SizedBoxConstants.h25,
                    _EmailInput(),
                    _PasswordInput(),
                    SizedBoxConstants.h20,
                    _SubmitButton(),
                    SizedBoxConstants.h20,
                    _ForgotPasswordButton(),
                  ],
                ),
                SizedBoxConstants.h20,
                Column(
                  mainAxisSize: MainAxisSize.max,
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    _SignUpButton(),
                    SizedBoxConstants.h40,
                    _TermsPolicyView(),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

extension on BuildContext {
  LoginCubit get cubit => read();
}

class _HeaderView extends StatelessWidget {
  const _HeaderView();

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      mainAxisSize: MainAxisSize.max,
      children: [
        const Padding(
          padding: EdgeInsets.symmetric(vertical: AppPadding.p40),
          child: AppLogo(),
        ),
        Text(
          key: const Key("login_text"),
          LocaleKeys.btnLogin.tr(),
          style: TextStyleManager.regular(
            fontSize: FontSize.s32,
            color: context.theme.appColors.onSurface,
          ),
        ),
      ],
    );
  }
}

class _EmailInput extends StatelessWidget {
  const _EmailInput();

  @override
  Widget build(BuildContext context) {
    return _LoginBlocBuilder(
      buildWhen: (previous, current) => previous.email != current.email,
      builder: (context, state) {
        return AppTextField(
          key: const Key('login_form_input_email'),
          onChanged: (value) => context.cubit.emailChanged(value),
          labelText: LocaleKeys.inputEmail.tr(),
          keyboardType: TextInputType.emailAddress,
          errorText: state.email.displayError?.getErrorMessage(
            LocaleKeys.inputPassword.tr(),
          ),
          autocorrect: false,
        );
      },
    );
  }
}

class _PasswordInput extends StatelessWidget {
  const _PasswordInput();

  @override
  Widget build(BuildContext context) {
    return _LoginBlocBuilder(
      buildWhen:
          (previous, current) =>
              previous.password != current.password ||
              previous.passwordVisible != current.passwordVisible,
      builder: (context, state) {
        return AppTextField(
          key: const Key('login_form_input_password'),
          onChanged: (value) => context.cubit.passwordChanged(value),
          labelText: LocaleKeys.inputPassword.tr(),
          obscureText: !state.passwordVisible,
          errorText: state.password.displayError?.getErrorMessage(
            LocaleKeys.inputPassword.tr(),
          ),
          suffixIcon: TextButton(
            onPressed:
                () => context.cubit.passwordVisibilityChanged(
                  !state.passwordVisible,
                ),
            child: Icon(
              state.passwordVisible
                  ? Icons.visibility_off_outlined
                  : Icons.visibility_outlined,
              color: context.theme.appColors.onSurface,
            ),
          ),
        );
      },
    );
  }
}

class _SubmitButton extends StatelessWidget {
  const _SubmitButton();

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: AppButton(
            key: Key("btn_login"),
            title: LocaleKeys.btnLogin.tr(),
            onPressed: () {
              FocusManager.instance.primaryFocus?.unfocus();
              context.cubit.loginWithCredentials();
            },
          ),
        ),
      ],
    );
  }
}

class _ForgotPasswordButton extends StatelessWidget {
  const _ForgotPasswordButton();

  @override
  Widget build(BuildContext context) {
    return Container(
      alignment: Alignment.center,
      child: TextButton(
        onPressed: () {
          //context.navigateTo(ForgotPasswordPage.route());
        },
        child: Text(
          LocaleKeys.btnForgotPassword.tr(),
          style: TextStyleManager.semiBold(
            fontSize: FontSize.s14,
            color: context.theme.appColors.onSurface,
          ).copyWith(decoration: TextDecoration.underline),
        ),
      ),
    );
  }
}

class _SignUpButton extends StatelessWidget {
  const _SignUpButton();

  @override
  Widget build(BuildContext context) {
    return Container(
      alignment: Alignment.center,
      child: RichText(
        text: TextSpan(
          text: '${LocaleKeys.strDontHaveAccount.tr()} ',
          style: TextStyleManager.medium(
            fontSize: FontSize.s14,
            color: context.theme.appColors.onSurface,
          ),
          children: <TextSpan>[
            TextSpan(
              text: LocaleKeys.strSignUp.tr(),
              style: TextStyleManager.semiBold(
                fontSize: FontSize.s14,
                color: context.theme.appColors.onSurface,
              ).copyWith(decoration: TextDecoration.underline),
              recognizer:
                  TapGestureRecognizer()
                    ..onTap = () {
                      //context.navigateTo(SignupPage.route());
                    },
            ),
            // can add more TextSpans here...
          ],
        ),
      ),
    );
  }
}

class _TermsPolicyView extends StatelessWidget {
  const _TermsPolicyView();

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          TextButton(
            onPressed: () {},
            child: Text(
              LocaleKeys.btnTermsCondition.tr(),
              style: TextStyleManager.medium(
                fontSize: FontSize.s11,
                color: context.theme.appColors.onSurface,
              ).copyWith(decoration: TextDecoration.underline),
            ),
          ),
          TextButton(
            onPressed: () {},
            child: Text(
              LocaleKeys.btnPrivacyPolicy.tr(),
              style: TextStyleManager.medium(
                fontSize: FontSize.s11,
                color: context.theme.appColors.onSurface,
              ).copyWith(decoration: TextDecoration.underline),
            ),
          ),
        ],
      ),
    );
  }
}
