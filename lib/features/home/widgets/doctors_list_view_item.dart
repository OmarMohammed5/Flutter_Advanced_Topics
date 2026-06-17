import 'package:cached_network_image/cached_network_image.dart';
import 'package:doc_doc_app/core/helpers/spacing.dart';
import 'package:doc_doc_app/core/themes/text_styles.dart';
import 'package:doc_doc_app/features/home/data/models/specialization_response_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class DoctorsListViewItem extends StatelessWidget {
  const DoctorsListViewItem({super.key, this.doctorsModel});

  final Doctors? doctorsModel;
  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(bottom: 18.h),

      child: Row(
        children: [
          Container(
            decoration: BoxDecoration(
              border: Border.all(color: Colors.grey.shade300),
              borderRadius: BorderRadius.circular(18.r),
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(16.r),
              child: CachedNetworkImage(
                width: 100.w,
                height: 100.h,
                imageUrl:
                    'https://static.vecteezy.com/system/resources/previews/041/408/858/non_2x/ai-generated-a-smiling-doctor-with-glasses-and-a-white-lab-coat-isolated-on-transparent-background-free-png.png',
                // imageUrl:
                //     doctorsModel?.photo ??
                //     'https://static.vecteezy.com/system/resources/previews/041/408/858/non_2x/ai-generated-a-smiling-doctor-with-glasses-and-a-white-lab-coat-isolated-on-transparent-background-free-png.png',
              ),
            ),
          ),
          horizontalSpace(16.w),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: 6.h,
            children: [
              // Doctor Name
              Text(
                doctorsModel?.name ?? "Doctor Name",
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  color: Colors.black,
                  fontSize: 18.sp,
                  fontWeight: FontWeight.w700,
                ),
              ),
              // Specialist
              Text(
                "${doctorsModel?.degree ?? "Specialist"} | ${doctorsModel?.phone ?? "Phone"}",
                style: TextStyles.font13GrayRegular,
              ),
              Row(
                spacing: 4.w,
                children: [
                  Icon(
                    Icons.monetization_on_outlined,
                    color: Colors.green.shade400,
                  ),
                  Text(
                    "${doctorsModel?.price}",
                    style: TextStyles.font13GrayRegular,
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }
}
