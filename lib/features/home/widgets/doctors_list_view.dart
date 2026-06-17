import 'package:doc_doc_app/features/home/data/models/specialization_response_model.dart';
import 'package:doc_doc_app/features/home/widgets/doctors_list_view_item.dart';
import 'package:flutter/material.dart';

class DoctorsListView extends StatelessWidget {
  const DoctorsListView({super.key, this.doctorsModel});
  final List<Doctors?>? doctorsModel;
  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      shrinkWrap: true,
      physics: NeverScrollableScrollPhysics(),
      itemCount: doctorsModel?.length ?? 0,
      itemBuilder: (context, index) {
        return DoctorsListViewItem(doctorsModel: doctorsModel?[index]);
      },
    );
  }
}
