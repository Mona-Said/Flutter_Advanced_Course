import 'package:appointment_app/core/networking/api_result.dart';
import 'package:appointment_app/features/home/data/repo/home_repo.dart';
import 'package:appointment_app/features/home/logic/cubit/home_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class HomeCubit extends Cubit<HomeState> {
  final HomeRepo _homeRepo;
  HomeCubit(this._homeRepo) : super(HomeState.initial());

  void getSpecializationData() async{
    emit(HomeState.loading());
    final response = await _homeRepo.getSpecializationData();
    response.when(
      success: (homeSpecializationModel){
        emit(HomeState.success(homeSpecializationModel));
      },
       failure: (error){
        emit(HomeState.error(error));
       },
       );


  }
}
