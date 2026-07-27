import 'package:appointment_app/core/helpers/separator_helper.dart';
import 'package:appointment_app/core/theming/styles.dart';
import 'package:appointment_app/core/widgets/custom_login_button.dart';
import 'package:appointment_app/features/signup/logic/signup_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../widgets/all_form_fields.dart';
import '../widgets/already_have_account.dart';
import '../widgets/signup_bloc_listener.dart';
import '../widgets/signup_terms_conditons_text.dart';

class SignUpScreen extends StatelessWidget {
  const SignUpScreen({super.key});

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
                Text('Create Account', style: TextStyles.font24BlueBold),
                SeparatorHelper.vertical(10),
                Text(
                  'Sign up now and start exploring all that our app has to offer. We\'re excited to welcome you to our community!',
                  style: TextStyles.font14GreyNormal,
                ),
                SeparatorHelper.vertical(35),
                Column(
                  children: [
                    AllFormFields(),
                    Align(
                      alignment: AlignmentDirectional.bottomEnd,
                      child: Text(
                        'Forgot Password?',
                        style: TextStyles.font12BlueNormal,
                      ),
                    ),
                    SeparatorHelper.vertical(40),
                    CustomLoginButton(
                      buttonName: 'Create Account',
                      function: () {
                        validateThenSignUp(context);
                      },
                    ),
                    SeparatorHelper.vertical(20),
                    TermsAndConditions(),
                    SeparatorHelper.vertical(40),
                    AlreadyHaveAccount(),
                    SeparatorHelper.vertical(80),
                    SignUpBlocListener(),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  void validateThenSignUp(BuildContext context) {
    if (context.read<SignUpCubit>().formKey.currentState!.validate()) {
      context.read<SignUpCubit>().emitSignUp();
    }
  }
}
