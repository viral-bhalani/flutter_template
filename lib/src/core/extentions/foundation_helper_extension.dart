import '../helper/localization_helper.dart';

extension StringExtension on String {
  String? nonEmptyOrNull({bool shouldTrim = true}) {
    final trimmed = shouldTrim ? trim() : this;
    return trimmed.isNotEmpty ? this : null;
  }
}

extension ListExtension<T> on List<T> {
  List<T> byRemovingFrom(List<T> otherList) {
    var list = List<T>.from(this);
    for (final e in otherList) {
      list.remove(e);
    }
    return list;
  }
}

extension Unique<E, Id> on List<E> {
  List<E> unique([Id Function(E element)? id, bool inplace = true]) {
    final ids = <Id>{};
    var list = inplace ? this : List<E>.from(this);
    list.retainWhere((x) => ids.add(id != null ? id(x) : x as Id));
    return list;
  }
}

extension MyExtension on DateTime {
  String toFormatString(String pattern) {
    try {
      return DateFormat(pattern).format(this);
    } catch (e) {
      return "";
    }
  }
}
