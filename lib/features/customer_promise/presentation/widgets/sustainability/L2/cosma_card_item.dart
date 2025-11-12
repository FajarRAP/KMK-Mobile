import 'package:flutter/material.dart';

import '../../../../../../core/domain/entities/target_entity.dart';
import '../../../../../../core/shared/shared_methods.dart';
import '../../../../domain/entities/sustainability_detail_entity.dart';
import '../../../../domain/entities/sustainability_detail_index_entity.dart';
import '../../show_details_button.dart';

class CosmaCardItem extends StatefulWidget {
  const CosmaCardItem({
    super.key,
    required this.sustainabilityDetail,
    required this.targets,
  });

  final SustainabilityDetailEntity sustainabilityDetail;
  final List<TargetEntity> targets;

  @override
  State<CosmaCardItem> createState() => _CosmaCardItemState();
}

class _CosmaCardItemState extends State<CosmaCardItem> {
  var _showDetails = false;

  @override
  Widget build(BuildContext context) {
    final totalResult = widget.sustainabilityDetail.totalResult;
    final totalTarget = widget.sustainabilityDetail.totalTarget;
    final achievement = widget.sustainabilityDetail.achievement;
    final target = widget.targets.getByName('cosma').monthTarget;
    final bucketColor =
        achievement > target ? context.colors.greenKMK : context.colors.redKMK;

    return Container(
      decoration: context.cardDecoration.copyWith(
        color: context.colors.cardColor,
      ),
      padding: const EdgeInsets.all(10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              Expanded(
                flex: 3,
                child: Text(
                  widget.sustainabilityDetail.categoryName,
                  style: TextStyle(
                    color: context.colors.resultTextColor,
                    fontSize: 10,
                  ),
                ),
              ),
              const SizedBox(width: 15),
              Expanded(
                flex: 4,
                child: Column(
                  children: [
                    Text(
                      'Actual / Maximum Score',
                      style: TextStyle(
                        color: context.colors.softGreyColor,
                        fontSize: 10,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    Text(
                      '$totalResult / $totalTarget',
                      style: TextStyle(
                        color: context.colors.resultTextColor,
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
                    Text(
                      'Achievement',
                      style: TextStyle(
                        color: context.colors.softGreyColor,
                        fontSize: 10,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    Text(
                      '${achievement.toStringAsFixed(1)}%',
                      style: TextStyle(
                        color: bucketColor,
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
              border: TableBorder.all(color: context.colors.borderColor),
              columnWidths: const {
                0: FlexColumnWidth(3),
                1: FlexColumnWidth(2),
                2: FlexColumnWidth(1.5),
              },
              children: [
                TableRow(
                  decoration: BoxDecoration(
                    color: context.colors.greyF2F5F6,
                  ),
                  children: [
                    Text(
                      'Sustainability Index Name',
                      style: TextStyle(
                        color: context.colors.resultTextColor,
                        fontSize: 10,
                        fontWeight: FontWeight.w500,
                      ),
                      textAlign: TextAlign.center,
                    ),
                    Text(
                      'Actual / Maximum Score',
                      style: TextStyle(
                        color: context.colors.resultTextColor,
                        fontSize: 10,
                        fontWeight: FontWeight.w500,
                      ),
                      textAlign: TextAlign.center,
                    ),
                    Text(
                      'Achievement',
                      style: TextStyle(
                        color: context.colors.resultTextColor,
                        fontSize: 10,
                        fontWeight: FontWeight.w500,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ],
                ),
                ...List.generate(
                  widget.sustainabilityDetail.indices.length,
                  (index) => _buildTableRow(
                    index: widget.sustainabilityDetail.indices[index],
                    bucketColor: bucketColor,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 15),
          ],
          ShowDetailsButton(
            onPressed: () => setState(() => _showDetails = !_showDetails),
            isButtonPressed: _showDetails,
          ),
        ],
      ),
    );
  }

  TableRow _buildTableRow({
    required SustainabilityDetailIndexEntity index,
    required Color bucketColor,
  }) {
    return TableRow(
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: 10,
            vertical: 5,
          ),
          child: Text(
            index.indexName,
            style: TextStyle(
              color: context.colors.resultTextColor,
              fontSize: 10,
              fontWeight: FontWeight.w500,
            ),
            textAlign: TextAlign.left,
          ),
        ),
        Text(
          '${index.result} / ${index.target}',
          style: TextStyle(
            color: context.colors.resultTextColor,
            fontSize: 10,
            fontWeight: FontWeight.w500,
          ),
          textAlign: TextAlign.center,
        ),
        Text(
          index.achievement,
          style: TextStyle(
            color: bucketColor,
            fontSize: 10,
            fontWeight: FontWeight.w500,
          ),
          textAlign: TextAlign.center,
        ),
      ],
    );
  }
}
