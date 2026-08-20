extension IterableExtension<T> on Iterable<T> {
  /// Returns the first element that satisfies the given [predicate], or `null`
  /// if no such element is found.
  ///
  /// This method is similar to [firstWhere], but it returns `null` instead of
  /// throwing an exception when no matching element is found.
  T? firstWhereOrNull(bool Function(T element) predicate) {
    for (final element in this) {
      if (predicate(element)) {
        return element;
      }
    }
    return null;
  }
}