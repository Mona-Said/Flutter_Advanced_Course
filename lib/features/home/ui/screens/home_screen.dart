import 'package:appointment_app/core/helpers/separator_helper.dart';
import 'package:appointment_app/features/home/ui/widgets/app_bar_widget.dart';
import 'package:appointment_app/features/home/ui/widgets/card_home.dart';
import 'package:appointment_app/features/home/ui/widgets/doctor_speciality_widget.dart';
import 'package:appointment_app/features/home/ui/widgets/doctors_list_widget.dart';
import 'package:appointment_app/features/home/ui/widgets/speciality_row_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.only(
            left: 16.w,
             right: 16.w,
             top: 20.h,
             ),
          child: Column(
            children: [
              AppBarWidget(),
              SeparatorHelper.vertical(5),
              CardHome(),
              SeparatorHelper.vertical(24),
              SpecialityRowText(),
              SeparatorHelper.vertical(18),
              DoctorSpecialityWidget(),
              SeparatorHelper.vertical(30),
              DoctorsListWidget(),
              SeparatorHelper.vertical(20),
        
          ]),
        ),
      ),
    );
  }
}
