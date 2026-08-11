import 'package:appointment_app/core/helpers/separator_helper.dart';
import 'package:appointment_app/core/theming/colors.dart';
import 'package:appointment_app/core/theming/styles.dart';
import 'package:appointment_app/features/home/data/models/home_spcialization_response_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class DoctorsListWidget extends StatelessWidget {
  final List<Doctors> doctorsList;
  const DoctorsListWidget({super.key,required this.doctorsList});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: ListView.separated(
        scrollDirection: Axis.vertical,
        itemBuilder: (context,index)=>buildItemList(doctorsList[index]),
         separatorBuilder: (context,index)=>SeparatorHelper.vertical(20),
          itemCount: doctorsList.length,
          ),
    );
  }

  Widget buildItemList(Doctors model){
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
            Text('${model.name}',style: TextStyles.font16DarkBlueBold,),
            SeparatorHelper.vertical(8),
            Text('${model.degree}  |  ${model.phone}',style: TextStyles.font12GreyMedium,),
            SeparatorHelper.vertical(8),
            Text('${model.email}',style: TextStyles.font12GreyMedium,),
          ],
        ),
      ],
    );
  }
}