import 'package:appointment_app/core/helpers/constants_strings.dart';
import 'package:appointment_app/core/helpers/shared_pref.dart';
import 'package:appointment_app/core/networking/api_result.dart';
import 'package:appointment_app/core/networking/dio_helper.dart';
import 'package:appointment_app/features/login/data/models/login_request_model.dart';
import 'package:appointment_app/features/login/data/repos/login_repo.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'login_state.dart';

class LoginCubit extends Cubit<LoginState> {
  final LoginRepo _loginRepo;
  LoginCubit(this._loginRepo) : super(LoginState.initial());

  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  final formKey = GlobalKey<FormState>();

  void emitLogin() async {
    emit(LoginState.loading());
    final response = await _loginRepo.login(
      LoginRequestModel(
        email: emailController.text,
        password: passwordController.text,
      ),
    );
    response.when(
      success: (loginResponse) async{
       await saveTokenAfterLogin(loginResponse.data?.token??'');
        emit(LoginState.success(loginResponse));
      },
      failure: (error) {
        emit(LoginState.error(error: error.apiErrorModel.message ?? ''));
      },
    );
  }

  Future<void>saveTokenAfterLogin(String token) async{
    await SharedPrefrencesManger.setAndSecureString(SharedPrefKeys.userToken,token);
    DioHelper.refreshTokenAfterLogedIn(token);

  }
}
