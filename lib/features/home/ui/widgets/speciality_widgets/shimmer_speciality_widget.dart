import 'package:appointment_app/core/helpers/separator_helper.dart';
import 'package:appointment_app/core/theming/colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:shimmer/shimmer.dart';

class ShimmerSpecialityWidget extends StatelessWidget {
  const ShimmerSpecialityWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 90.h,
      child: ListView.separated(
        physics: AlwaysScrollableScrollPhysics(),
        scrollDirection: Axis.horizontal,
        itemBuilder: (context,index)=>buildSpecialityItemShimmer(),
         separatorBuilder: (context,index)=>SeparatorHelper.horizontal(16),
          itemCount: 10,
          ),
    );
  }

  Widget buildSpecialityItemShimmer(){
    return Column(
      children: [
        Shimmer.fromColors(
          baseColor: AppColors.lightGreyText2,
          highlightColor: Colors.white,
          child:  CircleAvatar(
          radius: 27,
          backgroundColor: Colors.white,
        ),),
        SeparatorHelper.vertical(8),
        Shimmer.fromColors(
          baseColor: AppColors.lightGreyText2,
          highlightColor: Colors.white,
          child: Container(
            height: 13.h,
            width: 50.w,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(6),
              color: AppColors.lightGreyText2
            ),
          ),
            ),
        
      ],
    );
  }
}