import 'package:appointment_app/core/theming/colors.dart';
import 'package:appointment_app/core/theming/styles.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class AppBarWidget extends StatelessWidget {
  const AppBarWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Hi, Mona!',style: TextStyles.font18DarkBlueBold,),
            Text('How Are you Today?',style: TextStyles.font11LightGrey2Normal,),
          ],
        ),
        Spacer(),
        CircleAvatar(
          backgroundColor: AppColors.backgroundColor,
          radius: 23,
          child: SvgPicture.asset('assets/svgs/notification.svg'),
        ),
      ],
    );
  }
}