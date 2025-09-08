import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:kmk/common/widgets/app_bar_widget.dart';
import 'package:kmk/common/widgets/footer_widget.dart';
import 'package:kmk/core/configs/theme/app_colors.dart';
import 'package:kmk/features/customer_promise/ftt/presentation/widgets/ftt_detail_item_widget.dart';

class FttPage extends StatelessWidget {
  const FttPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(140),
        child: AppBarWidget(
          title: 'First Time Through',
          hasSwitch: false,
          hasBackButton: true,
          onBackButtonPressed: () => Navigator.pop(context),
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            SizedBox(height: 15.h),
            Container(
              margin: EdgeInsets.symmetric(horizontal: 10.w),
              decoration: BoxDecoration(
                color: Colors.white,
                border: Border.all(color: AppColors.borderColor, width: 0.7.dg),
                borderRadius: BorderRadius.circular(10.r),
                boxShadow: [
                  BoxShadow(
                    offset: const Offset(0, 4),
                    blurRadius: 50.r,
                    color: Colors.black.withValues(alpha: 0.07),
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Container(
                    padding: EdgeInsets.symmetric(
                      horizontal: 12.w,
                      vertical: 8.h,
                    ),
                    decoration: const BoxDecoration(
                      color: AppColors.yellowKMK,
                      borderRadius: BorderRadius.only(
                        topLeft: Radius.circular(10),
                        topRight: Radius.circular(10),
                      ),
                    ),
                    child: Text(
                      'K1',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 16.sp,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                  Padding(
                    padding: EdgeInsets.fromLTRB(10.w, 20.h, 10.w, 10.h),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // FTT
                        const FttDetailItemWidget(
                          title: 'First Time Through (FTT)',
                          rate: '92.31%',
                          result: 339012,
                          plan: 367259,
                          hasCard: false,
                        ),
                        SizedBox(height: 26.h),
                        const FttDetailItemWidget(
                          title: 'FG Rework',
                          rate: '7.16%',
                          result: 26292,
                          plan: 367259,
                          hasCard: true,
                        ),
                        SizedBox(height: 10.h),
                        const FttDetailItemWidget(
                          title: 'FG B-Grade',
                          rate: '0.50%',
                          result: 1826,
                          plan: 367259,
                          hasCard: true,
                        ),
                        SizedBox(height: 10.h),
                        const FttDetailItemWidget(
                          title: 'FG C-Grade',
                          rate: '0.04%',
                          result: 65,
                          plan: 367259,
                          hasCard: true,
                        ),
                        SizedBox(height: 20.h),
                        const FttDetailItemWidget(
                          title: 'Bottom',
                          rate: '97.70%',
                          result: 357312,
                          plan: 367259,
                          hasCard: false,
                        ),
                        SizedBox(height: 26.h),
                        // Bottom
                        const FttDetailItemWidget(
                          title: 'Bottom Rework',
                          rate: '0.70%',
                          result: 753,
                          plan: 6650,
                          hasCard: true,
                        ),
                        SizedBox(height: 10.h),
                        const FttDetailItemWidget(
                          title: 'Bottom C-Grade',
                          rate: '1.60%',
                          result: 839,
                          plan: 6650,
                          hasCard: true,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: 27.h),
            const FooterWidget(text: 'KPI Master Plan Footer Information'),
          ],
        ),
      ),
    );
  }
}
