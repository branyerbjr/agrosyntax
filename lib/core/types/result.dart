class Result<T> {
  final T? _value;
  final Object? _error;

  const Result._(this._value, this._error);

  bool get isSuccess => _error == null;
  bool get isFailure => _error != null;

  T get value {
    final T? v = _value;
    if (v == null) throw StateError('No value present');
    return v;
  }

  Object get error {
    final Object? e = _error;
    if (e == null) throw StateError('No error present');
    return e;
  }

  static Result<T> ok<T>(T value) => Result<T>._(value, null);
  static Result<T> fail<T>(Object error) => Result<T>._(null, error);
}


