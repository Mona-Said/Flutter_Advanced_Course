import 'package:appointment_app/core/networking/api_error_handler.dart';
import 'package:appointment_app/core/networking/api_result.dart';
import 'package:appointment_app/features/home/data/home_api_service/home_api_service.dart';
import 'package:appointment_app/features/home/data/models/home_spcialization_response_model.dart';

class HomeRepo {
  final HomeApiService _homeApiService;

  HomeRepo(this._homeApiService);

  Future<ApiResult<HomeSpecializationModel>> getSpecializationData()async{
    try {
     final response = await _homeApiService.getSpecializationData();
     return ApiResult.success(response);
 
    } catch (error) {
      return ApiResult.failure(ApiErrorHandler.handle(error));
       
    }
  }
  
}