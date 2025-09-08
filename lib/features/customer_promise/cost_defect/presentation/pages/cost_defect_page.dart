import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

import '../../../../../common/widgets/app_bar_widget.dart';
import '../../../../../common/widgets/footer_widget.dart';
import '../widgets/type_card_widget.dart';
import '../widgets/type_with_detail_card_widget.dart';

class CostDefectPage extends StatelessWidget {
  const CostDefectPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(140),
        child: AppBarWidget(
          title: 'Cost of Defect',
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
                    const TypeWithDetailCardWidget(
                      orgId: 'K1',
                      typeName: 'CoNCP',
                      actual: '0.0808',
                      target: '0.0578',
                      copq: '29,609.4000',
                      details: [],
                    ),
                    SizedBox(height: 10.h),
                    const TypeCardWidget(
                      typeName: 'HFPA Pass Rate',
                      rate: 'N/A',
                      actual: '0.0131',
                      target: '0.0578',
                    ),
                    SizedBox(height: 10.h),
                    const TypeCardWidget(
                      typeName: 'QC Data Accuracy',
                      rate: 'N/A',
                      actual: '0.0131',
                      target: '0.0578',
                    ),
                    SizedBox(height: 36.h),
                    const Spacer(),
                    const FooterWidget(text: '-'),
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
