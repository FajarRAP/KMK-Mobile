import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/configs/constants/constants.dart';
import '../../../../core/configs/router/app_router.dart';
import '../../../../core/shared/shared_methods.dart';
import '../../domain/entities/accidents_by_organization/accidents_detail_entity.dart';

class AccidentsSeverityTableWidget extends StatelessWidget {
  const AccidentsSeverityTableWidget({
    super.key,
    required this.orgId,
    required this.details,
  });

  final String orgId;
  final List<AccidentsDetailEntity> details;

  @override
  Widget build(BuildContext context) {
    return Container(
      clipBehavior: Clip.hardEdge,
      decoration: BoxDecoration(
        color: context.colors.cardSurface,
        border: Border.all(width: 0.7, color: context.colors.borderColor),
        borderRadius: BorderRadius.circular(10),
        boxShadow: BoxShadows.cardBoxShadow,
      ),
      child: Column(
        children: [
          _buildTableHeader(),
          ListView.builder(
            shrinkWrap: true,
            padding: EdgeInsets.zero,
            physics: const NeverScrollableScrollPhysics(),
            itemBuilder: (context, index) {
              final detail = details[index];
              return _buildTableRow(
                context: context,
                location: detail.location,
                medium: detail.medium,
                serious: detail.serious,
                fatality: detail.fatality,
              );
            },
            itemCount: details.length,
          ),
        ],
      ),
    );
  }

  Widget _buildTableHeader() {
    final context = navigatorKey.currentContext!;

    return Container(
      decoration: BoxDecoration(
        borderRadius: const BorderRadius.vertical(
          top: Radius.circular(10),
        ),
        color: context.colors.greyKMK,
      ),
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: const Row(
        children: [
          Expanded(flex: 4, child: SizedBox()),
          Expanded(
            flex: 3,
            child: Text(
              'Medium',
              style: TextStyle(
                fontSize: 14,
                color: Colors.white,
                fontWeight: FontWeight.w600,
                letterSpacing: -0.02,
              ),
              textAlign: TextAlign.center,
            ),
          ),
          Expanded(
            flex: 3,
            child: Text(
              'Serious',
              style: TextStyle(
                fontSize: 14,
                color: Colors.white,
                fontWeight: FontWeight.w600,
                letterSpacing: -0.02,
              ),
              textAlign: TextAlign.center,
            ),
          ),
          Expanded(
            flex: 3,
            child: Text(
              'Fatal',
              style: TextStyle(
                fontSize: 14,
                color: Colors.white,
                fontWeight: FontWeight.w600,
                letterSpacing: -0.02,
              ),
              textAlign: TextAlign.center,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTableRow({
    required BuildContext context,
    required String location,
    required int medium,
    required int serious,
    required int fatality,
  }) {
    return Container(
      height: 60,
      decoration: BoxDecoration(
        border: Border(
          top: BorderSide(color: context.colors.borderColor, width: 0.7),
        ),
      ),
      child: Row(
        children: [
          Expanded(
            flex: 4,
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 8),
              child: Text(
                location.toTitleCase,
                style: TextStyle(
                  fontSize: 14,
                  color: context.colors.blackKMK,
                  fontWeight: FontWeight.w400,
                  letterSpacing: -0.02,
                ),
                textAlign: TextAlign.center,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ),
          Expanded(
            flex: 3,
            child: _TableCell(
              type: 'Medium',
              orgId: orgId,
              location: location,
              value: medium,
            ),
          ),
          Expanded(
            flex: 3,
            child: _TableCell(
              type: 'Serious',
              orgId: orgId,
              location: location,
              value: serious,
            ),
          ),
          Expanded(
            flex: 3,
            child: _TableCell(
              type: 'Fatality',
              orgId: orgId,
              location: location,
              value: fatality,
            ),
          ),
        ],
      ),
    );
  }
}

class _TableCell extends StatelessWidget {
  const _TableCell({
    required this.type,
    required this.orgId,
    required this.location,
    required this.value,
  });

  final String type;
  final String orgId;
  final String location;
  final int value;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => context.pushNamed(
        accidentsDetailRoute,
        queryParameters: {
          'orgId': orgId,
          'location': location,
        },
      ),
      child: Container(
        alignment: Alignment.center,
        decoration: BoxDecoration(color: context.colors.cellBgColor),
        padding: const EdgeInsets.symmetric(vertical: 8),
        child: Text(
          value.toString(),
          style: TextStyle(
            fontSize: 14,
            color: switch (type) {
              'Medium' => value > 0
                  ? context.colors.yellowKMK
                  : context.colors.resultTextColor,
              'Serious' => value > 0
                  ? context.colors.redKMK
                  : context.colors.resultTextColor,
              'Fatality' => value > 0
                  ? context.colors.redKMK
                  : context.colors.resultTextColor,
              _ => null,
            },
            fontWeight: value > 0 ? FontWeight.w600 : FontWeight.w400,
            letterSpacing: -0.02,
          ),
          textAlign: TextAlign.center,
        ),
      ),
    );
  }
}
