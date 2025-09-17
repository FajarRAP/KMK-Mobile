import 'package:flutter/material.dart';

import '../../../../core/configs/constants/constants.dart';
import '../../../../core/configs/theme/app_colors.dart';
import '../../sustainability/presentation/widgets/view_details_button_widget.dart';

class CosmaCardItem extends StatefulWidget {
  const CosmaCardItem({
    super.key,
    required this.name,
    required this.rate,
    required this.result,
    required this.plan,
  });

  final String name;
  final String rate;
  final String result;
  final String plan;

  @override
  State<CosmaCardItem> createState() => _CosmaCardItemState();
}

class _CosmaCardItemState extends State<CosmaCardItem> {
  var _showDetails = false;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        border: Border.all(color: AppColors.borderColor),
        borderRadius: BorderRadius.circular(10),
        boxShadow: cardBoxShadow,
        color: Colors.white,
      ),
      margin: const EdgeInsets.symmetric(horizontal: 10),
      padding: const EdgeInsets.all(10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              Expanded(
                flex: 3,
                child: Text(
                  widget.name,
                  style: const TextStyle(
                    color: AppColors.blackKMK,
                    fontSize: 10,
                  ),
                ),
              ),
              const SizedBox(width: 15),
              Expanded(
                flex: 4,
                child: Column(
                  children: [
                    const Text(
                      'Actual / Maximum Score',
                      style: TextStyle(
                        color: AppColors.softGreyColor,
                        fontSize: 10,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    Text(
                      '${widget.plan} / ${widget.rate}',
                      style: const TextStyle(
                        color: AppColors.blackKMK,
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 15),
              Expanded(
                flex: 2,
                child: Column(
                  children: [
                    const Text(
                      'Achievement',
                      style: TextStyle(
                        color: AppColors.softGreyColor,
                        fontSize: 10,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    Text(
                      widget.result,
                      style: const TextStyle(
                        color: AppColors.blackKMK,
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 15),
          if (_showDetails) ...[
            Table(
              defaultVerticalAlignment: TableCellVerticalAlignment.middle,
              border: TableBorder.all(color: AppColors.borderColor),
              children: [
                const TableRow(
                  decoration: BoxDecoration(
                    color: AppColors.greyF2F5F6,
                  ),
                  children: [
                    Text(
                      'Sustainability Index Name',
                      style: TextStyle(
                        color: AppColors.blackKMK,
                        fontSize: 10,
                        fontWeight: FontWeight.w500,
                      ),
                      textAlign: TextAlign.center,
                    ),
                    Text(
                      'Actual / Maximum Score',
                      style: TextStyle(
                        color: AppColors.blackKMK,
                        fontSize: 10,
                        fontWeight: FontWeight.w500,
                      ),
                      textAlign: TextAlign.center,
                    ),
                    Text(
                      'Achievement',
                      style: TextStyle(
                        color: AppColors.blackKMK,
                        fontSize: 10,
                        fontWeight: FontWeight.w500,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ],
                ),
                ...List.generate(
                  7,
                  (index) => _buildTableRow(
                    name: widget.name,
                    rate: widget.rate,
                    result: widget.result,
                    plan: widget.plan,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 15),
          ],
          ViewDetailsButtonWidget(
            onPressed: () => setState(() => _showDetails = !_showDetails),
            isButtonPressed: _showDetails,
          ),
        ],
      ),
    );
  }

  TableRow _buildTableRow({
    required String name,
    required String rate,
    required String result,
    required String plan,
  }) {
    return TableRow(
      children: [
        Text(
          name,
          style: const TextStyle(
            color: AppColors.blackKMK,
            fontSize: 10,
            fontWeight: FontWeight.w500,
          ),
          textAlign: TextAlign.center,
        ),
        Text(
          '$rate / $plan',
          style: const TextStyle(
            color: AppColors.blackKMK,
            fontSize: 10,
            fontWeight: FontWeight.w500,
          ),
          textAlign: TextAlign.center,
        ),
        Text(
          result,
          style: const TextStyle(
            color: AppColors.blackKMK,
            fontSize: 10,
            fontWeight: FontWeight.w500,
          ),
          textAlign: TextAlign.center,
        ),
      ],
    );
  }
}
