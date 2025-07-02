import 'package:flutter/material.dart';
import 'package:kmk/core/configs/theme/app_colors.dart';
import 'package:kmk/features/manufacturing/production/presentation/pages/production_detail_information.dart';
import 'package:kmk/features/manufacturing/production/presentation/widgets/data_result_widget.dart';

class BuildingIdCardWidget extends StatefulWidget {
  final String organizationId;
  final String buildingId;
  final Color colorBucket;
  final String rate;
  final String result;
  final String total;

  const BuildingIdCardWidget({
    super.key,
    required this.organizationId,
    required this.buildingId,
    required this.colorBucket,
    required this.rate,
    required this.result,
    required this.total,
  });

  @override
  State<BuildingIdCardWidget> createState() => _BuildingIdCardWidgetState();
}

class _BuildingIdCardWidgetState extends State<BuildingIdCardWidget> {
  // void redirectTo() {
  //   switch (widget.buildingId) {
  //     case "K1" && "D1":
  //       Navigator.push(
  //         context,
  //         MaterialPageRoute(
  //           builder: (context) => const ProductionDetailInformation(),
  //         ),
  //       );
  //       break;
  //     case "K1" && "D2":
  //       Navigator.push(
  //         context,
  //         MaterialPageRoute(
  //           builder: (context) => const ProductionDetailInformation(),
  //         ),
  //       );
  //       break;
  //     case "K1" && "D3":
  //       Navigator.push(
  //         context,
  //         MaterialPageRoute(
  //           builder: (context) => const ProductionDetailInformation(),
  //         ),
  //       );
  //       break;
  //   }
  // }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => ProductionDetailInformation(
            organizationId: widget.organizationId,
            buildingId: widget.buildingId,
            colorBucket: widget.colorBucket,
          ),
        ),
      ),
      child: Container(
        margin: const EdgeInsets.only(left: 10, top: 10, right: 10),
        decoration: BoxDecoration(
          color: Colors.white,
          border: Border.all(color: AppColors.borderColor, width: 0.7),
          borderRadius: BorderRadius.circular(10),
          boxShadow: [
            BoxShadow(
              blurRadius: 25,
              color: Colors.black.withValues(alpha: 0.2),
            ),
            BoxShadow(
              blurRadius: 10,
              color: Colors.black.withValues(alpha: 0.05),
            ),
          ],
        ),
        child: Column(
          children: [
            Container(
              height: 25,
              padding: const EdgeInsets.only(left: 12),
              decoration: const BoxDecoration(
                color: Colors.white,
                border: Border(
                  bottom: BorderSide(color: AppColors.borderColor, width: 0.5),
                ),
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(8),
                  topRight: Radius.circular(8),
                ),
              ),
              child: Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  widget.buildingId,
                  style: const TextStyle(
                    fontSize: 14,
                    color: AppColors.blackKMK,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),
            DataResultWidget(
              padding: const EdgeInsetsGeometry.fromLTRB(14, 25, 20, 17),
              rate: widget.rate,
              isInsideOrganizationCard: false,
              colorBucket: widget.colorBucket,
              result: widget.result,
              total: widget.total,
            ),
          ],
        ),
      ),
    );
  }
}
