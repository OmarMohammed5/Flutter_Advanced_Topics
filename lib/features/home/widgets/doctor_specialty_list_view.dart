import 'package:doc_doc_app/features/home/data/models/specialization_response_model.dart';
import 'package:doc_doc_app/features/home/widgets/speciality_list_view_item.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class DoctorSpecialityListView extends StatelessWidget {
  const DoctorSpecialityListView({super.key, this.specializationDataList});
  final List<SpecializationData?>? specializationDataList;
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 160.h,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: specializationDataList?.length ?? 0,
        itemBuilder: (context, index) => SpecialityListViewItem(
          specializationDataList: specializationDataList,
          itemIndex: index,
        ),
      ),
    );
  }
}
