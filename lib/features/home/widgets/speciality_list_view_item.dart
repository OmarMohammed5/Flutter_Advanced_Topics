import 'package:doc_doc_app/core/themes/colors.dart';
import 'package:doc_doc_app/core/themes/text_styles.dart';
import 'package:doc_doc_app/features/home/data/models/specialization_response_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';

class SpecialityListViewItem extends StatelessWidget {
  const SpecialityListViewItem({
    super.key,
    required this.specializationDataList,
    required this.itemIndex,
  });

  final List<SpecializationData?>? specializationDataList;
  final int itemIndex;
  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 10),
          child: Column(
            spacing: 14.h,
            children: [
              CircleAvatar(
                radius: 36.r,
                backgroundColor: ColorsManager.moreLighterGray,
                child: SvgPicture.asset("assets/svgs/general_speciality.svg"),
              ),
              Text(
                specializationDataList?[itemIndex]?.name ?? "Specialization",
                style: TextStyles.font13DarkBlueMedium,
              ),
            ],
          ),
        ),
      ],
    );
  }
}
