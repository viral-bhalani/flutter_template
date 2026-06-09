import 'package:formz/formz.dart';

import 'validation_error.dart';

class BooleanInput extends FormzInput<bool, ValidationError> {
  const BooleanInput.pure([super.value = false]) : super.pure();

  const BooleanInput.dirty([super.value = false]) : super.dirty();

  @override
  ValidationError? validator(bool? value) {
    return value == true ? null : ValidationError.notSelected;
  }

  BooleanInput copy({
    bool isDirty = true,
    required bool value,
  }) {
    if (isDirty) {
      return BooleanInput.dirty(value);
    } else {
      return BooleanInput.pure(value);
    }
  }
}
