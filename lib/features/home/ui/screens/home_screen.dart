import 'package:appointment_app/core/helpers/separator_helper.dart';
import 'package:appointment_app/features/home/data/models/home_spcialization_response_model.dart';
import 'package:appointment_app/features/home/logic/cubit/home_cubit.dart';
import 'package:appointment_app/features/home/logic/cubit/home_state.dart';
import 'package:appointment_app/features/home/ui/widgets/app_bar_widget.dart';
import 'package:appointment_app/features/home/ui/widgets/card_home.dart';
import 'package:appointment_app/features/home/ui/widgets/doctor_speciality_widget.dart';
import 'package:appointment_app/features/home/ui/widgets/doctors_list_widget.dart';
import 'package:appointment_app/features/home/ui/widgets/speciality_row_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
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
              BlocBuilder<HomeCubit, HomeState>(
                buildWhen: (previous, current) {
                 return current is Loading ||current is Success || current is Error ;
                },
              
                builder: (context, state) {
                  return state.maybeWhen(
                    loading: (){
                      return SizedBox(
                        height: 100.h,
                        child: Center(child: CircularProgressIndicator()));
                    },

                    success: (homeSpecializationModel) {
                      var specialityData =homeSpecializationModel.data;
                      var doctorsList =homeSpecializationModel.data?[0].doctors;
                      return Expanded(
                       child: Column(
                      children: [
                        DoctorSpecialityWidget(
                          specialityData:specialityData??[] ,
                        ),
                        SeparatorHelper.vertical(30),
                        DoctorsListWidget(
                          doctorsList: doctorsList??[],
                        ),
                        SeparatorHelper.vertical(20),
                      ],
                    ),
                  );
                    },

                    error: (error) {
                      return SizedBox.shrink();
                    },
                    orElse: () { 
                      return SizedBox.shrink();
                   }
                    
                  );
              
                },
              )
          
        
          ]),
        ),
      ),
    );
  }
}
