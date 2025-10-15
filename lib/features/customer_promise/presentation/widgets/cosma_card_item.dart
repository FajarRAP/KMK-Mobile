import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../common/utils/map_color_util.dart';
import '../../../../core/configs/constants/constants.dart';
import '../../../../core/shared/shared_methods.dart';
import '../../domain/entities/sustainability_detail_entity.dart';
import '../../domain/entities/sustainability_detail_index_entity.dart';
import '../bloc/customer_promise_bloc.dart';
import 'show_details_button.dart';

class CosmaCardItem extends StatefulWidget {
  const CosmaCardItem({
    super.key,
    required this.sustainabilityDetail,
  });

  final SustainabilityDetailEntity sustainabilityDetail;

  @override
  State<CosmaCardItem> createState() => _CosmaCardItemState();
}

class _CosmaCardItemState extends State<CosmaCardItem> {
  var _showDetails = false;

  @override
  Widget build(BuildContext context) {
    final totalResult = widget.sustainabilityDetail.indices
        .fold<double>(0, (prev, e) => prev + e.result.toDouble);
    final totalTarget = widget.sustainabilityDetail.indices
        .fold<double>(0, (prev, e) => prev + e.target.toDouble);

    return Container(
      decoration: BoxDecoration(
        border: Border.all(color: context.colors.borderColor),
        borderRadius: BorderRadius.circular(10),
        boxShadow: cardBoxShadow,
        color: context.colors.cardSurfaceSoft,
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
                  widget.sustainabilityDetail.categoryName,
                  style: TextStyle(
                    color: context.colors.onSurface,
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
                        color: context.colors.onSurface,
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
                    BlocBuilder<CustomerPromiseBloc, CustomerPromiseState>(
                      buildWhen: (previous, current) =>
                          current is FetchSustainabilityDetail,
                      builder: (context, state) {
                        final bucketColor = switch (state) {
                          final FetchSustainabilityDetailLoaded s =>
                            MapColorUtil.instance.mapColor(
                                '${totalResult / totalTarget * 100}',
                                s.thresholds.firstWhere((e) =>
                                    e.thresholdName.toLowerCase() == 'cosma')),
                          _ => context.colors.greyKMK,
                        };

                        return Text(
                          '${(totalResult / totalTarget * 100).toStringAsFixed(1)}%',
                          style: TextStyle(
                            color: bucketColor,
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                          ),
                        );
                      },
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
                        color: context.colors.onSurface,
                        fontSize: 10,
                        fontWeight: FontWeight.w500,
                      ),
                      textAlign: TextAlign.center,
                    ),
                    Text(
                      'Actual / Maximum Score',
                      style: TextStyle(
                        color: context.colors.onSurface,
                        fontSize: 10,
                        fontWeight: FontWeight.w500,
                      ),
                      textAlign: TextAlign.center,
                    ),
                    Text(
                      'Achievement',
                      style: TextStyle(
                        color: context.colors.onSurface,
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
                      index: widget.sustainabilityDetail.indices[index]),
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

  TableRow _buildTableRow({required SustainabilityDetailIndexEntity index}) {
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
              color: context.colors.onSurface,
              fontSize: 10,
              fontWeight: FontWeight.w500,
            ),
            textAlign: TextAlign.left,
          ),
        ),
        Text(
          '${index.result} / ${index.target}',
          style: TextStyle(
            color: context.colors.onSurface,
            fontSize: 10,
            fontWeight: FontWeight.w500,
          ),
          textAlign: TextAlign.center,
        ),
        BlocBuilder<CustomerPromiseBloc, CustomerPromiseState>(
          buildWhen: (previous, current) =>
              current is FetchSustainabilityDetail,
          builder: (context, state) {
            final bucketColor = switch (state) {
              final FetchSustainabilityDetailLoaded s => MapColorUtil.instance
                  .mapColor(
                      '${index.achievement}',
                      s.thresholds.firstWhere(
                          (e) => e.thresholdName.toLowerCase() == 'cosma')),
              _ => context.colors.greyKMK,
            };
            return Text(
              index.achievement,
              style: TextStyle(
                color: bucketColor,
                fontSize: 10,
                fontWeight: FontWeight.w500,
              ),
              textAlign: TextAlign.center,
            );
          },
        ),
      ],
    );
  }
}
