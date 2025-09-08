import 'package:flutter/material.dart';
import 'package:kmk/common/widgets/app_bar_widget.dart';
import 'package:kmk/common/widgets/custom_card_widget.dart';
import 'package:kmk/core/configs/theme/app_colors.dart';
import 'package:kmk/features/health_and_safety/audit_compliance/presentation/widgets/audit_compliace_widget.dart';
import 'package:kmk/features/health_and_safety/audit_compliance/presentation/widgets/self_assessment_and_major_findings_widget.dart';

class AuditCompliancePage extends StatelessWidget {
  const AuditCompliancePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(140),
        child: AppBarWidget(
          title: 'Audit Compliance',
          hasSwitch: false,
          hasBackButton: true,
          onBackButtonPressed: () => Navigator.pop(context),
        ),
      ),
      // body: Center(child: Text('In Progress')),
      body: ListView(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 20),
        children: const [
          CustomCardWidget(
            title: 'K1',
            color: AppColors.greenKMK,
            children: [
              AuditCompliaceWidget(),
              SelfAssessmentAndMajorFindingsWidget(
                selfAssesmentResult: 15,
                selfAssesmentTarget: 15,
                selfAssesmentAchivement: '100%',
                majorFindingResult: 0,
                majorFindingTarget: 19,
              ),
            ],
          ),
          SizedBox(height: 20),
          CustomCardWidget(
            title: 'K6',
            color: AppColors.redKMK,
            children: [
              AuditCompliaceWidget(),
              SelfAssessmentAndMajorFindingsWidget(
                selfAssesmentResult: 21,
                selfAssesmentTarget: 21,
                selfAssesmentAchivement: '100%',
                majorFindingResult: 2,
                majorFindingTarget: 7,
              ),
            ],
          ),
        ],
      ),
    );
  }
}
