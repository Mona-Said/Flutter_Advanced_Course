import 'package:appointment_app/core/networking/api_result.dart';
import 'package:appointment_app/features/signup/data/models/signup_request_model.dart';
import 'package:appointment_app/features/signup/data/repo/signup_repo.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'signup_state.dart';
part 'signup_cubit.freezed.dart';

class SignUpCubit extends Cubit<SignUpState> {
  final SignUpRepo _signUpRepo;
  SignUpCubit(this._signUpRepo) : super(const SignUpState.initial());

  final formKey = GlobalKey<FormState>();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final TextEditingController confirmPasswordController =
      TextEditingController();
  final TextEditingController nameController = TextEditingController();
  final TextEditingController phoneController = TextEditingController();

  void emitSignUp() async {
    emit(SignUpState.loading());
    final response = await _signUpRepo.signUp(
      SignUpRequestModel(
        email: emailController.text,
        name: nameController.text,
        password: passwordController.text,
        passwordConfirm: confirmPasswordController.text,
        phone: phoneController.text,
        gender: 0,
      ),
    );
    response.when(
      success: (signupResponse) {
        emit(SignUpState.success(signupResponse));
      },
      failure: (error) {
        emit(SignUpState.error(error: error.apiErrorModel.message ?? ''));
      },
    );
  }
}
