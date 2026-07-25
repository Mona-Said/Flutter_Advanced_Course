import 'package:appointment_app/core/helpers/separator_helper.dart';
import 'package:appointment_app/core/theming/styles.dart';
import 'package:appointment_app/core/widgets/custom_login_button.dart';
import 'package:appointment_app/features/login/data/models/login_request_model.dart';
import 'package:appointment_app/features/login/logic/login_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../widgets/already_have_account.dart';
import '../widgets/email_and_password.dart';
import '../widgets/terms_conditons_text.dart';
import '../widgets/login_bloc_listener.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: EdgeInsetsDirectional.only(
              top: 50.h,
              start: 30.w,
              end: 30.w,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Welcome Back', style: TextStyles.font24BlueBold),
                SeparatorHelper.vertical(10),
                Text(
                  'We\'re excited to have you back, can\'t wait to see what you\'ve been up to since you last logged in.',
                  style: TextStyles.font14GreyNormal,
                ),
                SeparatorHelper.vertical(35),
                Column(
                  children: [
                    EmailAndPassword(),
                    Align(
                      alignment: AlignmentDirectional.bottomEnd,
                      child: Text(
                        'Forgot Password?',
                        style: TextStyles.font12BlueNormal,
                      ),
                    ),
                    SeparatorHelper.vertical(40),
                    CustomLoginButton(
                      buttonName: 'Login',
                      function: () {
                        validateThenLogin(context);
                      },
                    ),
                    SeparatorHelper.vertical(20),
                    TermsAndConditions(),
                    SeparatorHelper.vertical(40),
                    AlreadyHaveAccount(),
                    LoginBlocListener(),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  void validateThenLogin(BuildContext context) {
    if (context.read<LoginCubit>().formKey.currentState!.validate()) {
      context.read<LoginCubit>().emitLogin(
        LoginRequestModel(
          email: context.read<LoginCubit>().emailController.text,
          password: context.read<LoginCubit>().passwordController.text,
        ),
      );
    }
  }
}
