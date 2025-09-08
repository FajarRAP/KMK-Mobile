import 'package:flutter/material.dart';
import 'package:kmk/common/utils/converter_util.dart';
import 'package:kmk/core/configs/theme/app_colors.dart';
import 'package:kmk/features/health_and_safety/accidents/domain/entities/accidents_summary_entity.dart';
import 'package:kmk/features/health_and_safety/accidents/presentation/pages/accidents_detail_information_page.dart';

class SeverityTableWidget extends StatelessWidget {
  final String orgId;
  final List<AccidentsSummaryEntity> details;

  const SeverityTableWidget({
    super.key,
    required this.orgId,
    required this.details,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(width: 0.7, color: AppColors.borderColor),
        borderRadius: BorderRadius.circular(10),
        boxShadow: [
          BoxShadow(blurRadius: 25, color: Colors.black.withValues(alpha: 0.2)),
          BoxShadow(
            blurRadius: 10,
            color: Colors.black.withValues(alpha: 0.05),
          ),
        ],
      ),
      child: Column(
        children: [
          _buildTableHeader(),
          ListView.builder(
            shrinkWrap: true,
            padding: EdgeInsets.zero,
            physics: const NeverScrollableScrollPhysics(),
            itemBuilder: (context, index) {
              final detail = details[index];
              return _buildTableRow(
                context: context,
                location: detail.location,
                medium: detail.medium,
                serious: detail.serious,
                fatality: detail.fatality,
              );
            },
            itemCount: details.length,
          ),
        ],
      ),
    );
  }

  Container _buildTableHeader() {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 8),
      decoration: const BoxDecoration(
        color: AppColors.greyKMK,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(10),
          topRight: Radius.circular(10),
        ),
      ),
      child: const Row(
        children: [
          Expanded(flex: 4, child: SizedBox()),
          Expanded(
            flex: 3,
            child: Text(
              'Medium',
              style: TextStyle(
                fontSize: 14,
                color: Colors.white,
                fontWeight: FontWeight.w600,
                letterSpacing: -0.02,
              ),
              textAlign: TextAlign.center,
            ),
          ),
          Expanded(
            flex: 3,
            child: Text(
              'Serious',
              style: TextStyle(
                fontSize: 14,
                color: Colors.white,
                fontWeight: FontWeight.w600,
                letterSpacing: -0.02,
              ),
              textAlign: TextAlign.center,
            ),
          ),
          Expanded(
            flex: 3,
            child: Text(
              'Fatal',
              style: TextStyle(
                fontSize: 14,
                color: Colors.white,
                fontWeight: FontWeight.w600,
                letterSpacing: -0.02,
              ),
              textAlign: TextAlign.center,
            ),
          ),
        ],
      ),
    );
  }

  Container _buildTableRow({
    required BuildContext context,
    required String location,
    required int medium,
    required int serious,
    required int fatality,
  }) {
    return Container(
      height: 60,
      decoration: const BoxDecoration(
        border: Border(
          top: BorderSide(width: 0.7, color: AppColors.borderColor),
        ),
      ),
      child: Row(
        children: [
          Expanded(
            flex: 4,
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 8),
              child: Text(
                ConverterUtil.toTitleCase(location),
                style: const TextStyle(
                  fontSize: 14,
                  color: AppColors.blackKMK,
                  fontWeight: FontWeight.w400,
                  letterSpacing: -0.02,
                ),
                textAlign: TextAlign.center,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ),
          Expanded(
            flex: 3,
            child: GestureDetector(
              onTap: () => Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => AccidentsDetailInformationPage(
                    organizationId: orgId,
                    location: location,
                  ),
                ),
              ),
              child: Container(
                margin: EdgeInsets.zero,
                padding: const EdgeInsets.symmetric(vertical: 8),
                color: AppColors.cellBgColor,
                alignment: Alignment.center,
                child: Text(
                  medium.toString(),
                  style: TextStyle(
                    fontSize: 14,
                    color: medium > 0 ? AppColors.redKMK : AppColors.blackKMK,
                    fontWeight: FontWeight.w400,
                    letterSpacing: -0.02,
                  ),
                  textAlign: TextAlign.center,
                ),
              ),
            ),
          ),
          Expanded(
            flex: 3,
            child: GestureDetector(
              onTap: () => Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => AccidentsDetailInformationPage(
                    organizationId: orgId,
                    location: location,
                  ),
                ),
              ),
              child: Container(
                padding: const EdgeInsets.symmetric(vertical: 8),
                color: AppColors.cellBgColor,
                alignment: Alignment.center,
                child: Text(
                  serious.toString(),
                  style: TextStyle(
                    fontSize: 14,
                    color: serious > 0 ? AppColors.redKMK : AppColors.blackKMK,
                    fontWeight: FontWeight.w400,
                    letterSpacing: -0.02,
                  ),
                  textAlign: TextAlign.center,
                ),
              ),
            ),
          ),
          Expanded(
            flex: 3,
            child: GestureDetector(
              onTap: () => Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => AccidentsDetailInformationPage(
                    organizationId: orgId,
                    location: location,
                  ),
                ),
              ),
              child: Container(
                padding: const EdgeInsets.symmetric(vertical: 8),
                decoration: const BoxDecoration(
                  color: AppColors.cellBgColor,
                  borderRadius: BorderRadius.only(
                    bottomRight: Radius.circular(10),
                  ),
                ),
                alignment: Alignment.center,
                child: Text(
                  fatality.toString(),
                  style: TextStyle(
                    fontSize: 14,
                    color: fatality > 0 ? AppColors.redKMK : AppColors.blackKMK,
                    fontWeight: FontWeight.w400,
                    letterSpacing: -0.02,
                  ),
                  textAlign: TextAlign.center,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
