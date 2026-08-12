
import 'package:appointment_app/core/networking/error_model.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
part  'signup_state.freezed.dart';
@Freezed()
class SignUpState<T> with _$SignUpState<T> {
  const factory SignUpState.initial() = _Initial;
  const factory SignUpState.loading() = Loading;
  const factory SignUpState.success(T data) = Success;
  const factory SignUpState.error(ApiErrorModel apiErrorModel) = Error;
}
