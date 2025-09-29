import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:syncfusion_flutter_datepicker/datepicker.dart';

import '../../../../../common/widgets/app_bar_widget.dart';
import '../../../../../common/widgets/footer_widget.dart';
import '../../../../../core/configs/theme/app_colors.dart';
import '../../../../../core/presentation/blocs/date_filter/date_filter_bloc.dart';
import '../../../../../core/shared/shared_methods.dart';
import '../bloc/fotp_bloc.dart';
import '../widgets/fotp_card_widget.dart';

class FotpPage extends StatefulWidget {
  const FotpPage({super.key});

  @override
  State<FotpPage> createState() => _FotpPageState();
}

class _FotpPageState extends State<FotpPage> {
  late final DateFilterBloc _dateFilterBloc;
  late final FotpBloc _fotpBloc;

  @override
  void initState() {
    super.initState();

    _dateFilterBloc = context.read<DateFilterBloc>();
    _fotpBloc = context.read<FotpBloc>();

    _fotpBloc.add(GetFotpByOrg(
      startDate: _dateFilterBloc.state.startDate!.toYmdFormat,
      endDate: _dateFilterBloc.state.endDate!.toYmdFormat,
    ));
  }

  void _onRangePicked(PickerDateRange range) {
    if (range.startDate == null || range.endDate == null) {
      return;
    }

    _dateFilterBloc.add(ChangeDate(
      startDate: range.startDate!,
      endDate: range.endDate!,
    ));

    _fotpBloc
      ..add(GetFotpByOrg(
        startDate: range.startDate!.toYmdFormat,
        endDate: range.endDate!.toYmdFormat,
      ));
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, result) => context.goNamed('dashboard'),
      child: Scaffold(
        appBar: PreferredSize(
          preferredSize: const Size.fromHeight(140),
          child: AppBarWidget(
            title: 'On Time Production',
            hasSwitch: false,
            hasBackButton: true,
            startDate: _dateFilterBloc.state.startDate!.toYmdFormat,
            endDate: _dateFilterBloc.state.endDate!.toYmdFormat,
            onWeeklySubmit: _onRangePicked,
            onMonthlySelectionChanged: _onRangePicked,
            onCustomSubmit: _onRangePicked,
            onBackButtonPressed: () => context.goNamed('dashboard'),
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

              return RefreshIndicator(
                color: AppColors.primaryPurple,
                onRefresh: () async {
                  _fotpBloc.add(GetFotpByOrg(
                    startDate: _dateFilterBloc.state.startDate!.toYmdFormat,
                    endDate: _dateFilterBloc.state.endDate!.toYmdFormat,
                  ));
                },
                child: LayoutBuilder(builder: (context, constraints) {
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
                }),
              );
            } else {
              return const SizedBox.shrink();
            }
          },
        ),
      ),
    );
  }
}
