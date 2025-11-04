import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:intl/intl.dart';

import '../../../../core/shared/shared_methods.dart';
import '../../domain/entities/near_miss_details/near_miss_detail_entity.dart';

class NearMissDetailItemWidget extends StatelessWidget {
  const NearMissDetailItemWidget({super.key, required this.neaMiss});

  final NearMissDetailsEntity neaMiss;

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
                neaMiss.caseDescription,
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
                    DateFormat('MMM dd, yyyy')
                        .format(DateTime.parse(neaMiss.occuredDate)),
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
                    neaMiss.type,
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
                    neaMiss.personInvolve,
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
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: 25.w,
            children: [
              Expanded(
                child: Column(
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
                      neaMiss.updates,
                      style: TextStyle(
                        fontSize: 12.sp,
                        color: context.colors.blackKMK,
                        fontWeight: FontWeight.w400,
                      ),
                      maxLines: 3,
                      overflow: TextOverflow.ellipsis,
                    )
                  ],
                ),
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
                      color: neaMiss.status.toLowerCase() == 'opened'
                          ? context.colors.redKMK
                          : context.colors.greenKMK,
                      borderRadius: BorderRadius.circular(5.r),
                    ),
                    child: Text(
                      neaMiss.status.toTitleCase,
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
