import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:syncfusion_flutter_datepicker/datepicker.dart';

import '../../../../../common/widgets/app_bar_widget.dart';
import '../../../../../common/widgets/footer_widget.dart';
import '../../../../../core/presentation/blocs/date_filter/date_filter_bloc.dart';
import '../../../../common/widgets/data_not_found.dart';
import '../../../../core/error/failure.dart';
import '../../../../core/presentation/widgets/loading_indicator.dart';
import '../../../../core/shared/shared_methods.dart';
import '../bloc/customer_promise_bloc.dart';
import '../helpers/cost_defect_helper.dart';
import '../widgets/building_detail_card_widget.dart';

class CostDefectDetailPage extends StatefulWidget {
  const CostDefectDetailPage({
    super.key,
    required this.organizationId,
    required this.type,
  });

  final String organizationId;
  final String type;

  @override
  State<CostDefectDetailPage> createState() => _CostDefectDetailPageState();
}

class _CostDefectDetailPageState extends State<CostDefectDetailPage> {
  late final DateFilterBloc _dateFilterBloc;
  late final CustomerPromiseBloc _customerPromiseBloc;
  late final FetchCostDefectDetailsEvent _fetchCostDefectDetailsEvent;
  late final FetchCostDefectQcDetectionEvent _fetchCostDefectQcDetectionEvent;
  late final FetchCostDefectQcAccuracyEvent _fetchCostDefectQcAccuracyEvent;

