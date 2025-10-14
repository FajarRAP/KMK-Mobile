import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/shared/shared_methods.dart';

class NearMissDetailItemWidget extends StatelessWidget {
  const NearMissDetailItemWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.all(15.dg),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: 20.h,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: 5.h,
            children: [
              Text(
                'Case Description',
                style: TextStyle(
                  fontSize: 12.sp,
                  color: context.colors.softGreyColor,
                  fontWeight: FontWeight.w500,
                ),
              ),
              Text(
                'Guarding mesin jahit PB1R diikat kesamping karena lepas',
                style: TextStyle(
                  fontSize: 12.sp,
                  color: context.colors.blackKMK,
                  fontWeight: FontWeight.w400,
                ),
              ),
            ],
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                spacing: 5.h,
                children: [
                  Text(
                    'Date Occured',
                    style: TextStyle(
                      fontSize: 12.sp,
                      color: context.colors.softGreyColor,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  Text(
                    'Feb 05, 2025',
                    style: TextStyle(
                      fontSize: 12.sp,
                      color: context.colors.blackKMK,
                      fontWeight: FontWeight.w400,
                    ),
                  )
                ],
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                spacing: 5.h,
                children: [
                  Text(
                    'Type',
                    style: TextStyle(
                      fontSize: 12.sp,
                      color: context.colors.softGreyColor,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  Text(
                    'Near Miss',
                    style: TextStyle(
                      fontSize: 12.sp,
                      color: context.colors.blackKMK,
                      fontWeight: FontWeight.w400,
                    ),
                  )
                ],
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                spacing: 5.h,
                children: [
                  Text(
                    'Person Involved',
                    style: TextStyle(
                      fontSize: 12.sp,
                      color: context.colors.softGreyColor,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  Text(
                    'Desy Prihatini (Witness)',
                    style: TextStyle(
                      fontSize: 12.sp,
                      color: context.colors.blackKMK,
                      fontWeight: FontWeight.w400,
                    ),
                  )
                ],
              )
            ],
          ),
          Row(
            spacing: 25.w,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                spacing: 5.h,
                children: [
                  Text(
                    'Updates',
                    style: TextStyle(
                      fontSize: 12.sp,
                      color: context.colors.softGreyColor,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  Text(
                    'Memasang kembali guarding mesin',
                    style: TextStyle(
                      fontSize: 12.sp,
                      color: context.colors.blackKMK,
                      fontWeight: FontWeight.w400,
                    ),
                  )
                ],
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                spacing: 5.h,
                children: [
                  Text(
                    'Status',
                    style: TextStyle(
                      fontSize: 12.sp,
                      color: context.colors.softGreyColor,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  Container(
                    padding: EdgeInsets.symmetric(
                      horizontal: 6.5.w,
                      vertical: 5.h,
                    ),
                    decoration: BoxDecoration(
                      color: context.colors.redKMK,
                      borderRadius: BorderRadius.circular(5.r),
                    ),
                    child: Text(
                      'Opened',
                      style: TextStyle(
                        fontSize: 12.sp,
                        color: Colors.white,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  )
                ],
              ),
            ],
          )
        ],
      ),
    );
  }
}
