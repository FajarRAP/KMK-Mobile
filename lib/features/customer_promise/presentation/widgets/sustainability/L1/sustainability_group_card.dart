import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../../common/utils/map_color_util.dart';
import '../../../../../../core/configs/constants/constants.dart';
import '../../../../../../core/domain/entities/threshold_entity.dart';
import '../../../../../../core/shared/shared_methods.dart';
import '../../../../domain/entities/group_entity.dart';
import '../../../bloc/customer_promise_bloc.dart';
import '../../show_details_button.dart';
import 'sustainability_group_detail_row.dart';

class SustainabilityGroupCard extends StatefulWidget {
  const SustainabilityGroupCard({
    super.key,
    this.onTap,
    required this.group,
    required this.thresholds,
  });

  final void Function()? onTap;
  final GroupEntity group;
  final List<ThresholdEntity> thresholds;

  @override
  State<SustainabilityGroupCard> createState() => _GroupCardState();
}

class _GroupCardState extends State<SustainabilityGroupCard> {
  var _showDetails = false;

  @override
  Widget build(BuildContext context) {
    final groupName = widget.group.name.toLowerCase();
    final bucketColor = MapColorUtil.instance.mapColor(
        widget.group.achievement, widget.thresholds.getByName(groupName));

    return GestureDetector(
      onTap: widget.onTap,
      child: Container(
        decoration: BoxDecoration(
          border: Border.all(
            color: context.colors.borderColor,
            width: .7,
          ),
          borderRadius: BorderRadius.circular(10),
          boxShadow: cardBoxShadow,
          color: context.colors.cardSurface,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Group name
            Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: 10,
                vertical: 4,
              ),
              child: Text(
                widget.group.name,
                style: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
            Divider(
              color: context.colors.borderColor,
              height: .5,
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 5),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  const SizedBox(height: 15),
                  // Achievement, Actual, Target
                  Row(
                    children: [
                      // Achievement
                      Container(
                        margin: const EdgeInsets.symmetric(
                          horizontal: 5,
                          vertical: 10,
                        ),
                        width: 135,
                        child: Text(
                          widget.group.achievement,
                          style: TextStyle(
                            fontSize: 30,
                            fontWeight: FontWeight.w600,
                            color: context.colors.onSurface,
                          ),
                        ),
                      ),
                      // Actual
                      Expanded(
                        child: Column(
                          spacing: 8,
                          children: [
                            Text(
                              'Actual',
                              style: TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.w500,
                                color: context.colors.onSurface,
                              ),
                            ),
                            BlocBuilder<CustomerPromiseBloc,
                                CustomerPromiseState>(
                              buildWhen: (previous, current) =>
                                  current is FetchSustainability,
                              builder: (context, state) {
                                return Text(
                                  widget.group.actual,
                                  style: TextStyle(
                                    fontSize: 14,
                                    fontWeight: FontWeight.w600,
                                    color: bucketColor == context.colors.greyKMK
                                        ? context.colors.onSurface
                                        : bucketColor,
                                  ),
                                );
                              },
                            ),
                          ],
                        ),
                      ),
                      // Target
                      Expanded(
                        child: Column(
                          spacing: 8,
                          children: [
                            Text(
                              'Target',
                              style: TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.w500,
                                color: context.colors.onSurface,
                              ),
                            ),
                            Text(
                              widget.group.target,
                              style: TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.w600,
                                color: context.colors.onSurface,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 15),

                  if (_showDetails) ...[
                    const SizedBox(height: 5),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 10),
                      child: _buildDetails(widget.group),
                    ),
                    const SizedBox(height: 20),
                  ],

                  if (widget.group.details.isNotEmpty) ...[
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 5),
                      child: ShowDetailsButton(
                        isButtonPressed: _showDetails,
                        onPressed: () =>
                            setState(() => _showDetails = !_showDetails),
                      ),
                    ),
                    const SizedBox(height: 10),
                  ],
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDetails(GroupEntity group) {
    Widget buildRow(List<String> titles) {
      return Column(
        spacing: 15,
        children: List.generate(
          titles.length,
          (index) => SustainabilityGroupDetailRow(
            title: titles[index],
            value: group.details[index],
          ),
        ),
      );
    }

    switch (group.name) {
      case 'Injury Illness Rate':
        const titles = [
          'Number of Accidents',
          'Minor',
          'Medium',
          'Serious',
          'Number of Employee'
        ];
        return buildRow(titles);
      case 'LTIR':
        const titles = [
          'Number of Accidents',
          'Medium',
          'Serious',
          'Working Hours'
        ];
        return buildRow(titles);
      case 'Safe Machine Rate':
        const titles = [
          'All Machines',
          'Certified Machines',
          'Non-Certified Machines'
        ];
        return buildRow(titles);
      case 'Safety Facilitator Rate':
        const titles = ['Certified Safety Facilitator', 'Number of Employee'];
        return buildRow(titles);
      default:
        return const SizedBox();
    }
  }
}
