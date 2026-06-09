import 'package:formz/formz.dart';

import 'validation_error.dart';

class NonEmptyInput extends FormzInput<String, ValidationError> {
  const NonEmptyInput.pure([super.value = '']) : super.pure();

  const NonEmptyInput.dirty([super.value = '']) : super.dirty();

  @override
  ValidationError? validator(String? value) {
    return value?.isNotEmpty == true ? null : ValidationError.empty;
  }

  NonEmptyInput copy({
    bool isDirty = true,
    required String value,
  }) {
    if (isDirty) {
      return NonEmptyInput.dirty(value);
    } else {
      return NonEmptyInput.pure(value);
    }
  }
}
