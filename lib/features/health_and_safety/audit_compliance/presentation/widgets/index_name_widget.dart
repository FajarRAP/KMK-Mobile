import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:kmk/core/configs/theme/app_colors.dart';

class IndexNameWidget extends StatelessWidget {
  final double? width;
  final String indexName;

  const IndexNameWidget({super.key, required this.indexName, this.width});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => context.pushNamed('audit-compliance-detail'),
      child: Container(
        width: width,
        padding: EdgeInsets.symmetric(horizontal: 15.w, vertical: 8.h),
        decoration: BoxDecoration(
          color: AppColors.greyF2F5F6,
          border: Border.all(color: AppColors.borderColor),
          borderRadius: BorderRadius.circular(5.r),
        ),
        child: Column(
          spacing: 5.h,
          children: [
            Text(
              indexName,
              style: TextStyle(
                fontSize: 14.sp,
                fontWeight: FontWeight.w500,
                color: AppColors.blackKMK,
              ),
            ),
            Container(
              height: 21.h,
              decoration: BoxDecoration(
                color: AppColors.neutralKMKColor,
                borderRadius: BorderRadius.circular(5.r),
              ),
              child: Center(
                child: Text(
                  'Not Started',
                  style: TextStyle(
                    fontSize: 12.sp,
                    fontWeight: FontWeight.w500,
                    color: Colors.white,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
