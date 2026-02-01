import 'package:freezed_annotation/freezed_annotation.dart';

part 'data_state.freezed.dart';

@freezed
abstract class DataState<T> with _$DataState<T> {
  const factory DataState({
    @Default(false) bool isLoading,
    String? errorMessage, 
    T? data,
  }) = _DataState<T>;

}