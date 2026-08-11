import 'package:appointment_app/core/helpers/separator_helper.dart';
import 'package:appointment_app/features/home/data/models/home_spcialization_response_model.dart';
import 'package:appointment_app/features/home/logic/cubit/home_cubit.dart';
import 'package:appointment_app/features/home/logic/cubit/home_state.dart';
import 'package:appointment_app/features/home/ui/widgets/doctors_widgets/shimmer_doctors_widget.dart';
import 'package:appointment_app/features/home/ui/widgets/speciality_widgets/shimmer_speciality_widget.dart';
import 'package:appointment_app/features/home/ui/widgets/speciality_widgets/speciality_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class SpecialityBlocBuilder extends StatelessWidget {
  const SpecialityBlocBuilder({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<HomeCubit, HomeState>
    ( buildWhen: (previous, current) {
          return current is Loading ||current is Success || current is Error ;
        },
        
        builder: (context, state) {
         
            return state.maybeWhen(
            loading: ()=>buildLoadingWideget(),

            success: (data) =>buildSuccessWidgets(data),

            error: (error)=>SizedBox.shrink(),

            orElse: () =>SizedBox.shrink(),
            
            );
        
        },
        );
  }

  Widget buildLoadingWideget(){
      return Expanded(
        child: Column(
          children: [
            ShimmerSpecialityWidget(),
            SeparatorHelper.vertical(10),
            ShimmerDoctorsWidget(),
          ],
        ),
      );
  }

  Widget buildSuccessWidgets(List<Data>? data){
        var specialityData =data;
        return  SpecialityWidget(
            specialityData:specialityData??[] ,
        );
  }
}