import 'package:flutter/material.dart';

import '../../../../../../core/configs/theme/app_colors.dart';
import '../../../../../../core/shared/shared_methods.dart';
import '../../../../domain/entities/sustainability_detail_entity.dart';
import '../../../../domain/entities/sustainability_detail_index_entity.dart';

class SustainabilityDetailTableAlternative extends StatelessWidget {
  const SustainabilityDetailTableAlternative({
    super.key,
    required this.groupName,
    required this.sustainabilityDetails,
  });

  final String groupName;
  final List<SustainabilityDetailEntity> sustainabilityDetails;

  @override
  Widget build(BuildContext context) {
    return Table(
      border: TableBorder.all(
        borderRadius: BorderRadius.circular(10),
        color: AppColors.borderColor,
      ),
      children: [
        TableRow(
          decoration: const BoxDecoration(
            borderRadius: BorderRadius.vertical(
              top: Radius.circular(10),
            ),
            color: AppColors.greyF2F5F6,
          ),
          children: [
            Table(
              border: const TableBorder(
                verticalInside: BorderSide(
                  color: AppColors.borderColor,
                ),
              ),
              defaultVerticalAlignment: TableCellVerticalAlignment.middle,
              children: [
                TableRow(
                  children: [
                    const Text(
                      'Category',
                      style: TextStyle(
                        color: AppColors.blackKMK,
                        fontSize: 11,
                        fontWeight: FontWeight.w500,
                      ),
                      textAlign: TextAlign.center,
                    ),
                    const Text(
                      'Sustainability Index Name',
                      style: TextStyle(
                        color: AppColors.blackKMK,
                        fontSize: 11,
                        fontWeight: FontWeight.w500,
                      ),
                      textAlign: TextAlign.center,
                    ),
                    Text(
                      groupName,
                      style: const TextStyle(
                        color: AppColors.blackKMK,
                        fontSize: 11,
                        fontWeight: FontWeight.w500,
                      ),
                      textAlign: TextAlign.center,
                    ),
                    const Text(
                      'Result',
                      style: TextStyle(
                        color: AppColors.blackKMK,
                        fontSize: 11,
                        fontWeight: FontWeight.w500,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ],
                ),
              ],
            ),
          ],
        ),
        ...sustainabilityDetails
            .expand((e) => e.indices
                .map((index) => _buildTableRow(e.categoryName, index))
                .toList()
              ..add(_buildTotalRow(e)))
            .toList(),
      ],
    );
  }

  TableRow _buildTableRow(
      String categoryName, SustainabilityDetailIndexEntity index) {
    return TableRow(
      decoration: const BoxDecoration(color: Colors.white),
      children: [
        Table(
          border: const TableBorder(
            verticalInside: BorderSide(
              color: AppColors.borderColor,
            ),
          ),
          defaultVerticalAlignment: TableCellVerticalAlignment.middle,
          children: [
            TableRow(
              children: [
                Container(
                  alignment: Alignment.center,
                  height: 36,
                  child: Text(
                    categoryName,
                    style: const TextStyle(
                      color: AppColors.blackKMK,
                      fontSize: 10,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ),
                Text(
                  index.indexName,
                  style: const TextStyle(
                    color: AppColors.blackKMK,
                    fontSize: 10,
                  ),
                  textAlign: TextAlign.center,
                ),
                Text(
                  index.result,
                  style: const TextStyle(
                    color: AppColors.blackKMK,
                    fontSize: 10,
                  ),
                  textAlign: TextAlign.center,
                ),
                Text(
                  index.target,
                  style: const TextStyle(
                    color: AppColors.blackKMK,
                    fontSize: 10,
                  ),
                  textAlign: TextAlign.center,
                )
              ],
            )
          ],
        ),
      ],
    );
  }

  TableRow _buildTotalRow(SustainabilityDetailEntity sustainabilityDetail) {
    final totalRate = sustainabilityDetail.indices
        .fold<double>(0, (prev, e) => prev + e.target.toDouble);

    return TableRow(
      decoration: const BoxDecoration(
        color: AppColors.greyF2F5F6,
      ),
      children: [
        Padding(
          padding: const EdgeInsets.all(8.0),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'TOTAL / AVERAGE RATE (${sustainabilityDetail.categoryName})',
                style: const TextStyle(
                  color: AppColors.blackKMK,
                  fontSize: 10,
                  fontWeight: FontWeight.w600,
                ),
              ),
              Text(
                '$totalRate',
                style: const TextStyle(
                  color: AppColors.blackKMK,
                  fontSize: 10,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
