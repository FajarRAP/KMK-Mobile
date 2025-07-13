import 'package:flutter/material.dart';
import 'package:kmk/core/configs/theme/app_colors.dart';

class AuditCompliaceWidget extends StatelessWidget {
  const AuditCompliaceWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(color: AppColors.borderColor, width: 0.7),
        borderRadius: const BorderRadius.all(Radius.circular(10)),
        boxShadow: [
          BoxShadow(
            offset: const Offset(0, 4),
            blurRadius: 50,
            color: Colors.black.withValues(alpha: 0.07),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Container(
            decoration: const BoxDecoration(
              border: Border(
                bottom: BorderSide(color: AppColors.borderColor, width: 0.5),
              ),
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(10),
                topRight: Radius.circular(10),
              ),
            ),
            child: const Padding(
              padding: EdgeInsets.symmetric(horizontal: 10, vertical: 4),
              child: Text(
                'Audit Compliance',
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  letterSpacing: -0.02,
                ),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(25, 10, 20, 10),
            child: Column(
              spacing: 12.5,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text(
                      'PROPER',
                      style: TextStyle(
                        fontSize: 14,
                        color: AppColors.blackKMK,
                        fontWeight: FontWeight.w500,
                        letterSpacing: -0.02,
                      ),
                    ),
                    Container(
                      width: 115,
                      height: 33,
                      decoration: const BoxDecoration(
                        color: AppColors.redKMK,
                        borderRadius: BorderRadius.all(Radius.circular(20)),
                      ),
                      child: const Center(
                        child: Text(
                          'Not Comply',
                          style: TextStyle(
                            fontSize: 14,
                            color: Colors.white,
                            fontWeight: FontWeight.w600,
                            letterSpacing: -0.02,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text(
                      'FEM',
                      style: TextStyle(
                        fontSize: 14,
                        color: AppColors.blackKMK,
                        fontWeight: FontWeight.w500,
                        letterSpacing: -0.02,
                      ),
                    ),
                    Container(
                      width: 115,
                      height: 33,
                      decoration: const BoxDecoration(
                        color: AppColors.greenKMK,
                        borderRadius: BorderRadius.all(Radius.circular(20)),
                      ),
                      child: const Center(
                        child: Text(
                          'Comply',
                          style: TextStyle(
                            fontSize: 14,
                            color: Colors.white,
                            fontWeight: FontWeight.w600,
                            letterSpacing: -0.02,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text(
                      'SLCP',
                      style: TextStyle(
                        fontSize: 14,
                        color: AppColors.blackKMK,
                        fontWeight: FontWeight.w500,
                        letterSpacing: -0.02,
                      ),
                    ),
                    Container(
                      width: 115,
                      height: 33,
                      decoration: const BoxDecoration(
                        color: AppColors.greenKMK,
                        borderRadius: BorderRadius.all(Radius.circular(20)),
                      ),
                      child: const Center(
                        child: Text(
                          'Comply',
                          style: TextStyle(
                            fontSize: 14,
                            color: Colors.white,
                            fontWeight: FontWeight.w600,
                            letterSpacing: -0.02,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text(
                      'ZDMC',
                      style: TextStyle(
                        fontSize: 14,
                        color: AppColors.blackKMK,
                        fontWeight: FontWeight.w500,
                        letterSpacing: -0.02,
                      ),
                    ),
                    Container(
                      width: 115,
                      height: 33,
                      decoration: const BoxDecoration(
                        color: AppColors.greenKMK,
                        borderRadius: BorderRadius.all(Radius.circular(20)),
                      ),
                      child: const Center(
                        child: Text(
                          'Comply',
                          style: TextStyle(
                            fontSize: 14,
                            color: Colors.white,
                            fontWeight: FontWeight.w600,
                            letterSpacing: -0.02,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text(
                      'ISO',
                      style: TextStyle(
                        fontSize: 14,
                        color: AppColors.blackKMK,
                        fontWeight: FontWeight.w500,
                        letterSpacing: -0.02,
                      ),
                    ),
                    Container(
                      width: 115,
                      height: 33,
                      decoration: const BoxDecoration(
                        color: AppColors.greenKMK,
                        borderRadius: BorderRadius.all(Radius.circular(20)),
                      ),
                      child: const Center(
                        child: Text(
                          'Comply',
                          style: TextStyle(
                            fontSize: 14,
                            color: Colors.white,
                            fontWeight: FontWeight.w600,
                            letterSpacing: -0.02,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text(
                      'SMK3',
                      style: TextStyle(
                        fontSize: 14,
                        color: AppColors.blackKMK,
                        fontWeight: FontWeight.w500,
                        letterSpacing: -0.02,
                      ),
                    ),
                    Container(
                      width: 115,
                      height: 33,
                      decoration: const BoxDecoration(
                        color: AppColors.greenKMK,
                        borderRadius: BorderRadius.all(Radius.circular(20)),
                      ),
                      child: const Center(
                        child: Text(
                          'Comply',
                          style: TextStyle(
                            fontSize: 14,
                            color: Colors.white,
                            fontWeight: FontWeight.w600,
                            letterSpacing: -0.02,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text(
                      'COSMA',
                      style: TextStyle(
                        fontSize: 14,
                        color: AppColors.blackKMK,
                        fontWeight: FontWeight.w500,
                        letterSpacing: -0.02,
                      ),
                    ),
                    Container(
                      width: 115,
                      height: 33,
                      decoration: const BoxDecoration(
                        color: AppColors.greenKMK,
                        borderRadius: BorderRadius.all(Radius.circular(20)),
                      ),
                      child: const Center(
                        child: Text(
                          'Comply',
                          style: TextStyle(
                            fontSize: 14,
                            color: Colors.white,
                            fontWeight: FontWeight.w600,
                            letterSpacing: -0.02,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
