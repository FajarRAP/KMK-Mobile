import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

import '../../../../core/configs/assets/app_vectors.dart';
import '../../../../core/configs/constants/constants.dart';
import '../../../../core/shared/shared_methods.dart';

class AccidentsSeverityStatusWidget extends StatelessWidget {
  const AccidentsSeverityStatusWidget({
    super.key,
    required this.medium,
    required this.serious,
    required this.fatality,
  });

  final int medium;
  final int serious;
  final int fatality;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: context.colors.cardSurfaceSoft,
        border: Border.all(width: 0.7, color: context.colors.borderColor),
        borderRadius: BorderRadius.circular(10),
        boxShadow: cardBoxShadow,
      ),
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 8),
            child: Row(
              children: [
                Expanded(
                  child: Text(
                    'Medium',
                    style: TextStyle(
                      fontSize: 14,
                      color: context.colors.blackKMK,
                      fontWeight: FontWeight.w600,
                      letterSpacing: -0.02,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ),
                Expanded(
                  child: Text(
                    'Serious',
                    style: TextStyle(
                      fontSize: 14,
                      color: context.colors.blackKMK,
                      fontWeight: FontWeight.w600,
                      letterSpacing: -0.02,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ),
                Expanded(
                  child: Text(
                    'Fatal',
                    style: TextStyle(
                      fontSize: 14,
                      color: context.colors.blackKMK,
                      fontWeight: FontWeight.w600,
                      letterSpacing: -0.02,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ),
              ],
            ),
          ),
          Divider(
            color: context.colors.borderColor,
            height: 1,
          ),
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 8),
            child: Row(
              children: [
                _AccidentCount(count: medium),
                _AccidentCount(count: serious),
                _AccidentCount(count: fatality),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _AccidentCount extends StatelessWidget {
  const _AccidentCount({
    required this.count,
  });

  final int count;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        spacing: 6,
        children: [
          Text(
            count.toString(),
            style: TextStyle(
              fontSize: 30,
              fontWeight: FontWeight.w600,
              color: context.colors.blackKMK,
            ),
          ),
          SvgPicture.asset(
            count > 0 ? AppVectors.warningIcon : AppVectors.done1Icon,
            width: 19.5,
            height: 19.5,
            colorFilter: ColorFilter.mode(
              count > 0 ? context.colors.redKMK : context.colors.greenKMK,
              BlendMode.srcIn,
            ),
          ),
        ],
      ),
    );
  }
}
