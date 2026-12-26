import 'dart:async';

typedef AsyncValueChanged<T> = FutureOr<void> Function(T value);
