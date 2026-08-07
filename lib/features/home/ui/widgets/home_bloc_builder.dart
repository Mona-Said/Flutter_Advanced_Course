import 'package:appointment_app/core/helpers/separator_helper.dart';
import 'package:appointment_app/features/home/data/models/home_spcialization_response_model.dart';
import 'package:appointment_app/features/home/logic/cubit/home_cubit.dart';
import 'package:appointment_app/features/home/logic/cubit/home_state.dart';
import 'package:appointment_app/features/home/ui/widgets/doctor_speciality_widget.dart';
import 'package:appointment_app/features/home/ui/widgets/doctors_list_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class HomeBlocBuilder extends StatelessWidget {
  const HomeBlocBuilder({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<HomeCubit, HomeState>
    ( buildWhen: (previous, current) {
          return current is Loading ||current is Success || current is Error ;
        },
        
        builder: (context, state) {
            return state.maybeWhen(
            loading: ()=>buildLoadingWideget(),

            success: (homeSpecializationModel) =>buildSuccessWidgets(homeSpecializationModel),

            error: (error)=>SizedBox.shrink(),

            orElse: () =>SizedBox.shrink(),
            
            );
        
        },
        );
  }

  Widget buildLoadingWideget(){
      return SizedBox(
        height: 100.h,
        child: Center(child: CircularProgressIndicator()));
  }

  Widget buildSuccessWidgets(HomeSpecializationModel homeSpecializationModel){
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
  }
}