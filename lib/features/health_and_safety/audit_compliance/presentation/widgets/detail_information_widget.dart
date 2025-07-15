import 'package:flutter/material.dart';
import 'package:kmk/core/configs/theme/app_colors.dart';
import 'package:kmk/features/health_and_safety/audit_compliance/presentation/widgets/progress_status_widget.dart';

class DetailInformationWidget extends StatelessWidget {
  const DetailInformationWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 10),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(color: AppColors.borderColor, width: 0.7),
        borderRadius: BorderRadius.circular(10),
        boxShadow: [
          BoxShadow(blurRadius: 25, color: Colors.black.withValues(alpha: 0.2)),
          BoxShadow(
            blurRadius: 10,
            color: Colors.black.withValues(alpha: 0.05),
          ),
        ],
      ),
      child: const Column(
        spacing: 20,
        children: [
          // Date
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Text(
                  'Date',
                  style: TextStyle(
                    fontSize: 14,
                    color: AppColors.softGreyColor,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              Expanded(
                child: Text(
                  '06/11/2025',
                  style: TextStyle(
                    fontSize: 14,
                    color: AppColors.blackKMK,
                    fontWeight: FontWeight.w400,
                  ),
                ),
              ),
            ],
          ),
          // Description
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Text(
                  'Description',
                  style: TextStyle(
                    fontSize: 14,
                    color: AppColors.softGreyColor,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              Expanded(
                child: Text(
                  'Missing evacuation signage in East Office, non-compliant with UU No.28/2002 and Nike NCLS',
                  style: TextStyle(
                    fontSize: 14,
                    color: AppColors.blackKMK,
                    fontWeight: FontWeight.w400,
                  ),
                ),
              ),
            ],
          ),
          // Action Items
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Text(
                  'Action Items',
                  style: TextStyle(
                    fontSize: 14,
                    color: AppColors.softGreyColor,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              Expanded(
                child: Text(
                  'Add visual evacuation route arrows in the area',
                  style: TextStyle(
                    fontSize: 14,
                    color: AppColors.blackKMK,
                    fontWeight: FontWeight.w400,
                  ),
                ),
              ),
            ],
          ),
          // Deadline
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Text(
                  'Deadline',
                  style: TextStyle(
                    fontSize: 14,
                    color: AppColors.softGreyColor,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              Expanded(
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      '09/11/2025',
                      style: TextStyle(
                        fontSize: 14,
                        color: AppColors.blackKMK,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                    ProgressStatusWidget(
                      height: 20,
                      title: 'Complete',
                      titleStyle: TextStyle(
                        fontSize: 10,
                        color: AppColors.greenKMK,
                        fontWeight: FontWeight.w500,
                      ),
                      backgroundColor: AppColors.completeStatusColor,
                    ),
                  ],
                ),
              ),
            ],
          ),
          // Action Items
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Text(
                  'Action Items',
                  style: TextStyle(
                    fontSize: 14,
                    color: AppColors.softGreyColor,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              Expanded(
                child: Text(
                  'Add exit route signs in the area',
                  style: TextStyle(
                    fontSize: 14,
                    color: AppColors.blackKMK,
                    fontWeight: FontWeight.w400,
                  ),
                ),
              ),
            ],
          ),
          // Deadline
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Text(
                  'Deadline',
                  style: TextStyle(
                    fontSize: 14,
                    color: AppColors.softGreyColor,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              Expanded(
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      '09/11/2025',
                      style: TextStyle(
                        fontSize: 14,
                        color: AppColors.blackKMK,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                    ProgressStatusWidget(
                      height: 20,
                      title: 'In Progress',
                      titleStyle: TextStyle(
                        fontSize: 10,
                        color: AppColors.yellowKMK,
                        fontWeight: FontWeight.w500,
                      ),
                      backgroundColor: AppColors.inProgressStatusColor,
                    ),
                  ],
                ),
              ),
            ],
          ),
          // Finding Status
          Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Expanded(
                child: Text(
                  'Finding Status',
                  style: TextStyle(
                    fontSize: 14,
                    color: AppColors.softGreyColor,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              Expanded(
                child: ProgressStatusWidget(
                  height: 33,
                  title: 'In Progress',
                  titleStyle: TextStyle(
                    fontSize: 14,
                    color: Colors.white,
                    fontWeight: FontWeight.w500,
                  ),
                  backgroundColor: AppColors.yellowKMK,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
