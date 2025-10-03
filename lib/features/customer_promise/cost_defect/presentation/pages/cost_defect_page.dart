import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:syncfusion_flutter_datepicker/datepicker.dart';

import '../../../../../common/widgets/app_bar_widget.dart';
import '../../../../../common/widgets/footer_widget.dart';
import '../../../../../core/configs/router/app_router.dart';
import '../../../../../core/presentation/blocs/date_filter/date_filter_bloc.dart';
import '../../../../../core/shared/shared_methods.dart';
import '../../domain/entities/concp_by_org/concp_by_org_entity.dart';
import '../bloc/cost_defect_bloc.dart';
import '../widgets/type_card_widget.dart';

class CostDefectPage extends StatefulWidget {
  const CostDefectPage({super.key});

  @override
  State<CostDefectPage> createState() => _CostDefectPageState();
}

class _CostDefectPageState extends State<CostDefectPage> {
  late final DateFilterBloc _dateFilterBloc;
  late final CostDefectBloc _costDefectBloc;
  late final GetConcpByOrg _event;

  @override
  void initState() {
    super.initState();

    _dateFilterBloc = context.read<DateFilterBloc>();
    _costDefectBloc = context.read<CostDefectBloc>();
    _event = GetConcpByOrg(
      startDate: _dateFilterBloc.startDate.toYmdFormat,
      endDate: _dateFilterBloc.endDate.toYmdFormat,
    );

    _costDefectBloc.add(_event);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(140),
        child: AppBarWidget(
          title: 'Cost of Defect',
          hasSwitch: false,
          hasBackButton: true,
          onWeeklySubmit: _onRangePicked,
          onMonthlySelectionChanged: _onRangePicked,
          onCustomSubmit: _onRangePicked,
          onBackButtonPressed: context.pop,
        ),
      ),
      body: BlocConsumer<CostDefectBloc, CostDefectState>(
        listener: (context, state) {
          if (state is CostDefectByOrgFailure) {
            if (state.message == 'Token is Expired.') {
              context.goNamed(loginRoute);
            } else {
              showCustomSnackbar(context, state.message);
            }
          }
        },
        builder: (context, state) {
          return LayoutBuilder(
            builder: (context, constraints) {
              if (state is CostDefectByOrgLoading) {
                return const Center(
                  child: Center(
                    child: CircularProgressIndicator.adaptive(),
                  ),
                );
              } else if (state is CostDefectByOrgFailure) {
                return Center(
                  child: Text(state.message),
                );
              } else if (state is CostDefectByOrgLoaded) {
                final k1ConcpOrg = state.k1ConcpOrg;
                final k1ConcpColor = state.k1ConcpColor;
                final k1HfpaPassRateColor = state.k1HfpaPassRateColor;
                final k1QcDataAccuracyColor = state.k1QcDataAccuracyColor;
                final k6ConcpOrg = state.k6ConcpOrg;
                final k6ConcpColor = state.k6ConcpColor;
                final k6HfpaPassRateColor = state.k6HfpaPassRateColor;
                final k6QcDataAccuracyColor = state.k6QcDataAccuracyColor;

                return RefreshIndicator(
                  onRefresh: () async {
                    _costDefectBloc.add(_event);
                  },
                  child: SingleChildScrollView(
                    child: ConstrainedBox(
                      constraints:
                          BoxConstraints(minHeight: constraints.maxHeight),
                      child: IntrinsicHeight(
                        child: Column(
                          children: [
                            SizedBox(height: 20.h),
                            _buildOrgCard(
                              'K1',
                              k1ConcpOrg,
                              k1ConcpColor,
                              k1HfpaPassRateColor,
                              k1QcDataAccuracyColor,
                            ),
                            SizedBox(height: 20.h),
                            _buildOrgCard(
                              'K6',
                              k6ConcpOrg,
                              k6ConcpColor,
                              k6HfpaPassRateColor,
                              k6QcDataAccuracyColor,
                            ),
                            SizedBox(height: 36.h),
                            const Spacer(),
                            const FooterWidget(text: '-'),
                          ],
                        ),
                      ),
                    ),
                  ),
                );
              } else {
                return const SizedBox.shrink();
              }
            },
          );
        },
      ),
    );
  }

  Column _buildOrgCard(
    String orgId,
    List<ConcpByOrgEntity> concpOrg,
    Color concpColor,
    Color hfpaPassRateColor,
    Color qcDataAccuracyColor,
  ) {
    final colors = [concpColor, hfpaPassRateColor, qcDataAccuracyColor];

    return Column(
      children: List.generate(
        concpOrg.length,
        (index) {
          return TypeCardWidget(
            index: index,
            orgId: orgId,
            concpOrg: concpOrg[index],
            color: colors[index],
          );
        },
      ),
    );
  }

  void _onRangePicked(PickerDateRange range) {
    if (range.startDate == null || range.endDate == null) {
      return;
    }

    _dateFilterBloc.add(ChangeDate(
      startDate: range.startDate!,
      endDate: range.endDate!,
    ));

    _costDefectBloc.add(_event.copyWith(
      startDate: range.startDate!.toYmdFormat,
      endDate: range.endDate!.toYmdFormat,
    ));
  }
}
