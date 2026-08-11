import 'package:appointment_app/features/home/data/models/home_spcialization_response_model.dart';
import 'package:appointment_app/features/home/logic/cubit/home_cubit.dart';
import 'package:appointment_app/features/home/logic/cubit/home_state.dart';
import 'package:appointment_app/features/home/ui/widgets/doctors_widgets/doctors_list_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class DoctorsBlocBuilder extends StatelessWidget {
  const DoctorsBlocBuilder({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<HomeCubit, HomeState>
    ( buildWhen: (previous, current) {
          return current is DoctorsSuccess || current is DoctorsError ;
        },
        
        builder: (context, state) {
            return state.maybeWhen(
        
            doctorsSuccess: (doctorsList) =>buildSuccessWidgets(doctorsList),

            doctorsError: (error)=>SizedBox.shrink(),

            orElse: () =>SizedBox.shrink(),
            
            );
        
        },
        );
  }



  Widget buildSuccessWidgets(List<Doctors>? doctorsList){
        return  DoctorsListWidget(
            doctorsList: doctorsList??[],
        );
  }
}