import 'package:appointment_app/core/helpers/separator_helper.dart';
import 'package:appointment_app/core/theming/styles.dart';
import 'package:flutter/material.dart';

import '../../../../core/theming/colors.dart';

class PasswordConstructions extends StatelessWidget {
  final bool hasLowerCase;
  final bool hasUpperCase;
  final bool hasSpecialChar;
  final bool hasNumbers;
  final bool hasEightDigits;
  const PasswordConstructions({
    super.key,
    required this.hasLowerCase,
    required this.hasUpperCase,
    required this.hasSpecialChar,
    required this.hasNumbers,
    required this.hasEightDigits,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        buildPasswordValidations(
          'At Least Have 1 Lower Case Character',
          hasLowerCase,
        ),
        SeparatorHelper.vertical(5),
        buildPasswordValidations(
          'At Least Have 1 Upper Case Character',
          hasUpperCase,
        ),
        SeparatorHelper.vertical(5),
        buildPasswordValidations('At Least Have 1 Number', hasNumbers),
        SeparatorHelper.vertical(5),
        buildPasswordValidations(
          'At Least Have 1 Special Character',
          hasSpecialChar,
        ),
        SeparatorHelper.vertical(5),
        buildPasswordValidations('At Least Have 8 digits', hasEightDigits),
      ],
    );
  }

  Widget buildPasswordValidations(String text, bool hasValidated) {
    return Row(
      children: [
        CircleAvatar(radius: 2.5, backgroundColor: AppColors.greyText),
        SeparatorHelper.horizontal(5),
        Text(
          text,
          style: TextStyles.font11DarkBlueNormal.copyWith(
            decoration: hasValidated ? TextDecoration.lineThrough : null,
            decorationThickness: 2,
            decorationColor: hasValidated
                ? AppColors.greyText
                : AppColors.darkBlue,
          ),
        ),
      ],
    );
  }
}
