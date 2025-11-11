import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../../../../common/utils/map_color_util.dart';
import '../../../../../../core/configs/constants/constants.dart';
import '../../../../../../core/configs/router/app_router.dart';
import '../../../../../../core/domain/entities/threshold_entity.dart';
import '../../../../../../core/shared/shared_methods.dart';
import '../../../../../dashboard/presentation/widgets/bucket_header.dart';
import '../../../../domain/entities/production_by_organization_entity.dart';
import 'production_building_widget.dart';

class ProductionOrganizationCard extends StatelessWidget {
  const ProductionOrganizationCard({
    super.key,
    required this.production,
    required this.threshold,
  });

  final ProductionByOrganizationEntity production;
  final ThresholdEntity threshold;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: context.cardDecoration.copyWith(
        borderRadius: BorderRadius.circular(8),
        boxShadow: cardBoxShadow50,
      ),
      margin: const EdgeInsets.symmetric(horizontal: 10),
      child: Column(
        children: [
          BucketHeader(
            title: production.organizationId,
            bucketColor: MapColorUtil.instance.mapColor(
              production.buildings.first.rate,
              threshold,
            ),
          ),
          const SizedBox(height: 10),
          ListView.separated(
            itemBuilder: (context, index) => Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10),
              child: ProductionBuildingWidget(
                onTap: () => context.pushNamed(
                  productionDetailRoute,
                  queryParameters: {
                    'orgId': production.organizationId,
                    'building': production.buildings[index].building,
                  },
                ),
                building: production.buildings[index],
                productionThreshold: threshold,
              ),
            ),
            separatorBuilder: (context, index) => const SizedBox(height: 10),
            itemCount: production.buildings.length,
            padding: EdgeInsets.zero,
            physics: const NeverScrollableScrollPhysics(),
            shrinkWrap: true,
          ),
          const SizedBox(height: 10),
        ],
      ),
    );
  }
}
