import 'package:appointment_app/core/helpers/separator_helper.dart';
import 'package:appointment_app/core/theming/colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:shimmer/shimmer.dart';

class ShimmerDoctorsWidget extends StatelessWidget {
  const ShimmerDoctorsWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: ListView.separated(
        scrollDirection: Axis.vertical,
        itemBuilder: (context,index)=>buildDoctorsItemShimmer(),
         separatorBuilder: (context,index)=>SeparatorHelper.vertical(20),
          itemCount: 8,
          ),
    );
  }

  Widget buildDoctorsItemShimmer(){
    return  Row(
      children: [
        Shimmer.fromColors(
         baseColor: AppColors.lightGreyText2,
          highlightColor: Colors.white,
          child: ClipRRect(
          child: Container(
            width: 110.w,
            height: 110.h,
            decoration: BoxDecoration(
              color: AppColors.lightGreyText2,
              borderRadius: BorderRadius.circular(12),
            ),
          ),
        ),),

        SeparatorHelper.horizontal(16),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
           Shimmer.fromColors(
          baseColor: AppColors.lightGreyText2,
          highlightColor: Colors.white,
          child: Container(
            height: 16.h,
            width: 180.w,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(6),
              color: AppColors.lightGreyText2
            ),
          ),
            ),
          SeparatorHelper.vertical(10),
          Shimmer.fromColors(
          baseColor: AppColors.lightGreyText2,
          highlightColor: Colors.white,
          child: Container(
            height: 13.h,
            width: 150.w,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(6),
              color: AppColors.lightGreyText2
            ),
          ),
            ),
          SeparatorHelper.vertical(10),
          Shimmer.fromColors(
          baseColor: AppColors.lightGreyText2,
          highlightColor: Colors.white,
          child: Container(
            height: 13.h,
            width: 150.w,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(6),
              color: AppColors.lightGreyText2
            ),
          ),
            ),
          ],
        ),
      ],
    );

  }
}