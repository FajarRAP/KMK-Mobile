import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:syncfusion_flutter_datepicker/datepicker.dart';

import '../../../../../common/widgets/app_bar_widget.dart';
import '../../../../../common/widgets/footer_widget.dart';
import '../../../../../core/presentation/blocs/date_filter/date_filter_bloc.dart';
import '../../../../../core/shared/shared_methods.dart';
import '../../../../common/widgets/data_not_found.dart';
import '../../../../core/domain/entities/threshold_entity.dart';
import '../../domain/entities/cost_defect_organization_entity.dart';
import '../bloc/customer_promise_bloc.dart';
import '../widgets/type_card_widget.dart';

class CostDefectPage extends StatefulWidget {
  const CostDefectPage({super.key});

  @override
  State<CostDefectPage> createState() => _CostDefectPageState();
}

class _CostDefectPageState extends State<CostDefectPage> {
  late final DateFilterBloc _dateFilterBloc;
  late final CustomerPromiseBloc _customerPromiseBloc;
  late final FetchCostDefectByOrganizationEvent
      _fetchCostDefectByOrganizationEvent;

  @override
  void initState() {
    super.initState();

    _dateFilterBloc = context.read<DateFilterBloc>();
    _customerPromiseBloc = context.read<CustomerPromiseBloc>();

    _fetchCostDefectByOrganizationEvent = FetchCostDefectByOrganizationEvent(
      startDate: _dateFilterBloc.startDate,
      endDate: _dateFilterBloc.endDate,
    );

    _customerPromiseBloc.add(_fetchCostDefectByOrganizationEvent);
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
      body: BlocConsumer<CustomerPromiseBloc, CustomerPromiseState>(
        listener: (context, state) {
          if (state is FetchCostDefectByOrganizationFailure) {
            log('erroraw: ${state.failure.message}');
            dangerFlushbar(state.failure.message).show(context);
          }
        },
        builder: (context, state) {
          return LayoutBuilder(
            builder: (context, constraints) {
              if (state is FetchCostDefectByOrganizationLoading) {
                return const Center(
                  child: Center(
                    child: CircularProgressIndicator.adaptive(),
                  ),
                );
              } else if (state is FetchCostDefectByOrganizationFailure) {
                return RefreshIndicator(
                  onRefresh: () async => _customerPromiseBloc
                      .add(_fetchCostDefectByOrganizationEvent.copyWith(
                    startDate: _dateFilterBloc.startDate,
                    endDate: _dateFilterBloc.endDate,
                  )),
                  child: CustomScrollView(
                    slivers: [
                      SliverToBoxAdapter(
                        child: DataNotFound(
                          title: 'K1',
                          message: state.failure.message,
                        ),
                      ),
                      const SliverFillRemaining(
                        hasScrollBody: false,
                        child: Align(
                          alignment: Alignment.bottomCenter,
                          child: FooterWidget(text: '-'),
                        ),
                      ),
                    ],
                  ),
                );
              } else if (state is FetchCostDefectByOrganizationSuccess) {
                final k1CostDefects = state.allCostDefects['K1'];
                final k6CostDefects = state.allCostDefects['K6'];
                final k1CostDefectThresholds = state.allThresholds['K1'];
                final k6CostDefectThresholds = state.allThresholds['K6'];

                return RefreshIndicator(
                  onRefresh: () async {
                    _customerPromiseBloc
                        .add(_fetchCostDefectByOrganizationEvent.copyWith(
                      startDate: _dateFilterBloc.startDate,
                      endDate: _dateFilterBloc.endDate,
                    ));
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
                              k1CostDefects!,
                              k1CostDefectThresholds!,
                            ),
                            SizedBox(height: 20.h),
                            _buildOrgCard(
                              'K6',
                              k6CostDefects!,
                              k6CostDefectThresholds!,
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
    String organizationId,
    List<CostDefectOrganizationEntity> costDefects,
    List<ThresholdEntity> costDefectThresholds,
  ) {
    return Column(
      children: List.generate(
        costDefects.length,
        (index) {
          return TypeCardWidget(
            index: index,
            organizationId: organizationId,
            costDefect: costDefects[index],
            threshold: costDefectThresholds[index],
          );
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

    _customerPromiseBloc.add(_fetchCostDefectByOrganizationEvent.copyWith(
      startDate: range.startDate,
      endDate: range.endDate,
    ));
  }
}
