import 'package:doc_doc_app/core/helpers/spacing.dart';
import 'package:doc_doc_app/features/home/doctor_speciality_see_all.dart';
import 'package:doc_doc_app/features/home/widgets/doctors_and_specialization_bloc_builder.dart';
import 'package:doc_doc_app/features/home/widgets/doctors_blue_container.dart';
import 'package:doc_doc_app/features/home/widgets/home_top_bar.dart';
import 'package:flutter/material.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Container(
          width: double.infinity,
          margin: const EdgeInsets.fromLTRB(20.0, 16.0, 20.0, 28.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              verticalSpace(14),
              // Welcome and notification
              HomeTopBar(),
              verticalSpace(5),
              // DoctorsBlueContainer
              DoctorsBlueContainer(),
              verticalSpace(27),
              // Doctor Speciality
              DoctorSpecialitySeeAll(),
              verticalSpace(20),

              DoctorsAndSpecializationBlocBuilder(),
            ],
          ),
        ),
      ),
    );
  }
}
