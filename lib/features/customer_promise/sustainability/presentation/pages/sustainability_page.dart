import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

import '../../../../../common/widgets/app_bar_widget.dart';
import '../../../../../common/widgets/footer_widget.dart';
import '../widgets/organization_card_widget.dart';

class SustainabilityPage extends StatelessWidget {
  const SustainabilityPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(140),
        child: AppBarWidget(
          title: 'Sustainability',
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
                    const OrganizationCardWidget(),
                    SizedBox(height: 19.h),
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
