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
import '../bloc/cost_defect_bloc.dart';
import '../widgets/building_detail_card_widget.dart';

class CostDefectDetailPage extends StatefulWidget {
  final String orgId;
  final String type;

  const CostDefectDetailPage({
    super.key,
    required this.orgId,
    required this.type,
  });

  @override
  State<CostDefectDetailPage> createState() => _CostDefectDetailPageState();
}

class _CostDefectDetailPageState extends State<CostDefectDetailPage> {
  late final DateFilterBloc _dateFilterBloc;
  late final CostDefectBloc _costDefectBloc;
  late final String _startDate, _endDate;

  @override
  void initState() {
    super.initState();

    _dateFilterBloc = context.read<DateFilterBloc>();
    _costDefectBloc = context.read<CostDefectBloc>();

    _startDate = _dateFilterBloc.state.startDate!.toYmdFormat;
    _endDate = _dateFilterBloc.state.endDate!.toYmdFormat;

    if (widget.type == 'concp') {
      _costDefectBloc.add(GetConcpDetails(
        orgId: widget.orgId,
        startDate: _startDate,
        endDate: _endDate,
      ));
    } else if (widget.type == 'hfpapassrate') {
      _costDefectBloc.add(GetConcpHfpaPassRate(
        orgId: widget.orgId,
        startDate: _startDate,
        endDate: _endDate,
      ));
    } else if (widget.type == 'qcdataaccuracy') {
      _costDefectBloc.add(GetConcpQcDataAccuracy(
        orgId: widget.orgId,
        startDate: _startDate,
        endDate: _endDate,
      ));
    }
  }

  void _onRangePicked(PickerDateRange range) {
    if (range.startDate == null || range.endDate == null) {
      return;
    }

    _dateFilterBloc.add(ChangeDate(
      startDate: range.startDate!,
      endDate: range.endDate!,
    ));

    if (widget.type == 'concp') {
      _costDefectBloc.add(GetConcpDetails(
        orgId: widget.orgId,
        startDate: _startDate,
        endDate: _endDate,
      ));
    } else if (widget.type == 'hfpapassrate') {
      _costDefectBloc.add(GetConcpHfpaPassRate(
        orgId: widget.orgId,
        startDate: _startDate,
        endDate: _endDate,
      ));
    } else if (widget.type == 'qcdataaccuracy') {
      _costDefectBloc.add(GetConcpQcDataAccuracy(
        orgId: widget.orgId,
        startDate: _startDate,
        endDate: _endDate,
      ));
    }
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, result) =>
          context.goNamed('cost-defect'),
      child: Scaffold(
        appBar: PreferredSize(
          preferredSize: const Size.fromHeight(140),
          child: AppBarWidget(
            title: widget.orgId,
            hasSwitch: false,
            hasBackButton: true,
            startDate: _startDate,
            endDate: _endDate,
            onWeeklySubmit: _onRangePicked,
            onMonthlySelectionChanged: _onRangePicked,
            onCustomSubmit: _onRangePicked,
            onBackButtonPressed: () => context.goNamed('cost-of-defect'),
          ),
        ),
        body: BlocConsumer<CostDefectBloc, CostDefectState>(
          listener: (context, state) {
            if (state is CostDefectDetailsFailure) {
              if (state.message == 'Token is Expired.') {
                context.goNamed('login');
              } else {
                showCustomSnackbar(context, state.message);
              }
            }
          },
          builder: (context, state) {
            if (state is CostDefectDetailsLoading) {
              return const Center(
                child: Center(
                  child: CircularProgressIndicator(
                    color: AppColors.primaryPurple,
                  ),
                ),
              );
            } else if (state is CostDefectDetailsFailure) {
              return Center(
                child: Text(state.message),
              );
            } else if (state is CostDefectDetailsLoaded) {
              final buildingKeys = state.buildings.keys.toList();
              final buildingValues = state.buildings.values.toList();
              final threshold = state.threshold;

              return RefreshIndicator(
                color: AppColors.primaryPurple,
                onRefresh: () async {
                  if (widget.type == 'concp') {
                    _costDefectBloc.add(GetConcpDetails(
                      orgId: widget.orgId,
                      startDate: _startDate,
                      endDate: _endDate,
                    ));
                  } else if (widget.type == 'hfpapassrate') {
                    _costDefectBloc.add(GetConcpHfpaPassRate(
                      orgId: widget.orgId,
                      startDate: _startDate,
                      endDate: _endDate,
                    ));
                  } else if (widget.type == 'qcdataaccuracy') {
                    _costDefectBloc.add(GetConcpQcDataAccuracy(
                      orgId: widget.orgId,
                      startDate: _startDate,
                      endDate: _endDate,
                    ));
                  }
                },
                child: LayoutBuilder(
                  builder: (context, constraints) {
                    return SingleChildScrollView(
                      child: ConstrainedBox(
                        constraints:
                            BoxConstraints(minHeight: constraints.maxHeight),
                        child: IntrinsicHeight(
                          child: Column(
                            children: [
                              SizedBox(height: 20.h),
                              ...List.generate(
                                buildingKeys.length,
                                (index) {
                                  final buildingId = buildingKeys[index];
                                  final building = buildingValues[index];

                                  return BuildingDetailCardWidget(
                                    typeName: widget.type,
                                    buildingId: buildingId,
                                    building: building,
                                    threshold: threshold,
                                  );
                                },
                              ),
                              SizedBox(height: 36.h),
                              const Spacer(),
                              const FooterWidget(
                                text: 'KPI Master Plan Footer Information',
                              ),
                            ],
                          ),
                        ),
                      ),
                    );
                  },
                ),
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
