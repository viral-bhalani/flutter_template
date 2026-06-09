import 'package:formz/formz.dart';

import '../form_inputs.dart';

class AnyNonEmptyInput<T> extends FormzInput<T?, ValidationError> {
  const AnyNonEmptyInput.pure([super.value]) : super.pure();

  const AnyNonEmptyInput.dirty([super.value]) : super.dirty();

  @override
  ValidationError? validator(T? value) {
    return value == null ? ValidationError.invalid : null;
  }

  AnyNonEmptyInput<T> copy({
    bool isDirty = true,
    required T? value,
  }) {
    if (isDirty) {
      return AnyNonEmptyInput.dirty(value);
    } else {
      return AnyNonEmptyInput.pure(value);
    }
  }
}
