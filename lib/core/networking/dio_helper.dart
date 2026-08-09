import 'package:appointment_app/core/helpers/constants_strings.dart';
import 'package:appointment_app/core/helpers/shared_pref.dart';
import 'package:dio/dio.dart';
import 'package:pretty_dio_logger/pretty_dio_logger.dart';

class DioHelper {
  // private constructor, could not take object rom it
  DioHelper._();

  static Dio? dio;

  static Dio getDio() {
    Duration timeOut = const Duration(seconds: 30);

    if (dio == null) {
      dio = Dio();
      dio?.options.receiveTimeout = timeOut;
      dio?.options.connectTimeout = timeOut;
      addInterceptors();
      addHeaders();
      return dio!;
    } else {
      return dio!;
    }
  }

  static void addHeaders()async{
     dio?.options.headers={
    'Accept':'application/json',
    'Authorization':'Bearer ${ await SharedPrefrencesManger.getAndSecureString(SharedPrefKeys.userToken)}'
    };
  }

  static void refreshTokenAfterLogedIn(String token){
     dio?.options.headers={
    'Authorization':'Bearer $token'
    };
  }

  static void addInterceptors() {
    dio?.interceptors.add(
      PrettyDioLogger(
        requestHeader: true,
        responseBody: true,
        requestBody: true,
        responseHeader: true,
      ),
    );
  }
}
