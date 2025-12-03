import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

import '../../../../core/configs/assets/app_vectors.dart';
import '../../../../core/shared/shared_methods.dart';

class NearMissCountCard extends StatelessWidget {
  const NearMissCountCard({
    super.key,
    required this.text,
    required this.value,
    this.hasIcon = false,
  });

  final String text;
  final int value;
  final bool hasIcon;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        border: Border.all(
          color: context.colors.borderColor,
          width: .7,
        ),
        borderRadius: BorderRadius.circular(5),
      ),
      padding: const EdgeInsets.all(4),
      child: Row(
        children: [
          Container(
            alignment: Alignment.center,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(5),
              color: context.colors.neutral100KMKColor,
            ),
            height: 37,
            width: 37,
            child: Text(
              '${value}',
              style: TextStyle(
                color: text == 'Opened' && value > 0
                    ? context.colors.yellowKMK
                    : context.colors.onSurface,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
          const SizedBox(width: 10),
          Text(
            text,
            style: TextStyle(
              color: context.colors.onSurface,
              fontWeight: FontWeight.w500,
            ),
          ),
          ...(hasIcon
              ? [
                  const Spacer(),
                  SvgPicture.asset(
                    value > 0 ? AppVectors.warningIcon : AppVectors.done1Icon,
                    colorFilter: ColorFilter.mode(
                      value > 0
                          ? context.colors.yellowKMK
                          : context.colors.greenKMK,
                      BlendMode.srcIn,
                    ),
                    width: 18,
                    height: 18,
                  ),
                ]
              : []),
        ],
      ),
    );
  }
}
