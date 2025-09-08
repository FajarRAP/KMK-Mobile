import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

import '../../../../../common/widgets/app_bar_widget.dart';
import '../../../../../common/widgets/footer_widget.dart';
import '../widgets/fotp_card_widget.dart';

class OtpPage extends StatelessWidget {
  const OtpPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(140),
        child: AppBarWidget(
          title: 'On Time Production',
          hasSwitch: false,
          hasBackButton: true,
          onBackButtonPressed: () => context.pop(context),
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            const FotpCardWidget(),
            SizedBox(height: 16.h),
            const FooterWidget(text: '-'),
          ],
        ),
      ),
    );
  }
}
