import 'package:form_inputs/src/validation_error.dart';
import 'package:formz/formz.dart';

class RegexInput extends FormzInput<String, ValidationError> {
  const RegexInput.pure({
    required this.regex,
    this.skipEmpty = false,
    String value = '',
  }) : super.pure(value);

  const RegexInput.dirty({
    required this.regex,
    this.skipEmpty = false,
    String value = '',
  }) : super.dirty(value);

  final String regex;

  final bool skipEmpty;

  @override
  ValidationError? validator(String? value) {
    final validValue = value ?? '';

    if (validValue.isEmpty) {
      if (skipEmpty) {
        return null;
      } else {
        return ValidationError.empty;
      }
    }

    return RegExp(regex).hasMatch(validValue) ? null : ValidationError.invalid;
  }

  RegexInput copy({
    bool isDirty = true,
    required String value,
  }) {
    if (isDirty) {
      return RegexInput.dirty(
        regex: regex,
        skipEmpty: skipEmpty,
        value: value,
      );
    } else {
      return RegexInput.pure(
        regex: regex,
        skipEmpty: skipEmpty,
        value: value,
      );
    }
  }
}

class RegularExpressions {
  static const String userName = r'^[A-Za-z0-9_.-]{3,15}$';
  static const String email = r'[a-zA-Z0-9._-]+@[a-z]+\.+[a-z]+';
  static const String mobileNumber = r'^\d{10}$';
  static const String password =
      r'^(?=.*?[A-Z])(?=.*?[a-z])(?=.*?[0-9])(?=.*?[#?!@$%^&*-]).{8,}$';
  static const String url =
      r'((https?:www\.)|(https?:\/\/)|(www\.))[-a-zA-Z0-9@:%._\+~#=]{1,256}\.[a-zA-Z0-9]{1,6}(\/[-a-zA-Z0-9()@:%_\+.~#?&\/=]*)?';
}
