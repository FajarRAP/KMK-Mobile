import 'package:flutter/material.dart';

import '../../../../core/configs/theme/app_colors.dart';

class SustainabilityDetailTable extends StatelessWidget {
  const SustainabilityDetailTable({super.key});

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
              children: const [
                TableRow(
                  children: [
                    Text(
                      'Category',
                      style: TextStyle(
                        color: AppColors.blackKMK,
                        fontSize: 11,
                        fontWeight: FontWeight.w500,
                      ),
                      textAlign: TextAlign.center,
                    ),
                    Text(
                      'Sustainability Index Name',
                      style: TextStyle(
                        color: AppColors.blackKMK,
                        fontSize: 11,
                        fontWeight: FontWeight.w500,
                      ),
                      textAlign: TextAlign.center,
                    ),
                    Text(
                      'Rate (%) / Cost (\$)',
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
        ...List.generate(
          7,
          (index) => _buildTableRow(
            name: 'LOREM',
            category: 'LOREM' * 3,
            result: '1.88',
          ),
        ),
        const TableRow(
          decoration: BoxDecoration(
            color: AppColors.greyF2F5F6,
          ),
          children: [
            Padding(
              padding: EdgeInsets.all(8.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'TOTAL / AVERAGE RATE ',
                    style: TextStyle(
                      color: AppColors.blackKMK,
                      fontSize: 10,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  Text(
                    '3.18',
                    style: TextStyle(
                      color: AppColors.blackKMK,
                      fontSize: 10,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ],
    );
  }

  TableRow _buildTableRow({
    required String category,
    required String name,
    required String result,
  }) {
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
                    category,
                    style: const TextStyle(
                      color: AppColors.blackKMK,
                      fontSize: 10,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ),
                Text(
                  name,
                  style: const TextStyle(
                    color: AppColors.blackKMK,
                    fontSize: 10,
                  ),
                  textAlign: TextAlign.center,
                ),
                Text(
                  result,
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
}
