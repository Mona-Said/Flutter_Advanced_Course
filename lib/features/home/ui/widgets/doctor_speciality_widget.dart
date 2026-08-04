import 'package:appointment_app/core/helpers/separator_helper.dart';
import 'package:appointment_app/core/theming/colors.dart';
import 'package:appointment_app/core/theming/styles.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class DoctorSpecialityWidget extends StatelessWidget {
  const DoctorSpecialityWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 90.h,
      child: ListView.separated(
        physics: AlwaysScrollableScrollPhysics(),
        scrollDirection: Axis.horizontal,
        itemBuilder: (context,index)=>buildItemList(),
         separatorBuilder: (context,index)=>SeparatorHelper.horizontal(16),
          itemCount: 10,
          ),
    );
  }

  Widget buildItemList(){
    return Column(
      children: [
        CircleAvatar(
          radius: 27,
          backgroundColor: AppColors.lightGreen,
          child: Image.asset('assets/images/Brain 1.png',
          height: 25.h,
          width: 25.w,
          ),
        ),
        SeparatorHelper.vertical(12),
        Text('Neurologic',style: TextStyles.font12DarkBlueNormal,),
      ],
    );

  }
}