import 'package:appointment_app/core/helpers/separator_helper.dart';
import 'package:appointment_app/core/theming/colors.dart';
import 'package:appointment_app/core/theming/styles.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class DoctorsListWidget extends StatelessWidget {
  const DoctorsListWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: ListView.separated(
        scrollDirection: Axis.vertical,
        itemBuilder: (context,index)=>buildItemList(),
         separatorBuilder: (context,index)=>SeparatorHelper.vertical(20),
          itemCount: 10,
          ),
    );
  }

  Widget buildItemList(){
    return  Row(
      children: [
        ClipRRect(
          child: Container(
            width: 110.w,
            height: 110.h,
            decoration: BoxDecoration(
              color: AppColors.greyBorder,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Image.asset('assets/images/card_image.png'),
          ),
        ),
        SeparatorHelper.horizontal(16),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Dr. Mona Said',style: TextStyles.font16DarkBlueBold,),
            SeparatorHelper.vertical(8),
            Text('General  |  Alexandria , Egypt',style: TextStyles.font12GreyMedium,),
          ],
        ),
      ],
    );
  }
}