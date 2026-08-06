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

  static void addHeaders(){
     dio?.options.headers={
    'Accept':'application/json',
    'Authorization':'Bearer eyJ0eXAiOiJKV1QiLCJhbGciOiJIUzI1NiJ9.eyJpc3MiOiJodHRwczovL3ZjYXJlLmludGVncmF0aW9uMjUuY29tL2FwaS9hdXRoL2xvZ2luIiwiaWF0IjoxNzg1OTcyNDU2LCJleHAiOjE3ODYwNTg4NTYsIm5iZiI6MTc4NTk3MjQ1NiwianRpIjoid1pSamVNT1RQYjBDdzBVSCIsInN1YiI6IjczMzQiLCJwcnYiOiIyM2JkNWM4OTQ5ZjYwMGFkYjM5ZTcwMWM0MDA4NzJkYjdhNTk3NmY3In0.lwFFW2ha3ANies5wYgeR01pWX_RAlkHcipo46Pwu3Rs'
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
