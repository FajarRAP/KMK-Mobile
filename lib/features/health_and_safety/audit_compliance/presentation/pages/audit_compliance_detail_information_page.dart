import 'package:flutter/material.dart';
import 'package:kmk/common/widgets/app_bar_widget.dart';
import 'package:kmk/common/widgets/footer_widget.dart';
import 'package:kmk/features/health_and_safety/audit_compliance/presentation/widgets/title_card_widget.dart';

class AuditComplianceDetailInformationPage extends StatelessWidget {
  const AuditComplianceDetailInformationPage({super.key});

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
              child: const IntrinsicHeight(
                child: Column(
                  children: [
                    TitleCardWidget(),
                    Spacer(),
                    FooterWidget(text: '-'),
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
