import 'package:appointment_app/core/helpers/app_regex.dart';

import 'package:appointment_app/features/signup/logic/signup_cubit.dart';
import 'package:appointment_app/features/signup/ui/widgets/signup_password_constructions.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/helpers/separator_helper.dart';
import '../../../../core/widgets/custom_form_field.dart';

class AllFormFields extends StatefulWidget {
  const AllFormFields({super.key});

  @override
  State<AllFormFields> createState() => _AllFormFieldsState();
}

class _AllFormFieldsState extends State<AllFormFields> {
  bool isObscured = true;
  bool isObscuredConfirm = true;
  late TextEditingController passwordController;
  bool hasLowerCase = false;
  bool hasUpperCase = false;
  bool hasSpecialChar = false;
  bool hasNumbers = false;
  bool hasEightDigits = false;

  @override
  void initState() {
    super.initState();
    passwordController = context.read<SignUpCubit>().passwordController;
    setupPasswordListener();
  }

  void setupPasswordListener() {
    passwordController.addListener(() {
      setState(() {
        hasUpperCase = AppRegex.hasUpperCase(passwordController.text);
        hasLowerCase = AppRegex.hasLowerCase(passwordController.text);
        hasEightDigits = AppRegex.hasMinLength(passwordController.text);
        hasNumbers = AppRegex.hasNumber(passwordController.text);
        hasSpecialChar = AppRegex.hasSpecialCharacter(passwordController.text);
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    return Form(
      key: context.read<SignUpCubit>().formKey,
      child: Column(
        children: [
          CustomFormField(
            hintText: 'Name',
            controller: context.read<SignUpCubit>().nameController,
            validator: (value) {
              if (value == null || value.isEmpty) {
                return 'Please Enter a Valid Name';
              }
            },
          ),
          SeparatorHelper.vertical(15),
          CustomFormField(
            hintText: 'Phone',
            controller: context.read<SignUpCubit>().phoneController,
            validator: (value) {
              if (value == null ||
                  value.isEmpty ||
                  !AppRegex.isPhoneNumberValid(value)) {
                return 'Please Enter a Valid Phone';
              }
            },
          ),
          SeparatorHelper.vertical(15),
          CustomFormField(
            hintText: 'Email',
            controller: context.read<SignUpCubit>().emailController,
            validator: (value) {
              if (value == null ||
                  value.isEmpty ||
                  !AppRegex.isEmailValid(value)) {
                return 'Please Enter a Valid Email';
              }
            },
          ),
          SeparatorHelper.vertical(15),
          CustomFormField(
            hintText: 'Password',
            obscured: isObscured,
            controller: context.read<SignUpCubit>().passwordController,
            validator: (value) {
              if (value == null || value.isEmpty) {
                return 'Please Enter a Valid Password';
              }
            },

            suffix: GestureDetector(
              onTap: () {
                setState(() {
                  isObscured = !isObscured;
                });
              },
              child: Icon(isObscured ? Icons.visibility_off : Icons.visibility),
            ),
          ),
          SeparatorHelper.vertical(15),
          CustomFormField(
            hintText: 'Confirm Password',
            obscured: isObscuredConfirm,
            controller: context.read<SignUpCubit>().confirmPasswordController,
            validator: (value) {
              if (value == null ||
                  value.isEmpty ||
                  value != passwordController.text) {
                return 'Please Enter The Same Password';
              }
            },

            suffix: GestureDetector(
              onTap: () {
                setState(() {
                  isObscuredConfirm = !isObscuredConfirm;
                });
              },
              child: Icon(
                isObscuredConfirm ? Icons.visibility_off : Icons.visibility,
              ),
            ),
          ),
          SeparatorHelper.vertical(24),
          PasswordConstructions(
            hasLowerCase: hasLowerCase,
            hasUpperCase: hasUpperCase,
            hasSpecialChar: hasSpecialChar,
            hasNumbers: hasNumbers,
            hasEightDigits: hasEightDigits,
          ),
        ],
      ),
    );
  }

  @override
  void dispose() {
    passwordController.dispose();
    super.dispose();
  }
}
