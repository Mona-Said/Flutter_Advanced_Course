import 'package:appointment_app/core/helpers/separator_helper.dart';
import 'package:appointment_app/core/theming/colors.dart';
import 'package:appointment_app/core/theming/styles.dart';
import 'package:appointment_app/features/home/data/models/home_spcialization_response_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class DoctorSpecialityWidget extends StatelessWidget {
  final List<Data> specialityData;
  const DoctorSpecialityWidget({super.key,required this.specialityData});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 90.h,
      child: ListView.separated(
        physics: AlwaysScrollableScrollPhysics(),
        scrollDirection: Axis.horizontal,
        itemBuilder: (context,index)=>buildItemList(specialityData[index]),
         separatorBuilder: (context,index)=>SeparatorHelper.horizontal(16),
          itemCount: specialityData.length,
          ),
    );
  }

  Widget buildItemList(Data model){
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
        Text('${model.name}',style: TextStyles.font12DarkBlueNormal,),
      ],
    );

  }
}