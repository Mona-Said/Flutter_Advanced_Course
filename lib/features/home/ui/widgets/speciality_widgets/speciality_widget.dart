import 'package:appointment_app/core/helpers/separator_helper.dart';
import 'package:appointment_app/core/theming/colors.dart';
import 'package:appointment_app/core/theming/styles.dart';
import 'package:appointment_app/features/home/data/models/home_spcialization_response_model.dart';
import 'package:appointment_app/features/home/logic/cubit/home_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class SpecialityWidget extends StatefulWidget {
  final List<Data> specialityData;

  const SpecialityWidget({super.key,required this.specialityData});

  @override
  State<SpecialityWidget> createState() => _DoctorSpecialityWidgetState();
}

class _DoctorSpecialityWidgetState extends State<SpecialityWidget> {

  int selectedIndex=0;
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 90.h,
      child: ListView.separated(
        physics: AlwaysScrollableScrollPhysics(),
        scrollDirection: Axis.horizontal,
        itemBuilder: (context,index)=>GestureDetector(
          onTap: () {
            setState(() {
              selectedIndex=index;
            });
            context.read<HomeCubit>().getDoctorsListById(specializationId: widget.specialityData[index].id);
          },
          child: buildItemList(widget.specialityData[index],
          index,
          selectedIndex,
          )),
         separatorBuilder: (context,index)=>SeparatorHelper.horizontal(16),
          itemCount: widget.specialityData.length,
          ),
    );
  }

  Widget buildItemList(Data model,int index,int selectedIndex){
    return Column(
      children: [
        selectedIndex==index?
        Container(
          decoration: BoxDecoration(
            border: Border.all(
              color: AppColors.darkBlue,
              width: 1.5
            ),
            shape: BoxShape.circle
          ),
          child: CircleAvatar(
            radius: 27,
            backgroundColor: AppColors.lightGreen,
            child: Image.asset('assets/images/Brain 1.png',
            height: 27.h,
            width: 27.w,
            ),
          ),
        )
      

        : CircleAvatar(
          radius: 27,
          backgroundColor: AppColors.lightGreen,
          child: Image.asset('assets/images/Brain 1.png',
          height: 25.h,
          width: 25.w,
          ),
        ),
        SeparatorHelper.vertical(5),
        Text('${model.name}',style: selectedIndex==index?TextStyles.font14DarkBlueMedium:TextStyles.font12DarkBlueNormal),
      ],
    );

  }
}