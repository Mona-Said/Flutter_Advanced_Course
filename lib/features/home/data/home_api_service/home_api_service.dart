import 'package:appointment_app/core/networking/app_constants.dart';
import 'package:appointment_app/features/home/data/home_api_service/home_constants.dart';
import 'package:appointment_app/features/home/data/models/home_spcialization_response_model.dart';
import 'package:dio/dio.dart';
import 'package:retrofit/error_logger.dart';
import 'package:retrofit/http.dart';
part 'home_api_service.g.dart';

@RestApi(baseUrl: AppConstants.appBaseUrl)
abstract class HomeApiService {

 factory HomeApiService(Dio dio)= _HomeApiService;

  @GET(HomeConstants.specializationEP)
  Future<HomeSpecializationModel> getSpecializationData();




  
}