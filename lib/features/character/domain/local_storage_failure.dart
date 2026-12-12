final class LocalStorageFailure implements Exception {
  const LocalStorageFailure(this.cause);
  final Exception cause;
}
