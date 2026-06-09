import 'package:easy_localization/easy_localization.dart';
import '../../../src/core/services/api_error.dart';
import 'package:form_inputs/form_inputs.dart';
import '../../../generated/locale_keys.g.dart';
export 'package:easy_localization/easy_localization.dart';

abstract class LocalizationHelper {
  static String get unknownErrorMessage => LocaleKeys.msgUnknownError.tr();

  static String get unknownInternetNotAvailableMessage =>
      LocaleKeys.msgInternetNotAvailable.tr();
}

typedef ValidationErrorLocalizationCustomization = Map<ValidationError, String>;

extension ValidationErrorLocalizationCustomizations
    on ValidationErrorLocalizationCustomization {
  static ValidationErrorLocalizationCustomization invalid(String message) {
    return {
      ValidationError.invalid: message,
    };
  }

  ValidationErrorLocalizationCustomization apply(
      ValidationError error, String message) {
    this[error] = message;
    return this;
  }
}

extension ValidationErrorLocalization on ValidationError {
  static String get passwordErrorMessage => LocaleKeys.msgPasswordError
      .tr(namedArgs: {"special_characters": r"#, ?, !, @, $, %, ^, &, *, -"});

  String getPasswordErrorMessage() {
    return getErrorMessage(LocaleKeys.inputPassword.tr(),
        customize: ValidationErrorLocalizationCustomizations.invalid(
            ValidationErrorLocalization.passwordErrorMessage));
  }

  String getConfirmPasswordErrorMessage() {
    return getErrorMessage(LocaleKeys.inputConfirmPassword.tr(),
        customize: ValidationErrorLocalizationCustomizations.invalid(
            LocaleKeys.msgConfirmPasswordError.tr()));
  }

  String getErrorMessage(
    String field, {
    ValidationErrorLocalizationCustomization? customize,
  }) {
    final customError = customize?[this];
    if (customError != null) return customError;
    switch (this) {
      case ValidationError.empty:
        return "$field can not be empty.";
      case ValidationError.invalid:
        return "$field has invalid value.";
      case ValidationError.notSelected:
        return "You must select $field";
    }
  }
}

extension APIErrorLocalization on APIErrorType {
  String getErrorMessage() {
    switch (this) {
      case APIErrorType.unknown:
        return LocaleKeys.msgUnknownError.tr();
      case APIErrorType.connectionError:
        return LocaleKeys.msgInternetNotAvailable.tr();
      case APIErrorType.cancel:
        return LocaleKeys.msgUnknownError.tr();
      case APIErrorType.dataNotAvailable:
        return LocaleKeys.msgUnknownError.tr();
      case APIErrorType.badRequest:
        return LocaleKeys.msgUnknownError.tr();
      case APIErrorType.resourceNotFound:
      case APIErrorType.unauthorized:
        return LocaleKeys.msgUnknownError.tr();
    }
  }
}
