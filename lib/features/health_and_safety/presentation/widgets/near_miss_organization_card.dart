import 'package:flutter/material.dart';

import '../../../../core/configs/constants/constants.dart';
import '../../../../core/configs/theme/app_colors.dart';
import '../../domain/entities/near_miss_detail_entity.dart';
import '../../domain/entities/near_miss_entity.dart';
import 'near_miss_count_card.dart';

class NearMissOrganizationCard extends StatelessWidget {
  const NearMissOrganizationCard({
    super.key,
    required this.organizationId,
    required this.nearMiss,
  });

  final String organizationId;
  final NearMissEntity nearMiss;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        border: Border.all(
          color: AppColors.borderColor,
          width: 0.7,
        ),
        borderRadius: BorderRadius.circular(10),
        boxShadow: cardBoxShadow,
        color: Colors.white,
      ),
      margin: const EdgeInsets.symmetric(horizontal: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Organization ID Header
          Container(
            decoration: const BoxDecoration(
              borderRadius: BorderRadius.vertical(
                top: Radius.circular(10),
              ),
              color: AppColors.greenKMK,
            ),
            padding: const EdgeInsets.symmetric(
              horizontal: 10,
              vertical: 4,
            ),
            width: double.infinity,
            child: Text(
              organizationId,
              style: const TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: 15,
              vertical: 10,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Critical Near Miss',
                  style: TextStyle(
                    color: AppColors.blackKMK,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 14),
                Row(
                  children: [
                    Expanded(
                      child: NearMissCountCard(
                        text: 'Opened',
                        value: nearMiss.opened,
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: NearMissCountCard(
                        text: 'Closed',
                        value: nearMiss.closed,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 22),
                Table(
                  defaultVerticalAlignment: TableCellVerticalAlignment.middle,
                  border: const TableBorder(
                    horizontalInside: BorderSide(
                      color: AppColors.borderColor,
                      width: 0.7,
                    ),
                  ),
                  children: [
                    const TableRow(
                      children: [
                        SizedBox(),
                        Text(
                          'Opened',
                          style: TextStyle(
                            color: AppColors.blackKMK,
                            fontSize: 12,
                            fontWeight: FontWeight.w500,
                          ),
                          textAlign: TextAlign.center,
                        ),
                        Text(
                          'Closed',
                          style: TextStyle(
                            color: AppColors.blackKMK,
                            fontSize: 12,
                            fontWeight: FontWeight.w500,
                          ),
                          textAlign: TextAlign.center,
                        ),
                      ],
                    ),
                    ...List.generate(
                      nearMiss.details.length,
                      (index) => _buildTableRow(nearMiss.details[index]),
                    )
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  TableRow _buildTableRow(NearMissDetailEntity item) {
    return TableRow(
      children: [
        Container(
          alignment: Alignment.centerLeft,
          height: 26,
          child: Text(
            item.location,
            style: const TextStyle(fontSize: 12),
          ),
        ),
        Text(
          '${item.opened}',
          style: const TextStyle(fontSize: 12),
          textAlign: TextAlign.center,
        ),
        Text(
          '${item.closed}',
          style: const TextStyle(fontSize: 12),
          textAlign: TextAlign.center,
        ),
      ],
    );
  }
}
