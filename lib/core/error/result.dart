import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:marketku/core/error/failure.dart';

part 'result.freezed.dart';

@freezed
sealed class Result<T> with _$Result<T> {
  const factory Result.success(T data) = _Success<T>;
  const factory Result.failure(Failure failure) = _Failure<T>;
}

extension ResultX<T> on Result<T> {
  bool get isSuccess => maybeWhen(success: (_) => true, orElse: () => false);
  T? get dataOrNull => whenOrNull(success: (d) => d);
  Failure? get failureOrNull => whenOrNull(failure: (f) => f);
}