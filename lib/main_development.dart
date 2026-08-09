import 'package:appointment_app/core/helpers/constants_strings.dart';
import 'package:appointment_app/core/helpers/extentions.dart';
import 'package:appointment_app/core/helpers/shared_pref.dart';
import 'package:appointment_app/core/routing/app_router.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'core/di/dependency_injection.dart';
import 'docdoc_app.dart';

void main() async{
  WidgetsFlutterBinding.ensureInitialized();
  await checkIsLogedIn();
  setupGetIt();
  await ScreenUtil.ensureScreenSize();

  runApp(DocdocApp(appRouter: AppRouter()));
}
Future<void> checkIsLogedIn()async{
    String? userToken= await SharedPrefrencesManger.getAndSecureString(SharedPrefKeys.userToken);
    if(!userToken.isEmptyOrNull()){
      isLogedIn=true;
    }else{
      isLogedIn=false;
    }
}