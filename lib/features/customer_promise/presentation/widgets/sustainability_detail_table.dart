import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../common/utils/map_color_util.dart';
import '../../../../core/configs/theme/app_colors.dart';
import '../../../../core/shared/shared_methods.dart';
import '../../domain/entities/sustainability_detail_entity.dart';
import '../../domain/entities/sustainability_detail_index_entity.dart';
import '../bloc/customer_promise_bloc.dart';

class SustainabilityDetailTable extends StatelessWidget {
  const SustainabilityDetailTable({
    super.key,
    required this.sustainabilityDetails,
  });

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
                BlocBuilder<CustomerPromiseBloc, CustomerPromiseState>(
                  buildWhen: (previous, current) =>
                      current is FetchSustainabilityDetailLoaded,
                  builder: (context, state) {
                    final bucketColor = switch (state) {
                      final FetchSustainabilityDetailLoaded s =>
                        MapColorUtil.mapColor(
                            context,
                            index.result,
                            s.thresholds.firstWhere((e) =>
                                e.thresholdName.toLowerCase() ==
                                'gender equity index')),
                      _ => AppColors.greyKMK,
                    };

                    return Text(
                      index.result,
                      style: TextStyle(
                        color: bucketColor,
                        fontSize: 10,
                      ),
                      textAlign: TextAlign.center,
                    );
                  },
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
        .fold<double>(0, (prev, e) => prev + e.result.toDouble);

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
              BlocBuilder<CustomerPromiseBloc, CustomerPromiseState>(
                buildWhen: (previous, current) =>
                    current is FetchSustainabilityDetail,
                builder: (context, state) {
                  final bucketColor = switch (state) {
                    final FetchSustainabilityDetailLoaded s =>
                      MapColorUtil.mapColor(
                          context,
                          '$totalRate',
                          s.thresholds.firstWhere((e) =>
                              e.thresholdName.toLowerCase() ==
                              'gender equity index')),
                    _ => AppColors.greyKMK,
                  };

                  return Text(
                    '$totalRate',
                    style: TextStyle(
                      color: bucketColor,
                      fontSize: 10,
                      fontWeight: FontWeight.w600,
                    ),
                  );
                },
              ),
            ],
          ),
        ),
      ],
    );
  }
}
