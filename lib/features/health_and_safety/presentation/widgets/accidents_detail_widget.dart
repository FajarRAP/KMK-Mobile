import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../../../core/shared/shared_methods.dart';
import '../../domain/entities/accidents_details/accidents_detail_entity.dart';

class AccidentsDetailWidget extends StatelessWidget {
  const AccidentsDetailWidget({
    super.key,
    required this.accidentsDetail,
  });

  final AccidentsDetailL2Entity accidentsDetail;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(15, 10, 15, 12),
      decoration: BoxDecoration(
        color: context.colors.cardSurface,
        border: Border.all(color: context.colors.borderColor, width: 0.7),
        borderRadius: BorderRadius.circular(10),
        // boxShadow: [
        //   BoxShadow(
        //     blurRadius: 10,
        //     color: Colors.black.withValues(alpha: 0.2),
        //   ),
        //   BoxShadow(
        //     blurRadius: 10,
        //     color: Colors.black.withValues(alpha: 0.05),
        //   ),
        // ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: 20,
        children: [
          // Date
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: 4,
            children: [
              Text(
                'Date',
                style: TextStyle(
                  color: context.colors.softGreyColor,
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                ),
              ),
              Text(
                DateFormat('dd/MM/yyyy')
                    .format(DateTime.parse(accidentsDetail.occuredDate)),
                style: TextStyle(
                  color: context.colors.blackKMK,
                  fontSize: 14,
                  fontWeight: FontWeight.w400,
                ),
              ),
            ],
          ),

          // Location and Type
          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  spacing: 4,
                  children: [
                    Text(
                      'Location',
                      style: TextStyle(
                        color: context.colors.softGreyColor,
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    Text(
                      accidentsDetail.location,
                      style: TextStyle(
                        color: context.colors.blackKMK,
                        fontSize: 14,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                  ],
                ),
              ),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  spacing: 4,
                  children: [
                    Text(
                      'Type',
                      style: TextStyle(
                        color: context.colors.softGreyColor,
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    Text(
                      accidentsDetail.type,
                      style: TextStyle(
                        color: context.colors.blackKMK,
                        fontSize: 14,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),

          // Case Description
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: 4,
            children: [
              Text(
                'Case Description',
                style: TextStyle(
                  color: context.colors.softGreyColor,
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                ),
              ),
              Text(
                accidentsDetail.caseDescription,
                style: TextStyle(
                  color: context.colors.blackKMK,
                  fontSize: 14,
                  fontWeight: FontWeight.w400,
                ),
                maxLines: 6,
                overflow: TextOverflow.ellipsis,
              ),
              const Divider(),
            ],
          ),

          // Status
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Status',
                style: TextStyle(
                  color: context.colors.softGreyColor,
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                ),
              ),
              Container(
                width: 78,
                height: 33,
                decoration: BoxDecoration(
                  color: accidentsDetail.status.toLowerCase() == 'closed'
                      ? context.colors.greenKMK
                      : context.colors.redKMK,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Center(
                  child: Text(
                    accidentsDetail.status.toTitleCase,
                    style: const TextStyle(
                      fontSize: 14,
                      color: Colors.white,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),
            ],
          ),

          // Button View Detail
          OutlinedButton(
            onPressed: () => showDialog(
              context: context,
              barrierColor: Colors.black.withValues(alpha: 0.8),
              animationStyle: const AnimationStyle(
                curve: Curves.easeInOut,
                duration: Duration(milliseconds: 200),
              ),
              builder: (context) => _buildDialog(
                context,
                accidentsDetail,
              ),
            ),
            style: OutlinedButton.styleFrom(
              overlayColor: context.colors.borderColor,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadiusGeometry.circular(8),
              ),
              side: BorderSide(
                color: context.colors.primaryIdeasBlue,
                width: 0.7,
              ),
            ),
            child: Text(
              'View Details',
              style: TextStyle(
                color: context.colors.primaryIdeasBlue,
                fontSize: 12,
                fontWeight: FontWeight.w500,
                letterSpacing: -0.02,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Dialog _buildDialog(
    BuildContext context,
    AccidentsDetailL2Entity accidentDetail,
  ) {
    return Dialog(
      backgroundColor: Colors.transparent,
      insetPadding: const EdgeInsets.symmetric(horizontal: 20),
      child: Stack(
        children: [
          Container(
            height: 618,
            margin: const EdgeInsets.only(top: 34),
            padding: const EdgeInsets.only(left: 15),
            decoration: BoxDecoration(
              color: context.colors.cardColor,
              border: Border.all(color: context.colors.borderColor, width: 0.7),
              borderRadius: BorderRadius.circular(10),
              boxShadow: [
                BoxShadow(
                  blurRadius: 25,
                  color: Colors.black.withValues(alpha: 0.2),
                ),
                BoxShadow(
                  blurRadius: 10,
                  color: Colors.black.withValues(alpha: 0.05),
                ),
              ],
            ),
            child: Scrollbar(
              thickness: 8,
              radius: const Radius.circular(8),
              child: SingleChildScrollView(
                child: Padding(
                  padding: const EdgeInsets.only(
                    top: 21,
                    right: 15,
                    bottom: 21,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    spacing: 20,
                    children: [
                      // Date,
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        spacing: 4,
                        children: [
                          Text(
                            'Date',
                            style: TextStyle(
                              color: context.colors.softGreyColor,
                              fontSize: 14,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          Text(
                            DateFormat('dd/MM/yyyy').format(
                                DateTime.parse(accidentsDetail.occuredDate)),
                            style: TextStyle(
                              color: context.colors.blackKMK,
                              fontSize: 14,
                              fontWeight: FontWeight.w400,
                            ),
                          ),
                        ],
                      ),

                      // Location and Type
                      Row(
                        children: [
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              spacing: 4,
                              children: [
                                Text(
                                  'Location',
                                  style: TextStyle(
                                    color: context.colors.softGreyColor,
                                    fontSize: 14,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                                Text(
                                  accidentDetail.location,
                                  style: TextStyle(
                                    color: context.colors.blackKMK,
                                    fontSize: 14,
                                    fontWeight: FontWeight.w400,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              spacing: 4,
                              children: [
                                Text(
                                  'Type',
                                  style: TextStyle(
                                    color: context.colors.softGreyColor,
                                    fontSize: 14,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                                Text(
                                  accidentDetail.type,
                                  style: TextStyle(
                                    color: context.colors.blackKMK,
                                    fontSize: 14,
                                    fontWeight: FontWeight.w400,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),

                      // Case Description
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        spacing: 4,
                        children: [
                          Text(
                            'Case Description',
                            style: TextStyle(
                              color: context.colors.softGreyColor,
                              fontSize: 14,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          Text(
                            accidentDetail.caseDescription,
                            style: TextStyle(
                              color: context.colors.blackKMK,
                              fontSize: 14,
                              fontWeight: FontWeight.w400,
                            ),
                            maxLines: 6,
                            overflow: TextOverflow.ellipsis,
                          ),
                          const Divider(),
                        ],
                      ),

                      // Status
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            'Status',
                            style: TextStyle(
                              color: context.colors.softGreyColor,
                              fontSize: 14,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          Container(
                            width: 78,
                            height: 33,
                            decoration: BoxDecoration(
                              color: accidentDetail.status.toLowerCase() ==
                                      'closed'
                                  ? context.colors.greenKMK
                                  : context.colors.redKMK,
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: Center(
                              child: Text(
                                accidentDetail.status.toTitleCase,
                                style: const TextStyle(
                                  fontSize: 14,
                                  color: Colors.white,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),

                      // Updates
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Updates',
                            style: TextStyle(
                              color: context.colors.softGreyColor,
                              fontSize: 14,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            accidentDetail.updates,
                            style: TextStyle(
                              color: context.colors.blackKMK,
                              fontSize: 14,
                              fontWeight: FontWeight.w400,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
          Positioned(
            top: 0,
            right: 0,
            child: GestureDetector(
              onTap: () => Navigator.pop(context),
              child: Container(
                width: 24,
                height: 24,
                decoration: BoxDecoration(
                  color: context.colors.cardSurface,
                  shape: BoxShape.circle,
                ),
                child: const Icon(Icons.close_rounded, size: 20),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
