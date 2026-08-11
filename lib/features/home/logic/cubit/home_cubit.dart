import 'package:appointment_app/core/helpers/extentions.dart';
import 'package:appointment_app/core/networking/api_error_handler.dart';
import 'package:appointment_app/core/networking/api_result.dart';
import 'package:appointment_app/features/home/data/models/home_spcialization_response_model.dart';
import 'package:appointment_app/features/home/data/repo/home_repo.dart';
import 'package:appointment_app/features/home/logic/cubit/home_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class HomeCubit extends Cubit<HomeState> {
  final HomeRepo _homeRepo;
  HomeCubit(this._homeRepo) : super(HomeState.initial());

   List<Data>? specialDataList=[];

  void getSpecializationData() async{
    emit(HomeState.loading());
    final response = await _homeRepo.getSpecializationData();
    response.when(
      success: (homeSpecializationModel){
        specialDataList = homeSpecializationModel.data;
        getDoctorsListById(
          specializationId: specialDataList?.first.id
        );
        emit(HomeState.success(specialDataList));
      },
       failure: (error){
        emit(HomeState.error(error));
       },
       );
  }

 void getDoctorsListById({required int? specializationId}){
  List<Doctors>? doctorsList= getDoctorsData(specializationId);
  if(!doctorsList.isEmptyOrNull()){
    emit(HomeState.doctorsSuccess(doctorsList));
  }else{
    emit(HomeState.doctorsError(ErrorHandler.handle('no data')));
  }
  }


  getDoctorsData(specializationId){
   return specialDataList?.firstWhere((item)=>item.id==specializationId).doctors;
    
  }
}
