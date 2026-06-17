import 'package:doc_doc_app/core/themes/colors.dart';
import 'package:doc_doc_app/features/home/logic/cubit/home_cubit.dart';
import 'package:doc_doc_app/features/home/logic/cubit/home_state.dart';
import 'package:doc_doc_app/features/home/widgets/doctor_specialty_list_view.dart';
import 'package:doc_doc_app/features/home/widgets/doctors_list_view.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class DoctorsAndSpecializationBlocBuilder extends StatelessWidget {
  const DoctorsAndSpecializationBlocBuilder({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<HomeCubit, HomeState>(
      buildWhen: (previous, current) =>
          current is SpecializationLoading ||
          current is SpecializationSuccess ||
          current is SpecializationError,
      builder: (context, state) {
        return state.maybeWhen(
          specializationLoading: () => setupLoading(),
          specializationSuccess: (data) => setupSuccess(data),

          specializationError: (error) => setupError(error),
          orElse: () {
            return const SizedBox.shrink();
          },
        );
      },
    );
  }
}

Widget setupLoading() {
  return const Center(
    child: CircularProgressIndicator(color: ColorsManager.mainBlue),
  );
}

// ignore: strict_top_level_inference
Widget setupSuccess(data) {
  return Expanded(
    child: ListView(
      children: [
        DoctorSpecialityListView(
          specializationDataList: data.specializationDataList ?? [],
        ),
        // Recommendation Doctors
        DoctorsListView(doctorsModel: data.specializationDataList?[0]?.doctors),
      ],
    ),
  );
}

// ignore: strict_top_level_inference
Widget setupError(error) {
  return Center(
    child: Text(
      error.apiErrorModel.message ?? "An Error Occurred",
      style: TextStyle(color: Colors.red.shade700),
    ),
  );
}
