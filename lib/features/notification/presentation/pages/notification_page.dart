import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:kmk/features/notification/presentation/widgets/notif_card_widget.dart';

import '../../../../common/widgets/app_bar_widget.dart';

class NotificationPage extends StatelessWidget {
  const NotificationPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(140),
        child: AppBarWidget(title: 'Notification', fontSize: 22.sp),
      ),
      body: ListView(
        padding: EdgeInsets.only(top: 10.h, bottom: 20.h),
        children: const [
          NotifCardWidget(
            title: 'Medium-Level Accident Reported',
            receivedDate: '2h',
            description:
                'A medium-level accident has occurred in the T1 area of the K6 factory. Please review and take appropriate action',
            isNew: true,
          ),
          NotifCardWidget(
            title: 'Material Cost Over Budget',
            description:
                'The material cost has exceeded the allocated budget for this month. Please review and take necessary action',
            receivedDate: '2h',
          ),
        ],
      ),
    );
  }
}
