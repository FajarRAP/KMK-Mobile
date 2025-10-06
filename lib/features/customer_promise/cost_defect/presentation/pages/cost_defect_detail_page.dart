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
import '../bloc/cost_defect_bloc.dart';
import '../widgets/building_detail_card_widget.dart';

class CostDefectDetailPage extends StatefulWidget {
  const CostDefectDetailPage({
    super.key,
    required this.orgId,
    required this.type,
  });

  final String orgId;
  final String type;

  @override
  State<CostDefectDetailPage> createState() => _CostDefectDetailPageState();
}

class _CostDefectDetailPageState extends State<CostDefectDetailPage> {
  late final DateFilterBloc _dateFilterBloc;
  late final CostDefectBloc _costDefectBloc;
  late final GetConcpDetails _concpEvent;
  late final GetConcpHfpaPassRate _hfpaEvent;
  late final GetConcpQcDataAccuracy _qcDataEvent;

  @override
  void initState() {
    super.initState();

    _dateFilterBloc = context.read<DateFilterBloc>();
    _costDefectBloc = context.read<CostDefectBloc>();
    _concpEvent = GetConcpDetails(
      orgId: widget.orgId,
      startDate: _dateFilterBloc.startDate.toYmdFormat,
      endDate: _dateFilterBloc.endDate.toYmdFormat,
    );
    _hfpaEvent = GetConcpHfpaPassRate(
      orgId: widget.orgId,
      startDate: _dateFilterBloc.startDate.toYmdFormat,
      endDate: _dateFilterBloc.endDate.toYmdFormat,
    );
    _qcDataEvent = GetConcpQcDataAccuracy(
      orgId: widget.orgId,
      startDate: _dateFilterBloc.startDate.toYmdFormat,
      endDate: _dateFilterBloc.endDate.toYmdFormat,
    );

    if (widget.type == 'concp') {
      _costDefectBloc.add(_concpEvent);
    } else if (widget.type == 'hfpapassrate') {
      _costDefectBloc.add(_hfpaEvent);
    } else if (widget.type == 'qcdataaccuracy') {
      _costDefectBloc.add(_qcDataEvent);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(140),
        child: AppBarWidget(
          title: widget.orgId,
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
          if (state is CostDefectDetailsFailure) {
            if (state.message == 'Token is Expired.') {
              context.goNamed(loginRoute);
            } else {
              showCustomSnackbar(context, state.message);
            }
          }
        },
        builder: (context, state) {
          if (state is CostDefectDetailsLoading) {
            return const Center(
              child: Center(
                child: CircularProgressIndicator.adaptive(),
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
              onRefresh: () async {
                if (widget.type == 'concp') {
                  _costDefectBloc.add(_concpEvent);
                } else if (widget.type == 'hfpapassrate') {
                  _costDefectBloc.add(_hfpaEvent);
                } else if (widget.type == 'qcdataaccuracy') {
                  _costDefectBloc.add(_qcDataEvent);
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

    if (widget.type == 'concp') {
      _costDefectBloc.add(_concpEvent.copyWith(
        startDate: range.startDate!.toYmdFormat,
        endDate: range.endDate!.toYmdFormat,
      ));
    } else if (widget.type == 'hfpapassrate') {
      _costDefectBloc.add(_hfpaEvent.copyWith(
        startDate: range.startDate!.toYmdFormat,
        endDate: range.endDate!.toYmdFormat,
      ));
    } else if (widget.type == 'qcdataaccuracy') {
      _costDefectBloc.add(_qcDataEvent.copyWith(
        startDate: range.startDate!.toYmdFormat,
        endDate: range.endDate!.toYmdFormat,
      ));
    }
  }
}
