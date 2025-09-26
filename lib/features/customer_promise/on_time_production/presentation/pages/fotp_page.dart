import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

import '../../../../../common/widgets/app_bar_widget.dart';
import '../../../../../common/widgets/footer_widget.dart';
import '../../../../../core/configs/theme/app_colors.dart';
import '../../../../../core/shared/shared_methods.dart';
import '../bloc/fotp_bloc.dart';
import '../widgets/fotp_card_widget.dart';

class FotpPage extends StatelessWidget {
  const FotpPage({
    super.key,
    required this.startDate,
    required this.endDate,
  });

  final String startDate;
  final String endDate;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(140),
        child: AppBarWidget(
          title: 'On Time Production',
          hasSwitch: false,
          hasBackButton: true,
          startDate: startDate,
          endDate: endDate,
          onBackButtonPressed: () => context.pop(context),
        ),
      ),
      body: BlocConsumer<FotpBloc, FotpState>(
        listener: (context, state) {
          if (state is FotpError) {
            if (state.message == 'Token is Expired.') {
              context.goNamed('login');
            } else {
              showCustomSnackbar(context, state.message);
            }
          }
        },
        builder: (context, state) {
          if (state is FotpLoading) {
            return const Center(
              child: Center(
                child: CircularProgressIndicator(
                  color: AppColors.primaryPurple,
                ),
              ),
            );
          } else if (state is FotpLoaded) {
            final k1FotpsData = state.k1FotpsData;
            final k1FotpThresholds = state.k1ThresholdsData;
            final k6FotpsData = state.k6FotpsData;
            final k6FotpThresholds = state.k6ThresholdsData;

            return LayoutBuilder(builder: (context, constraints) {
              return SingleChildScrollView(
                child: ConstrainedBox(
                  constraints: BoxConstraints(
                    minHeight: constraints.maxHeight,
                  ),
                  child: IntrinsicHeight(
                    child: Column(
                      children: [
                        SizedBox(height: 10.h),
                        FotpCardWidget(
                          orgId: 'K1',
                          fotpsData: k1FotpsData,
                          fotpThresholds: k1FotpThresholds,
                        ),
                        FotpCardWidget(
                          orgId: 'K6',
                          fotpsData: k6FotpsData,
                          fotpThresholds: k6FotpThresholds,
                        ),
                        SizedBox(height: 16.h),
                        const Spacer(),
                        const FooterWidget(text: '-'),
                      ],
                    ),
                  ),
                ),
              );
            });
          } else {
            return const SizedBox.shrink();
          }
        },
      ),
    );
  }
}
