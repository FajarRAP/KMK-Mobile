import 'package:flutter/material.dart';

import '../../../../../../common/utils/map_color_util.dart';
import '../../../../../../core/configs/constants/constants.dart';
import '../../../../../../core/domain/entities/threshold_entity.dart';
import '../../../../../../core/presentation/widgets/animated_linear_progress_indicator.dart';
import '../../../../../../core/shared/shared_methods.dart';
import '../../../../domain/entities/setting_ratio_by_building_entity.dart';

class SettingRatioLineItem extends StatelessWidget {
  const SettingRatioLineItem({
    super.key,
    required this.settingRatioByBuilding,
    required this.threshold,
  });

  final SettingRatioByBuildingEntity settingRatioByBuilding;
  final ThresholdEntity threshold;

  @override
  Widget build(BuildContext context) {
    if (settingRatioByBuilding.line == 'TOTAL') {
      const SizedBox();
    }

    final textColor = MapColorUtil.instance.mapColor(
      settingRatioByBuilding.rate,
      threshold,
    );

    return Container(
      decoration: context.cardDecoration.copyWith(
        borderRadius: BorderRadius.circular(10),
        boxShadow: BoxShadows.cardBoxShadow25,
        color: context.colors.cardColor,
      ),
      child: Column(
        children: [
          Container(
            alignment: Alignment.centerLeft,
            padding: const EdgeInsets.symmetric(
              horizontal: 10,
              vertical: 4,
            ),
            decoration: BoxDecoration(
              color: context.colors.cardColor,
              border: Border(
                bottom: BorderSide(
                  color: context.colors.borderColor,
                  width: .5,
                ),
              ),
              borderRadius: const BorderRadius.vertical(
                top: Radius.circular(10),
              ),
            ),
            child: Text(
              settingRatioByBuilding.line,
              style: TextStyle(
                fontSize: 14,
                color: context.colors.resultTextColor,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(20),
            child: Row(
              spacing: 8,
              children: [
                Expanded(
                  flex: 3,
                  child: Text(
                    _parseRate(settingRatioByBuilding.rate),
                    style: TextStyle(
                      color: textColor == context.colors.greyKMK
                          ? context.colors.resultTextColor
                          : textColor,
                      fontSize: 30,
                      fontWeight: FontWeight.w600,
                      letterSpacing: -0.02,
                    ),
                  ),
                ),
                Expanded(
                  flex: 4,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Average Setting Days',
                        style: TextStyle(
                          color: context.colors.resultTextColor,
                          fontSize: 14,
                          letterSpacing: -0.02,
                        ),
                      ),
                      const SizedBox(height: 6),
                      Stack(
                        alignment: Alignment.center,
                        children: [
                          AnimatedLinearProgressIndicator(
                            result: '-',
                            target: '${settingRatioByBuilding.result}',
                            color: MapColorUtil.instance.mapColor(
                              settingRatioByBuilding.rate,
                              threshold,
                            ),
                            end: settingRatioByBuilding.result,
                          ),
                          Text(
                            settingRatioByBuilding.result == 0.0
                                ? '0'
                                : '${settingRatioByBuilding.result} Days',
                            style: const TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.w500,
                              fontSize: 12,
                              letterSpacing: -0.03,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

String _parseRate(String rate) => rate == '.00%' ? 'N/A' : rate;
