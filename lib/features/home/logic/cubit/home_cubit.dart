import 'package:doc_doc_app/core/networking/api_result.dart';
import 'package:doc_doc_app/features/home/data/repos/home_repo.dart';
import 'package:doc_doc_app/features/home/logic/cubit/home_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class HomeCubit extends Cubit<HomeState> {
  final HomeRepo _homeRepo;

  HomeCubit(this._homeRepo) : super(HomeState.initial());

  Future<void> getSpecialization() async {
    emit(HomeState.specializationLoading());
    final response = await _homeRepo.getSpecialization();
    response.when(
      success: (response) {
        emit(HomeState.specializationSuccess(response));
      },
      failure: (error) {
        emit(HomeState.specializationError(error));
      },
    );
  }
}
