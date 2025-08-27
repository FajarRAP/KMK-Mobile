import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

import '../../../../../common/widgets/app_bar_widget.dart';
import '../../../../../common/widgets/footer_widget.dart';
import '../../../../../core/configs/theme/app_colors.dart';
import '../widgets/building_detail_card_widget.dart';

class CostDefectDetailPage extends StatelessWidget {
  final String typeName;

  const CostDefectDetailPage({super.key, required this.typeName});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(140),
        child: AppBarWidget(
          title: 'K1',
          hasSwitch: false,
          hasBackButton: true,
          onBackButtonPressed: () => context.pop(context),
        ),
      ),
      body: LayoutBuilder(
        builder: (context, constraints) {
          return SingleChildScrollView(
            child: ConstrainedBox(
              constraints: BoxConstraints(minHeight: constraints.maxHeight),
              child: IntrinsicHeight(
                child: Column(
                  children: [
                    SizedBox(height: 20.h),
                    BuildingDetailCardWidget(
                      typeName: typeName,
                      buildingName: 'D1',
                      copq: '232',
                      concp: '0.0010',
                      plan: '0.0578',
                      target: '0.0578',
                      color: AppColors.greenKMK,
                      lines: [],
                    ),
                    SizedBox(height: 10.h),
                    BuildingDetailCardWidget(
                      typeName: typeName,
                      buildingName: 'D2',
                      copq: '232',
                      concp: '0.0010',
                      plan: '0.0578',
                      target: '0.0578',
                      color: AppColors.greenKMK,
                      lines: [],
                    ),
                    SizedBox(height: 10.h),
                    BuildingDetailCardWidget(
                      typeName: typeName,
                      buildingName: 'D3',
                      copq: '232',
                      concp: '0.0010',
                      plan: '0.0578',
                      target: '0.0578',
                      color: AppColors.greenKMK,
                      lines: [],
                    ),
                    SizedBox(height: 10.h),
                    BuildingDetailCardWidget(
                      typeName: typeName,
                      buildingName: 'D4',
                      copq: '232',
                      concp: '0.0010',
                      plan: '0.0578',
                      target: '0.0578',
                      color: AppColors.greenKMK,
                      lines: [],
                    ),
                    SizedBox(height: 10.h),
                    BuildingDetailCardWidget(
                      typeName: typeName,
                      buildingName: 'D7',
                      copq: '232',
                      concp: '0.0010',
                      plan: '0.0578',
                      target: '0.0578',
                      color: AppColors.redKMK,
                      lines: [],
                    ),
                    SizedBox(height: 36.h),
                    const Spacer(),
                    const FooterWidget(
                      text: 'KPI Master Plan Footer Information',
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
