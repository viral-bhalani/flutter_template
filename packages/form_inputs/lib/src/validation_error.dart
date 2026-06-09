import 'package:collection/collection.dart';

enum ValidationError {
  empty,
  invalid,
  notSelected,
}

extension ValidationErrorX on ValidationError {
  static ValidationError? combineErrors(List<ValidationError?> errors) {
    return errors.nonNulls.firstOrNull;
  }
}
