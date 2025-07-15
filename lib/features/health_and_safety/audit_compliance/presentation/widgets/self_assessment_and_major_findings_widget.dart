import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:kmk/core/configs/assets/app_vectors.dart';
import 'package:kmk/core/configs/theme/app_colors.dart';
import 'package:kmk/features/health_and_safety/audit_compliance/presentation/pages/audit_compliance_detail_information_page.dart';

class SelfAssessmentAndMajorFindingsWidget extends StatelessWidget {
  final int selfAssesmentTarget;
  final int selfAssesmentResult;
  final String selfAssesmentAchivement;
  final int majorFindingTarget;
  final int majorFindingResult;

  const SelfAssessmentAndMajorFindingsWidget({
    super.key,
    required this.selfAssesmentTarget,
    required this.selfAssesmentResult,
    required this.selfAssesmentAchivement,
    required this.majorFindingTarget,
    required this.majorFindingResult,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 210,
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(color: AppColors.borderColor, width: 0.7),
        borderRadius: const BorderRadius.all(Radius.circular(10)),
        boxShadow: [
          BoxShadow(
            offset: const Offset(0, 4),
            blurRadius: 50,
            color: Colors.black.withValues(alpha: 0.07),
          ),
        ],
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [_buildSelfAssesment(), _buildMajorFindings(context)],
      ),
    );
  }

  Expanded _buildSelfAssesment() {
    return Expanded(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Container(
            decoration: const BoxDecoration(
              border: Border(
                bottom: BorderSide(color: AppColors.borderColor, width: 0.5),
              ),
              borderRadius: BorderRadius.only(topLeft: Radius.circular(10)),
            ),
            child: const Padding(
              padding: EdgeInsets.symmetric(horizontal: 10, vertical: 4),
              child: Text(
                'Self Assesment',
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  letterSpacing: -0.02,
                ),
                textAlign: TextAlign.center,
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 22),
            child: Stack(
              alignment: Alignment.center,
              children: [
                const SizedBox(
                  width: 134,
                  height: 133,
                  child: CircularProgressIndicator(
                    value: 50,
                    strokeWidth: 10,
                    color: AppColors.greenKMK,
                  ),
                ),
                Column(
                  spacing: 4,
                  children: [
                    Text(
                      selfAssesmentAchivement,
                      style: const TextStyle(
                        fontSize: 30,
                        color: AppColors.blackKMK,
                        fontWeight: FontWeight.w600,
                        letterSpacing: -0.03,
                      ),
                    ),
                    Text(
                      '$selfAssesmentResult / $selfAssesmentTarget',
                      style: const TextStyle(
                        fontSize: 14,
                        color: AppColors.blackKMK,
                        fontWeight: FontWeight.w400,
                        letterSpacing: -0.03,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Expanded _buildMajorFindings(BuildContext context) {
    return Expanded(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Container(
            decoration: const BoxDecoration(
              border: Border(
                bottom: BorderSide(color: AppColors.borderColor, width: 0.5),
              ),
              borderRadius: BorderRadius.only(topRight: Radius.circular(10)),
            ),
            child: const Padding(
              padding: EdgeInsets.symmetric(horizontal: 10, vertical: 4),
              child: Text(
                'Major Findings',
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  letterSpacing: -0.02,
                ),
                textAlign: TextAlign.center,
              ),
            ),
          ),
          Expanded(
            child: GestureDetector(
              onTap: () => Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) =>
                      const AuditComplianceDetailInformationPage(),
                ),
              ),
              child: Container(
                color: Colors.white,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  spacing: 6,
                  children: [
                    Text(
                      '$majorFindingResult',
                      style: TextStyle(
                        fontSize: 32,
                        color: majorFindingResult > 0
                            ? AppColors.redKMK
                            : AppColors.greenKMK,
                        fontWeight: FontWeight.w600,
                        letterSpacing: -0.03,
                      ),
                    ),
                    Text(
                      ' / $majorFindingTarget',
                      style: const TextStyle(
                        fontSize: 12,
                        color: AppColors.enabledColor,
                        fontWeight: FontWeight.w400,
                        letterSpacing: -0.03,
                      ),
                    ),
                    SvgPicture.asset(
                      majorFindingResult > 0
                          ? AppVectors.warning1Icon
                          : AppVectors.done1Icon,
                      width: 19.5,
                      height: 19.5,
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
