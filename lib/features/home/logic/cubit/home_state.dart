import 'package:appointment_app/core/networking/api_error_handler.dart';
import 'package:appointment_app/features/home/data/models/home_spcialization_response_model.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
part  'home_state.freezed.dart';
@freezed
class HomeState with _$HomeState {
  const factory HomeState.initial() = _Initial;
  const factory HomeState.loading() = Loading;
  const factory HomeState.success(List<Data>? data) = Success;
  const factory HomeState.error(ErrorHandler error) = Error;

  const factory HomeState.doctorsSuccess(List<Doctors>? doctors) = DoctorsSuccess;
  const factory HomeState.doctorsError(ErrorHandler error) = DoctorsError;
}
