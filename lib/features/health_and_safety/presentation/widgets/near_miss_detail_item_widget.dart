import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/configs/constants/constants.dart';
import '../../../../core/shared/shared_methods.dart';
import '../../domain/entities/near_miss_details/near_miss_detail_entity.dart';

class NearMissDetailItemWidget extends StatelessWidget {
  const NearMissDetailItemWidget({super.key, required this.nearMiss});

  final NearMissDetailsEntity nearMiss;

  @override
  Widget build(BuildContext context) {
    final updatesTextStyle = TextStyle(
      fontSize: 12.sp,
      color: context.colors.blackKMK,
      fontWeight: FontWeight.w400,
      wordSpacing: 1.2,
      height: 1.5,
    );
    final isOverflowed = _hasTextOverflow(nearMiss.updates, updatesTextStyle);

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
                nearMiss.caseDescription,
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
                    DateTime.parse(nearMiss.occuredDate).toMMMddyyyyFormat,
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
                    nearMiss.type,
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
                    nearMiss.personInvolve,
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
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          nearMiss.updates,
                          style: updatesTextStyle,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                        if (isOverflowed) ...[
                          const SizedBox(height: 5),
                          GestureDetector(
                            onTap: () => showDialog(
                              context: context,
                              builder: (dialogContext) =>
                                  _UpdatesDialog(updates: nearMiss.updates),
                            ),
                            child: Text(
                              'Show details',
                              style: updatesTextStyle.copyWith(
                                color: context.colors.primaryPurple,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ),
                        ]
                      ],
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
                      color: nearMiss.status.toLowerCase() == 'opened'
                          ? context.colors.redKMK
                          : context.colors.greenKMK,
                      borderRadius: BorderRadius.circular(5.r),
                    ),
                    child: Text(
                      nearMiss.status.toTitleCase,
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

bool _hasTextOverflow(String text, TextStyle style,
    {double minWidth = 0,
    double maxWidth = double.infinity,
    int maxLines = 2}) {
  final TextPainter textPainter = TextPainter(
    text: TextSpan(text: text, style: style),
    maxLines: maxLines,
    textDirection: TextDirection.ltr,
    textScaler: TextScaler.noScaling,
  )..layout(minWidth: minWidth, maxWidth: maxWidth);

  return textPainter.didExceedMaxLines;
}

class _UpdatesDialog extends StatelessWidget {
  const _UpdatesDialog({required this.updates});

  final String updates;

  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: Colors.transparent,
      insetPadding: const EdgeInsets.symmetric(horizontal: 20),
      child: Stack(
        children: [
          Container(
            constraints: const BoxConstraints(
              minWidth: double.infinity,
              minHeight: 0,
            ),
            margin: const EdgeInsets.only(top: 34),
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              border: Border.all(
                color: context.colors.borderColor,
                width: 0.7,
              ),
              borderRadius: BorderRadius.circular(10),
              boxShadow: BoxShadows.cardBoxShadow,
              color: context.colors.cardColor,
            ),
            child: Scrollbar(
              thickness: 8,
              radius: const Radius.circular(8),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Updates',
                    style: TextStyle(
                      color: context.colors.softGreyColor,
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    updates,
                    style: TextStyle(
                      color: context.colors.blackKMK,
                      fontSize: 14,
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                ],
              ),
            ),
          ),
          Positioned(
            top: 0,
            right: 0,
            child: GestureDetector(
              onTap: context.pop,
              child: Container(
                width: 24,
                height: 24,
                decoration: BoxDecoration(
                  color: context.colors.cardSurface,
                  shape: BoxShape.circle,
                ),
                child: const Icon(Icons.close_rounded, size: 20),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
