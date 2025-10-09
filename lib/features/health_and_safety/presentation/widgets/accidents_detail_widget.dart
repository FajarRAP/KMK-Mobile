import 'package:flutter/material.dart';

import '../../../../../core/configs/theme/app_colors.dart';

class AccidentsDetailWidget extends StatelessWidget {
  const AccidentsDetailWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(15, 10, 15, 12),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(color: AppColors.borderColor, width: 0.7),
        borderRadius: BorderRadius.circular(10),
        boxShadow: [
          BoxShadow(blurRadius: 25, color: Colors.black.withValues(alpha: 0.2)),
          BoxShadow(
            blurRadius: 10,
            color: Colors.black.withValues(alpha: 0.05),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: 20,
        children: [
          // Date
          const Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: 4,
            children: [
              Text(
                'Date',
                style: TextStyle(
                  color: AppColors.softGreyColor,
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                ),
              ),
              Text(
                '06/11/2025',
                style: TextStyle(
                  color: AppColors.blackKMK,
                  fontSize: 14,
                  fontWeight: FontWeight.w400,
                ),
              ),
            ],
          ),

          // Location and Type
          const Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  spacing: 4,
                  children: [
                    Text(
                      'Location',
                      style: TextStyle(
                        color: AppColors.softGreyColor,
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    Text(
                      'Cutting IM Line 1',
                      style: TextStyle(
                        color: AppColors.blackKMK,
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
                        color: AppColors.softGreyColor,
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    Text(
                      'Medium',
                      style: TextStyle(
                        color: AppColors.blackKMK,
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
          const Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: 4,
            children: [
              Text(
                'Case Description',
                style: TextStyle(
                  color: AppColors.softGreyColor,
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                ),
              ),
              Text(
                'Karyawan merupakan operator mesin Cutting TH IM, Sebelum kejadian operator sedang mengerjakan proses cutting material, saat bersamaan operator akan mengatur cutting dies.  Dikarenakan tidak berkonsetrasi ibu jari tangan kanan terkena cutting dies dan menyebabkan luka sobek/luka dalam.',
                style: TextStyle(
                  color: AppColors.blackKMK,
                  fontSize: 14,
                  fontWeight: FontWeight.w400,
                ),
                maxLines: 6,
                overflow: TextOverflow.ellipsis,
              ),
              Divider(),
            ],
          ),

          // Status
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Status',
                style: TextStyle(
                  color: AppColors.softGreyColor,
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                ),
              ),
              Container(
                width: 78,
                height: 33,
                decoration: BoxDecoration(
                  color: AppColors.redKMK,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: const Center(
                  child: Text(
                    'Closed',
                    style: TextStyle(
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
              builder: (context) => _buildDialog(context),
            ),
            style: OutlinedButton.styleFrom(
              overlayColor: AppColors.borderColor,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadiusGeometry.circular(8),
              ),
              side: const BorderSide(
                color: AppColors.primaryIdeasBlue,
                width: 0.7,
              ),
            ),
            child: const Text(
              'View Details',
              style: TextStyle(
                color: AppColors.primaryIdeasBlue,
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

  Dialog _buildDialog(BuildContext context) {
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
              color: Colors.white,
              border: Border.all(color: AppColors.borderColor, width: 0.7),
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
                      const Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        spacing: 4,
                        children: [
                          Text(
                            'Date',
                            style: TextStyle(
                              color: AppColors.softGreyColor,
                              fontSize: 14,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          Text(
                            '06/11/2025',
                            style: TextStyle(
                              color: AppColors.blackKMK,
                              fontSize: 14,
                              fontWeight: FontWeight.w400,
                            ),
                          ),
                        ],
                      ),

                      // Location and Type
                      const Row(
                        children: [
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              spacing: 4,
                              children: [
                                Text(
                                  'Location',
                                  style: TextStyle(
                                    color: AppColors.softGreyColor,
                                    fontSize: 14,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                                Text(
                                  'Cutting IM Line 1',
                                  style: TextStyle(
                                    color: AppColors.blackKMK,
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
                                    color: AppColors.softGreyColor,
                                    fontSize: 14,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                                Text(
                                  'Medium',
                                  style: TextStyle(
                                    color: AppColors.blackKMK,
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
                      const Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        spacing: 4,
                        children: [
                          Text(
                            'Case Description',
                            style: TextStyle(
                              color: AppColors.softGreyColor,
                              fontSize: 14,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          Text(
                            'Karyawan merupakan operator mesin Cutting TH IM, Sebelum kejadian operator sedang mengerjakan proses cutting material, saat bersamaan operator akan mengatur cutting dies.  Dikarenakan tidak berkonsetrasi ibu jari tangan kanan terkena cutting dies dan menyebabkan luka sobek/luka dalam.',
                            style: TextStyle(
                              color: AppColors.blackKMK,
                              fontSize: 14,
                              fontWeight: FontWeight.w400,
                            ),
                            maxLines: 6,
                            overflow: TextOverflow.ellipsis,
                          ),
                          Divider(),
                        ],
                      ),

                      // Status
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const Text(
                            'Status',
                            style: TextStyle(
                              color: AppColors.softGreyColor,
                              fontSize: 14,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          Container(
                            width: 78,
                            height: 33,
                            decoration: BoxDecoration(
                              color: AppColors.redKMK,
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: const Center(
                              child: Text(
                                'Closed',
                                style: TextStyle(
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
                      const Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Updates',
                            style: TextStyle(
                              color: AppColors.softGreyColor,
                              fontSize: 14,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          SizedBox(height: 4),
                          Text.rich(
                            TextSpan(
                              children: [
                                TextSpan(
                                  text: '[02/27/2025] - ',
                                  style: TextStyle(
                                    color: AppColors.blackKMK,
                                    fontSize: 14,
                                    fontWeight: FontWeight.w400,
                                  ),
                                ),
                                TextSpan(
                                  text:
                                      'Karyawan dibawa ke klinik menggunakan ambulance dan dilakukan penanganan di IGD Klinik Selalu Cinta. Jari tangan dijahit sebanyak 8 jahitan dan diberikan SDR 1 hari untuk tanggal 28 Februari 2025',
                                  style: TextStyle(
                                    color: AppColors.blackKMK,
                                    fontSize: 14,
                                    fontWeight: FontWeight.w400,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          SizedBox(height: 12),
                          Text.rich(
                            TextSpan(
                              children: [
                                TextSpan(
                                  text: '[02/27/2025] - ',
                                  style: TextStyle(
                                    color: AppColors.blackKMK,
                                    fontSize: 14,
                                    fontWeight: FontWeight.w400,
                                  ),
                                ),
                                TextSpan(
                                  text:
                                      'Melakukan investigasi kecelakaan tim HS dengan Production (Leader, Sec Head) dan team mekanik. Dari hasil pengecekan mesin normal (AM-PM) terisi dan karyawan Ber-SIO. Kecelakaan diakibatkan human error kurang fokus sehingga salah memprediksi gerakan mesin',
                                  style: TextStyle(
                                    color: AppColors.blackKMK,
                                    fontSize: 14,
                                    fontWeight: FontWeight.w400,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          SizedBox(height: 12),
                          Text.rich(
                            TextSpan(
                              children: [
                                TextSpan(
                                  text: '[02/27/2025] - ',
                                  style: TextStyle(
                                    color: AppColors.blackKMK,
                                    fontSize: 14,
                                    fontWeight: FontWeight.w400,
                                  ),
                                ),
                                TextSpan(
                                  text:
                                      'Karyawan datang ke klinik untuk kontrol. Luka sudah membaik dan bisa bekerja. Surat kembali bekerja (RTW) dibuatkan oleh dr OH.',
                                  style: TextStyle(
                                    color: AppColors.blackKMK,
                                    fontSize: 14,
                                    fontWeight: FontWeight.w400,
                                  ),
                                ),
                              ],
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
                decoration: const BoxDecoration(
                  color: Colors.white,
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
