import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../../common/utils/map_color_util.dart';
import '../../../../../../core/configs/router/app_router.dart';
import '../../../../../../core/shared/shared_methods.dart';
import '../../../../domain/entities/sustainability_detail_entity.dart';
import '../../../../domain/entities/sustainability_detail_index_entity.dart';
import '../../../bloc/customer_promise_bloc.dart';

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
        color: context.colors.borderColor,
      ),
      children: [
        TableRow(
          decoration: BoxDecoration(
            borderRadius: const BorderRadius.vertical(
              top: Radius.circular(10),
            ),
            color: context.colors.cardSurfaceSoft,
          ),
          children: [
            Table(
              border: TableBorder(
                verticalInside: BorderSide(
                  color: context.colors.borderColor,
                ),
              ),
              defaultVerticalAlignment: TableCellVerticalAlignment.middle,
              children: [
                TableRow(
                  children: [
                    Text(
                      'Category',
                      style: TextStyle(
                        color: context.colors.onSurface,
                        fontSize: 11,
                        fontWeight: FontWeight.w500,
                      ),
                      textAlign: TextAlign.center,
                    ),
                    Text(
                      'Sustainability Index Name',
                      style: TextStyle(
                        color: context.colors.onSurface,
                        fontSize: 11,
                        fontWeight: FontWeight.w500,
                      ),
                      textAlign: TextAlign.center,
                    ),
                    Text(
                      'Rate (%) / Cost (\$)',
                      style: TextStyle(
                        color: context.colors.onSurface,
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
    final context = navigatorKey.currentContext!;

    return TableRow(
      decoration: const BoxDecoration(color: Colors.white),
      children: [
        Table(
          border: TableBorder(
            verticalInside: BorderSide(
              color: context.colors.borderColor,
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
                    style: TextStyle(
                      color: context.colors.onSurface,
                      fontSize: 10,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ),
                Text(
                  index.indexName,
                  style: TextStyle(
                    color: context.colors.onSurface,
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
                        MapColorUtil.instance.mapColor(
                            index.result,
                            s.thresholds.firstWhere((e) =>
                                e.thresholdName.toLowerCase() ==
                                'gender equity index')),
                      _ => context.colors.greyKMK,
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
    final context = navigatorKey.currentContext!;
    final totalRate = sustainabilityDetail.indices
        .fold<double>(0, (prev, e) => prev + e.result.toDouble);

    return TableRow(
      decoration: BoxDecoration(
        color: context.colors.greyF2F5F6,
      ),
      children: [
        Padding(
          padding: const EdgeInsets.all(8.0),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'TOTAL / AVERAGE RATE (${sustainabilityDetail.categoryName})',
                style: TextStyle(
                  color: context.colors.onSurface,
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
                      MapColorUtil.instance.mapColor(
                          '$totalRate',
                          s.thresholds.firstWhere((e) =>
                              e.thresholdName.toLowerCase() ==
                              'gender equity index')),
                    _ => context.colors.greyKMK,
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
