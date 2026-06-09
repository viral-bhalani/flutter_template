import 'package:formz/formz.dart';

import 'validation_error.dart';

class ConfirmedPasswordFormInput extends FormzInput<String, ValidationError> {
  const ConfirmedPasswordFormInput.pure({
    this.skipEmpty = false,
    this.password = '',
    String value = '',
  }) : super.pure(value);

  const ConfirmedPasswordFormInput.dirty({
    this.skipEmpty = false,
    required this.password,
    String value = '',
  }) : super.dirty(value);

  /// The original password.
  final String password;

  final bool skipEmpty;

  @override
  ValidationError? validator(String? value) {
    final validValue = value ?? '';
    if (!skipEmpty && validValue.isEmpty) {
      return ValidationError.empty;
    }
    return value == password ? null : ValidationError.invalid;
  }

  ConfirmedPasswordFormInput copy({
    bool isDirty = true,
    required String value,
    String? password,
  }) {
    if (isDirty) {
      return ConfirmedPasswordFormInput.dirty(
        password: password ?? this.password,
        value: value,
      );
    } else {
      return ConfirmedPasswordFormInput.pure(
        password: password ?? this.password,
        value: value,
      );
    }
  }

  @override
  int get hashCode => Object.hashAll([value, isPure, password]);

  @override
  bool operator ==(Object other) {
    if (other.runtimeType != runtimeType) return false;
    return other is ConfirmedPasswordFormInput &&
        other.value == value &&
        other.isPure == isPure &&
        other.password == password;
  }
}
