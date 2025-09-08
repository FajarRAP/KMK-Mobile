import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:kmk/common/widgets/app_bar_widget.dart';
import 'package:kmk/common/widgets/footer_widget.dart';
import 'package:kmk/features/customer_promise/ftt/presentation/widgets/ftt_building_card_item_widget.dart';

class FttDetailInformationPage extends StatelessWidget {
  const FttDetailInformationPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(140),
        child: AppBarWidget(
          title: 'Detail Information',
          hasSwitch: false,
          hasBackButton: true,
          onBackButtonPressed: () => Navigator.pop(context),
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
                    SizedBox(height: 15.h),
                    const FttBuildingCardItemWidget(),
                    const FttBuildingCardItemWidget(),
                    const Spacer(),
                    SizedBox(height: 49.h),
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