  @override
  void initState() {
    super.initState();

    _dateFilterBloc = context.read<DateFilterBloc>();
    _customerPromiseBloc = context.read<CustomerPromiseBloc>();

    _fetchCostDefectDetailsEvent = FetchCostDefectDetailsEvent(
      organizationId: widget.organizationId,
      startDate: _dateFilterBloc.startDate,
      endDate: _dateFilterBloc.endDate,
    );
    _fetchCostDefectQcDetectionEvent = FetchCostDefectQcDetectionEvent(
      organizationId: widget.organizationId,
      startDate: _dateFilterBloc.startDate,
      endDate: _dateFilterBloc.endDate,
    );
    _fetchCostDefectQcAccuracyEvent = FetchCostDefectQcAccuracyEvent(
      organizationId: widget.organizationId,
      startDate: _dateFilterBloc.startDate,
      endDate: _dateFilterBloc.endDate,
    );

    if (widget.type == 'concp') {
      _customerPromiseBloc.add(_fetchCostDefectDetailsEvent);
    } else if (widget.type == 'hfpapassrate') {
      _customerPromiseBloc.add(_fetchCostDefectQcDetectionEvent);
    } else if (widget.type == 'qcdataaccuracy') {
      _customerPromiseBloc.add(_fetchCostDefectQcAccuracyEvent);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(140),
        child: AppBarWidget(
          title: widget.organizationId,
          hasSwitch: false,
          hasBackButton: true,
          onWeeklySubmit: _onRangePicked,
          onMonthlySelectionChanged: _onRangePicked,
          onCustomSubmit: _onRangePicked,
          onBackButtonPressed: context.pop,
        ),
      ),
      body: BlocConsumer<CustomerPromiseBloc, CustomerPromiseState>(
        listener: (context, state) {
          if (state is FetchCostDefectDetailsFailure) {
            dangerFlushbar(state.failure.message).show(context);
          }
        },
        builder: (context, state) {
          if (state is FetchCostDefectDetailsLoading) {
            return const LoadingIndicator();
          }

          if (state is FetchCostDefectDetailsSuccess) {
            final (costDefectKeys, costDefectValues) =
                extractCostDefectByType(state.costDefects);
            final threshold = state.threshold;

            return RefreshIndicator(
              onRefresh: () async {
                if (widget.type == 'concp') {
                  _customerPromiseBloc
                      .add(_fetchCostDefectDetailsEvent.copyWith(
                    startDate: _dateFilterBloc.startDate,
                    endDate: _dateFilterBloc.endDate,
                  ));
                } else if (widget.type == 'hfpapassrate') {
                  _customerPromiseBloc
                      .add(_fetchCostDefectQcDetectionEvent.copyWith(
                    startDate: _dateFilterBloc.startDate,
                    endDate: _dateFilterBloc.endDate,
                  ));
                } else if (widget.type == 'qcdataaccuracy') {
                  _customerPromiseBloc
                      .add(_fetchCostDefectQcAccuracyEvent.copyWith(
                    startDate: _dateFilterBloc.startDate,
                    endDate: _dateFilterBloc.endDate,
                  ));
                }
              },
              child: CustomScrollView(
                physics: const ClampingScrollPhysics(
                  parent: AlwaysScrollableScrollPhysics(),
                ),
                slivers: [
                  const SliverToBoxAdapter(child: SizedBox(height: 20)),
                  SliverList.builder(
                    itemBuilder: (context, index) {
                      final buildingId = costDefectKeys[index];
                      final building = costDefectValues[index];

                      return BuildingDetailCardWidget(
                        typeName: widget.type,
                        buildingId: buildingId,
                        building: building,
                        threshold: threshold,
                      );
                    },
                    itemCount: costDefectKeys.length,
                  ),
                  const SliverToBoxAdapter(child: SizedBox(height: 36)),
                  const SliverFillRemaining(
                    hasScrollBody: false,
                    child: Align(
                      alignment: Alignment.bottomCenter,
                      child: const FooterWidget(text: '-'),
                    ),
                  ),
                ],
              ),
            );
          }

          if (state is FetchCostDefectDetailsFailure &&
              state.failure is NotFoundFailure) {
            return RefreshIndicator(
              onRefresh: () async {
                if (widget.type == 'concp') {
                  _customerPromiseBloc
                      .add(_fetchCostDefectDetailsEvent.copyWith(
                    startDate: _dateFilterBloc.startDate,
                    endDate: _dateFilterBloc.endDate,
                  ));
                } else if (widget.type == 'hfpapassrate') {
                  _customerPromiseBloc
                      .add(_fetchCostDefectQcDetectionEvent.copyWith(
                    startDate: _dateFilterBloc.startDate,
                    endDate: _dateFilterBloc.endDate,
                  ));
                } else if (widget.type == 'qcdataaccuracy') {
                  _customerPromiseBloc
                      .add(_fetchCostDefectQcAccuracyEvent.copyWith(
                    startDate: _dateFilterBloc.startDate,
                    endDate: _dateFilterBloc.endDate,
                  ));
                }
              },
              child: CustomScrollView(
                physics: const ClampingScrollPhysics(
                  parent: AlwaysScrollableScrollPhysics(),
                ),
                slivers: [
                  SliverToBoxAdapter(
                    child: DataNotFound(
                      title: '${widget.organizationId}',
                      message: 'Data ${widget.organizationId} Not Found',
                    ),
                  ),
                  const SliverFillRemaining(
                    hasScrollBody: false,
                    child: Align(
                      alignment: Alignment.bottomCenter,
                      child: const FooterWidget(text: '-'),
                    ),
                  ),
                ],
              ),
            );
          }

          return const SizedBox();
        },
      ),
    );
  }

  void _onRangePicked(PickerDateRange range) {
    if (range.startDate == null || range.endDate == null) {
      return;
    }

    _dateFilterBloc.add(ChangeDateEvent(
      startDate: range.startDate!,
      endDate: range.endDate!,
    ));

    if (widget.type == 'concp') {
      _customerPromiseBloc.add(_fetchCostDefectDetailsEvent.copyWith(
        startDate: range.startDate,
        endDate: range.endDate,
      ));
    } else if (widget.type == 'hfpapassrate') {
      _customerPromiseBloc.add(_fetchCostDefectQcDetectionEvent.copyWith(
        startDate: range.startDate,
        endDate: range.endDate,
      ));
    } else if (widget.type == 'qcdataaccuracy') {
      _customerPromiseBloc.add(_fetchCostDefectQcAccuracyEvent.copyWith(
        startDate: range.startDate,
        endDate: range.endDate,
      ));
    }
  }
}
