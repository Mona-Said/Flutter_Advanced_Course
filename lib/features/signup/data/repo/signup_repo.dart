import 'package:appointment_app/core/networking/api_error_handler.dart';
import 'package:appointment_app/core/networking/api_result.dart';
import 'package:appointment_app/core/networking/api_service.dart';
import 'package:appointment_app/core/networking/error_model.dart';
import 'package:appointment_app/features/signup/data/models/signup_request_model.dart';
import 'package:appointment_app/features/signup/data/models/signup_response_model.dart';

class SignUpRepo {
  final ApiService _apiService;
  const SignUpRepo(this._apiService);

  Future<ApiResult<SignUpResponseModel>> signUp(
    SignUpRequestModel signUpRequestModel,
  ) async {
    try {
      final response = await _apiService.signUp(signUpRequestModel);
      return ApiResult.success(response);
    } catch (error) {
      return ApiResult.failure(ErrorHandler.handle(error));
    }
  }
}
