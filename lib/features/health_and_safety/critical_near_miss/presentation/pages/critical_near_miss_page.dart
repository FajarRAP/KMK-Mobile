import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:kmk/common/widgets/app_bar_widget.dart';
import 'package:kmk/common/widgets/footer_widget.dart';
import 'package:kmk/core/configs/assets/app_vectors.dart';
import 'package:kmk/core/configs/theme/app_colors.dart';

class CriticalNearMissPage extends StatelessWidget {
  const CriticalNearMissPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(140),
        child: AppBarWidget(
          title: 'Near Miss',
          hasSwitch: false,
          hasBackButton: true,
          onBackButtonPressed: () => Navigator.pop(context),
        ),
      ),
      body: LayoutBuilder(
        builder: (context, constraints) {
          return SingleChildScrollView(
            child: ConstrainedBox(
              constraints: BoxConstraints(minHeight: constraints.maxHeight),
              child: Padding(
                padding: const EdgeInsets.fromLTRB(10, 20, 10, 0),
                child: IntrinsicHeight(
                  child: Column(
                    children: [
                      // ORG ID card
                      Container(
                        padding: const EdgeInsets.only(bottom: 7),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          border: Border.all(
                            color: AppColors.borderColor,
                            width: 0.7,
                          ),
                          borderRadius: BorderRadius.circular(10),
                          boxShadow: [
                            BoxShadow(
                              offset: const Offset(0, 4),
                              color: Colors.black.withValues(alpha: 0.07),
                              blurRadius: 50,
                            ),
                          ],
                        ),
                        child: Column(
                          children: [
                            // ORG ID header
                            Container(
                              height: 25,
                              padding: const EdgeInsets.only(left: 12),
                              decoration: const BoxDecoration(
                                color: AppColors.greenKMK,
                                borderRadius: BorderRadius.only(
                                  topLeft: Radius.circular(10),
                                  topRight: Radius.circular(10),
                                ),
                              ),
                              child: const Align(
                                alignment: Alignment.centerLeft,
                                child: Text(
                                  'K1',
                                  style: TextStyle(
                                    fontSize: 14,
                                    color: Colors.white,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ),
                            ),
                            Padding(
                              padding: const EdgeInsets.fromLTRB(10, 10, 10, 7),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  // Critical near miss
                                  // Container(
                                  //   padding: const EdgeInsets.only(
                                  //     top: 8,
                                  //     bottom: 10,
                                  //   ),
                                  //   decoration: BoxDecoration(
                                  //     color: Colors.white,
                                  //     border: Border.all(
                                  //       color: AppColors.borderColor,
                                  //       width: 0.7,
                                  //     ),
                                  //     borderRadius: BorderRadius.circular(10),
                                  //     boxShadow: [
                                  //       BoxShadow(
                                  //         blurRadius: 25,
                                  //         color: Colors.black.withValues(
                                  //           alpha: 0.2,
                                  //         ),
                                  //       ),
                                  //       BoxShadow(
                                  //         blurRadius: 10,
                                  //         color: Colors.black.withValues(
                                  //           alpha: 0.05,
                                  //         ),
                                  //       ),
                                  //     ],
                                  //   ),
                                  //   child: const Column(
                                  //     crossAxisAlignment:
                                  //         CrossAxisAlignment.stretch,
                                  //     children: [
                                  //       Text(
                                  //         'Near Miss',
                                  //         style: TextStyle(
                                  //           fontSize: 14,
                                  //           fontWeight: FontWeight.w600,
                                  //         ),
                                  //         textAlign: TextAlign.center,
                                  //       ),
                                  //       SizedBox(height: 8),
                                  //       Divider(
                                  //         height: 0,
                                  //         thickness: 0.5,
                                  //         color: AppColors.borderColor,
                                  //       ),
                                  //       SizedBox(height: 10),
                                  //       Text(
                                  //         '0',
                                  //         style: TextStyle(
                                  //           fontSize: 30,
                                  //           fontWeight: FontWeight.w600,
                                  //         ),
                                  //         textAlign: TextAlign.center,
                                  //       ),
                                  //     ],
                                  //   ),
                                  // ),
                                  Text(
                                    'Critical Near Miss',
                                    style: TextStyle(
                                      fontSize: 14.sp,
                                      fontWeight: FontWeight.w600,
                                      letterSpacing: -0.03,
                                    ),
                                  ),
                                  SizedBox(height: 10.h),
                                  Row(
                                    spacing: 10.w,
                                    children: [
                                      Expanded(
                                        child: Container(
                                          height: 46.h,
                                          padding: EdgeInsets.all(5.dg),
                                          decoration: BoxDecoration(
                                            borderRadius: BorderRadius.circular(
                                              5.r,
                                            ),
                                            border: Border.all(
                                              color: AppColors.borderColor,
                                            ),
                                          ),
                                          child: Row(
                                            children: [
                                              Container(
                                                width: 37.w,
                                                height: 37.h,
                                                decoration: BoxDecoration(
                                                  color: AppColors
                                                      .neutral100KMKColor,
                                                  borderRadius:
                                                      BorderRadius.circular(
                                                        5.r,
                                                      ),
                                                ),
                                                child: Center(
                                                  child: Text(
                                                    '0',
                                                    style: TextStyle(
                                                      fontSize: 14.sp,
                                                      fontWeight:
                                                          FontWeight.w500,
                                                      letterSpacing: -0.03,
                                                    ),
                                                  ),
                                                ),
                                              ),
                                              SizedBox(width: 10.w),
                                              Text(
                                                'Opened',
                                                style: TextStyle(
                                                  fontSize: 14.sp,
                                                  fontWeight: FontWeight.w500,
                                                  letterSpacing: -0.03,
                                                ),
                                              ),
                                              const Spacer(),
                                              SvgPicture.asset(
                                                AppVectors.done1Icon,
                                              ),
                                            ],
                                          ),
                                        ),
                                      ),
                                      Expanded(
                                        child: Container(
                                          height: 46.h,
                                          padding: EdgeInsets.all(5.dg),
                                          decoration: BoxDecoration(
                                            borderRadius: BorderRadius.circular(
                                              5.r,
                                            ),
                                            border: Border.all(
                                              color: AppColors.borderColor,
                                            ),
                                          ),
                                          child: Row(
                                            children: [
                                              Container(
                                                width: 37.w,
                                                height: 37.h,
                                                decoration: BoxDecoration(
                                                  color: AppColors
                                                      .neutral100KMKColor,
                                                  borderRadius:
                                                      BorderRadius.circular(
                                                        5.r,
                                                      ),
                                                ),
                                                child: Center(
                                                  child: Text(
                                                    '0',
                                                    style: TextStyle(
                                                      fontSize: 14.sp,
                                                      fontWeight:
                                                          FontWeight.w500,
                                                      letterSpacing: -0.03,
                                                    ),
                                                  ),
                                                ),
                                              ),
                                              SizedBox(width: 10.w),
                                              Text(
                                                'Closed',
                                                style: TextStyle(
                                                  fontSize: 14.sp,
                                                  fontWeight: FontWeight.w500,
                                                  letterSpacing: -0.03,
                                                ),
                                              ),
                                              const Spacer(),
                                              SvgPicture.asset(
                                                AppVectors.done1Icon,
                                              ),
                                            ],
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                  SizedBox(height: 22.h),
                                  // Table
                                  Container(
                                    decoration: const BoxDecoration(
                                      border: Border(
                                        bottom: BorderSide(
                                          color: AppColors.borderColor,
                                          width: 0.7,
                                        ),
                                      ),
                                    ),
                                    child: Column(
                                      children: [
                                        // Header
                                        Container(
                                          height: 33,
                                          decoration: const BoxDecoration(
                                            // color: AppColors.greyKMK,
                                            borderRadius: BorderRadius.only(
                                              topLeft: Radius.circular(10),
                                              topRight: Radius.circular(10),
                                            ),
                                          ),
                                          child: const Row(
                                            children: [
                                              Expanded(child: SizedBox()),
                                              Expanded(
                                                child: Text(
                                                  'Opened',
                                                  style: TextStyle(
                                                    fontSize: 14,
                                                    fontWeight: FontWeight.w600,
                                                    color: AppColors.blackKMK,
                                                  ),
                                                  textAlign: TextAlign.center,
                                                ),
                                              ),
                                              Expanded(
                                                child: Text(
                                                  'Closed',
                                                  style: TextStyle(
                                                    fontSize: 14,
                                                    fontWeight: FontWeight.w600,
                                                    color: AppColors.blackKMK,
                                                  ),
                                                  textAlign: TextAlign.center,
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                        // Row D1,
                                        Container(
                                          decoration: const BoxDecoration(
                                            border: Border(
                                              top: BorderSide(
                                                width: 0.5,
                                                color: AppColors.borderColor,
                                              ),
                                            ),
                                          ),
                                          child: Row(
                                            children: [
                                              const Expanded(
                                                child: Padding(
                                                  padding: EdgeInsets.symmetric(
                                                    vertical: 8,
                                                  ),
                                                  child: Text(
                                                    'Main Office',
                                                    style: TextStyle(
                                                      fontSize: 14,
                                                      color: AppColors.blackKMK,
                                                      fontWeight:
                                                          FontWeight.w400,
                                                    ),
                                                    textAlign: TextAlign.center,
                                                  ),
                                                ),
                                              ),
                                              const Expanded(
                                                child: Padding(
                                                  padding: EdgeInsets.symmetric(
                                                    vertical: 8,
                                                  ),
                                                  child: Text(
                                                    '0',
                                                    style: TextStyle(
                                                      fontSize: 14,
                                                      color: AppColors.blackKMK,
                                                      fontWeight:
                                                          FontWeight.w400,
                                                    ),
                                                    textAlign: TextAlign.center,
                                                  ),
                                                ),
                                              ),
                                              Expanded(
                                                child: Container(
                                                  padding:
                                                      const EdgeInsets.symmetric(
                                                        vertical: 8,
                                                      ),
                                                  child: const Text(
                                                    '0',
                                                    style: TextStyle(
                                                      fontSize: 14,
                                                      color: AppColors.blackKMK,
                                                      fontWeight:
                                                          FontWeight.w400,
                                                    ),
                                                    textAlign: TextAlign.center,
                                                  ),
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                        // Row D1
                                        Container(
                                          decoration: const BoxDecoration(
                                            border: Border(
                                              top: BorderSide(
                                                width: 0.5,
                                                color: AppColors.borderColor,
                                              ),
                                            ),
                                          ),
                                          child: Row(
                                            children: [
                                              const Expanded(
                                                child: Padding(
                                                  padding: EdgeInsets.symmetric(
                                                    vertical: 8,
                                                  ),
                                                  child: Text(
                                                    'D1',
                                                    style: TextStyle(
                                                      fontSize: 14,
                                                      color: AppColors.blackKMK,
                                                      fontWeight:
                                                          FontWeight.w400,
                                                    ),
                                                    textAlign: TextAlign.center,
                                                  ),
                                                ),
                                              ),
                                              const Expanded(
                                                child: Padding(
                                                  padding: EdgeInsets.symmetric(
                                                    vertical: 8,
                                                  ),
                                                  child: Text(
                                                    '0',
                                                    style: TextStyle(
                                                      fontSize: 14,
                                                      color: AppColors.blackKMK,
                                                      fontWeight:
                                                          FontWeight.w400,
                                                    ),
                                                    textAlign: TextAlign.center,
                                                  ),
                                                ),
                                              ),
                                              Expanded(
                                                child: Container(
                                                  padding:
                                                      const EdgeInsets.symmetric(
                                                        vertical: 8,
                                                      ),
                                                  child: const Text(
                                                    '0',
                                                    style: TextStyle(
                                                      fontSize: 14,
                                                      color: AppColors.blackKMK,
                                                      fontWeight:
                                                          FontWeight.w400,
                                                    ),
                                                    textAlign: TextAlign.center,
                                                  ),
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                      // const SizedBox(height: 20),
                      // Container(
                      //   padding: const EdgeInsets.only(bottom: 7),
                      //   decoration: BoxDecoration(
                      //     color: Colors.white,
                      //     border: Border.all(color: AppColors.borderColor, width: 0.7),
                      //     borderRadius: BorderRadius.circular(10),
                      //     boxShadow: [
                      //       BoxShadow(
                      //         offset: const Offset(0, 4),
                      //         color: Colors.black.withValues(alpha: 0.07),
                      //         blurRadius: 50,
                      //       ),
                      //     ],
                      //   ),
                      //   child: Column(
                      //     children: [
                      //       // ORG ID header
                      //       Container(
                      //         height: 35,
                      //         padding: const EdgeInsets.only(left: 12),
                      //         decoration: const BoxDecoration(
                      //           color: AppColors.greyKMK,
                      //           borderRadius: BorderRadius.only(
                      //             topLeft: Radius.circular(10),
                      //             topRight: Radius.circular(10),
                      //           ),
                      //         ),
                      //         child: const Align(
                      //           alignment: Alignment.centerLeft,
                      //           child: Text(
                      //             'K6',
                      //             style: TextStyle(
                      //               fontSize: 16,
                      //               color: Colors.white,
                      //               fontWeight: FontWeight.w600,
                      //             ),
                      //           ),
                      //         ),
                      //       ),
                      //       Padding(
                      //         padding: const EdgeInsets.fromLTRB(10, 10, 10, 7),
                      //         child: Column(
                      //           spacing: 10,
                      //           children: [
                      //             // Critical near miss
                      //             Container(
                      //               padding: const EdgeInsets.only(top: 8, bottom: 10),
                      //               decoration: BoxDecoration(
                      //                 color: Colors.white,
                      //                 border: Border.all(
                      //                   color: AppColors.borderColor,
                      //                   width: 0.7,
                      //                 ),
                      //                 borderRadius: BorderRadius.circular(10),
                      //                 boxShadow: [
                      //                   BoxShadow(
                      //                     blurRadius: 25,
                      //                     color: Colors.black.withValues(alpha: 0.2),
                      //                   ),
                      //                   BoxShadow(
                      //                     blurRadius: 10,
                      //                     color: Colors.black.withValues(alpha: 0.05),
                      //                   ),
                      //                 ],
                      //               ),
                      //               child: const Column(
                      //                 crossAxisAlignment: CrossAxisAlignment.stretch,
                      //                 children: [
                      //                   Text(
                      //                     'Near Miss',
                      //                     style: TextStyle(
                      //                       fontSize: 14,
                      //                       fontWeight: FontWeight.w600,
                      //                     ),
                      //                     textAlign: TextAlign.center,
                      //                   ),
                      //                   SizedBox(height: 8),
                      //                   Divider(
                      //                     height: 0,
                      //                     thickness: 0.5,
                      //                     color: AppColors.borderColor,
                      //                   ),
                      //                   SizedBox(height: 10),
                      //                   Text(
                      //                     '0',
                      //                     style: TextStyle(
                      //                       fontSize: 30,
                      //                       fontWeight: FontWeight.w600,
                      //                     ),
                      //                     textAlign: TextAlign.center,
                      //                   ),
                      //                 ],
                      //               ),
                      //             ),
                      //             // Main office
                      //             Container(
                      //               decoration: BoxDecoration(
                      //                 color: Colors.white,
                      //                 border: Border.all(
                      //                   color: AppColors.borderColor,
                      //                   width: 0.7,
                      //                 ),
                      //                 borderRadius: BorderRadius.circular(10),
                      //                 boxShadow: [
                      //                   BoxShadow(
                      //                     blurRadius: 25,
                      //                     color: Colors.black.withValues(alpha: 0.2),
                      //                   ),
                      //                   BoxShadow(
                      //                     blurRadius: 10,
                      //                     color: Colors.black.withValues(alpha: 0.05),
                      //                   ),
                      //                 ],
                      //               ),
                      //               child: Column(
                      //                 children: [
                      //                   // Header
                      //                   Container(
                      //                     height: 33,
                      //                     decoration: const BoxDecoration(
                      //                       color: AppColors.greyKMK,
                      //                       borderRadius: BorderRadius.only(
                      //                         topLeft: Radius.circular(10),
                      //                         topRight: Radius.circular(10),
                      //                       ),
                      //                     ),
                      //                     child: const Row(
                      //                       children: [
                      //                         Expanded(
                      //                           child: Text(
                      //                             'Main Office',
                      //                             style: TextStyle(
                      //                               fontSize: 14,
                      //                               fontWeight: FontWeight.w600,
                      //                               color: Colors.white,
                      //                             ),
                      //                             textAlign: TextAlign.center,
                      //                           ),
                      //                         ),
                      //                         Expanded(
                      //                           child: Text(
                      //                             '0',
                      //                             style: TextStyle(
                      //                               fontSize: 14,
                      //                               fontWeight: FontWeight.w600,
                      //                               color: Colors.white,
                      //                             ),
                      //                             textAlign: TextAlign.center,
                      //                           ),
                      //                         ),
                      //                       ],
                      //                     ),
                      //                   ),
                      //                   // Row D1,
                      //                   Container(
                      //                     decoration: const BoxDecoration(
                      //                       border: Border(
                      //                         top: BorderSide(
                      //                           width: 0.5,
                      //                           color: AppColors.borderColor,
                      //                         ),
                      //                       ),
                      //                     ),
                      //                     child: Row(
                      //                       children: [
                      //                         const Expanded(
                      //                           child: Padding(
                      //                             padding: EdgeInsets.symmetric(
                      //                               vertical: 8,
                      //                             ),
                      //                             child: Text(
                      //                               'T1',
                      //                               style: TextStyle(
                      //                                 fontSize: 14,
                      //                                 color: AppColors.blackKMK,
                      //                                 fontWeight: FontWeight.w400,
                      //                               ),
                      //                               textAlign: TextAlign.center,
                      //                             ),
                      //                           ),
                      //                         ),
                      //                         Expanded(
                      //                           child: Container(
                      //                             padding: const EdgeInsets.symmetric(
                      //                               vertical: 8,
                      //                             ),
                      //                             color: AppColors.cellBgColor,
                      //                             child: const Text(
                      //                               '0',
                      //                               style: TextStyle(
                      //                                 fontSize: 14,
                      //                                 color: AppColors.blackKMK,
                      //                                 fontWeight: FontWeight.w400,
                      //                               ),
                      //                               textAlign: TextAlign.center,
                      //                             ),
                      //                           ),
                      //                         ),
                      //                       ],
                      //                     ),
                      //                   ),
                      //                   // Row D2
                      //                   Container(
                      //                     decoration: const BoxDecoration(
                      //                       border: Border(
                      //                         top: BorderSide(
                      //                           width: 0.5,
                      //                           color: AppColors.borderColor,
                      //                         ),
                      //                       ),
                      //                     ),
                      //                     child: Row(
                      //                       children: [
                      //                         const Expanded(
                      //                           child: Padding(
                      //                             padding: EdgeInsets.symmetric(
                      //                               vertical: 8,
                      //                             ),
                      //                             child: Text(
                      //                               'T2',
                      //                               style: TextStyle(
                      //                                 fontSize: 14,
                      //                                 color: AppColors.blackKMK,
                      //                                 fontWeight: FontWeight.w400,
                      //                               ),
                      //                               textAlign: TextAlign.center,
                      //                             ),
                      //                           ),
                      //                         ),
                      //                         Expanded(
                      //                           child: Container(
                      //                             padding: const EdgeInsets.symmetric(
                      //                               vertical: 8,
                      //                             ),
                      //                             color: AppColors.cellBgColor,
                      //                             child: const Text(
                      //                               '0',
                      //                               style: TextStyle(
                      //                                 fontSize: 14,
                      //                                 color: AppColors.blackKMK,
                      //                                 fontWeight: FontWeight.w400,
                      //                               ),
                      //                               textAlign: TextAlign.center,
                      //                             ),
                      //                           ),
                      //                         ),
                      //                       ],
                      //                     ),
                      //                   ),
                      //                   // Row D3
                      //                   Container(
                      //                     decoration: const BoxDecoration(
                      //                       border: Border(
                      //                         top: BorderSide(
                      //                           width: 0.5,
                      //                           color: AppColors.borderColor,
                      //                         ),
                      //                       ),
                      //                     ),
                      //                     child: Row(
                      //                       children: [
                      //                         const Expanded(
                      //                           child: Padding(
                      //                             padding: EdgeInsets.symmetric(
                      //                               vertical: 8,
                      //                             ),
                      //                             child: Text(
                      //                               'Bottom T1',
                      //                               style: TextStyle(
                      //                                 fontSize: 14,
                      //                                 color: AppColors.blackKMK,
                      //                                 fontWeight: FontWeight.w400,
                      //                               ),
                      //                               textAlign: TextAlign.center,
                      //                             ),
                      //                           ),
                      //                         ),
                      //                         Expanded(
                      //                           child: Container(
                      //                             padding: const EdgeInsets.symmetric(
                      //                               vertical: 8,
                      //                             ),
                      //                             color: AppColors.cellBgColor,
                      //                             child: const Text(
                      //                               '0',
                      //                               style: TextStyle(
                      //                                 fontSize: 14,
                      //                                 color: AppColors.blackKMK,
                      //                                 fontWeight: FontWeight.w400,
                      //                               ),
                      //                               textAlign: TextAlign.center,
                      //                             ),
                      //                           ),
                      //                         ),
                      //                       ],
                      //                     ),
                      //                   ),
                      //                 ],
                      //               ),
                      //             ),
                      //           ],
                      //         ),
                      //       ),
                      //     ],
                      //   ),
                      // ),
                      // const SizedBox(height: 39),
                      const Spacer(),
                      // Footer,
                      const FooterWidget(
                        text: 'KPI Master Plan Footer Information',
                      ),
                    ],
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
