import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:syncfusion_flutter_datepicker/datepicker.dart';

import '../../../../../common/widgets/app_bar_widget.dart';
import '../../../../../common/widgets/footer_widget.dart';
import '../../../../../core/presentation/blocs/date_filter/date_filter_bloc.dart';
import '../../../../core/domain/entities/threshold_entity.dart';
import '../../../../core/error/failure.dart';
import '../../../../core/presentation/widgets/loading_indicator.dart';
import '../../../../core/shared/shared_methods.dart';
import '../../domain/entities/on_time_production_entity.dart';
import '../bloc/customer_promise_bloc.dart';
import '../widgets/on_time_production_organization_widget.dart';

class OnTimeProductionPage extends StatefulWidget {
  const OnTimeProductionPage({super.key});

  @override
  State<OnTimeProductionPage> createState() => _OnTimeProductionPageState();
}

class _OnTimeProductionPageState extends State<OnTimeProductionPage> {
  late final DateFilterBloc _dateFilterBloc;
  late final CustomerPromiseBloc _customerPromiseBloc;
  late final FetchOnTimeProductionEvent _fetchOnTimeProductionEvent;

  @override
  void initState() {
    super.initState();

    _dateFilterBloc = context.read<DateFilterBloc>();
    _customerPromiseBloc = context.read<CustomerPromiseBloc>();

    _fetchOnTimeProductionEvent = FetchOnTimeProductionEvent(
      startDate: _dateFilterBloc.startDate,
      endDate: _dateFilterBloc.endDate,
    );

    _customerPromiseBloc.add(_fetchOnTimeProductionEvent);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(140),
        child: AppBarWidget(
          title: 'On Time Production',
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
          if (state is FetchOnTimeProductionFailure) {
            dangerFlushbar(state.failure.message).show(context);
          }
        },
        builder: (context, state) {
          if (state is FetchOnTimeProductionLoading) {
            return const LoadingIndicator();
          }

          if (state is FetchOnTimeProductionSuccess) {
            final k1OnTimeProduction = state.allOnTimeProductions['K1'];
            final k1OnTimeProductionThreshold = state.allThresholds['K1'];
            final k6OntimeProduction = state.allOnTimeProductions['K6'];
            final k6OnTimeProductionThreshold = state.allThresholds['K6'];

            return RefreshIndicator(
              onRefresh: () async {
                _customerPromiseBloc.add(_fetchOnTimeProductionEvent.copyWith(
                  startDate: _dateFilterBloc.startDate,
                  endDate: _dateFilterBloc.endDate,
                ));
              },
              child: LayoutBuilder(builder: (context, constraints) {
                return SingleChildScrollView(
                  physics: const ClampingScrollPhysics(
                      parent: AlwaysScrollableScrollPhysics(),
                    ),
                  child: ConstrainedBox(
                    constraints: BoxConstraints(
                      minHeight: constraints.maxHeight,
                    ),
                    child: IntrinsicHeight(
                      child: Column(
                        children: [
                          SizedBox(height: 10.h),
                          OnTimeProductionOrganizationWidget(
                            organizationId: 'K1',
                            fotp: k1OnTimeProduction?[0] ??
                                OnTimeProductionEntity.empty(),
                            fotpThreshold: k1OnTimeProductionThreshold ??
                                ThresholdEntity.empty(),
                            overtime: k1OnTimeProduction?[1] ??
                                OnTimeProductionEntity.empty(),
                          ),
                          OnTimeProductionOrganizationWidget(
                            organizationId: 'K6',
                            fotp: k6OntimeProduction?[0] ??
                                OnTimeProductionEntity.empty(),
                            fotpThreshold: k6OnTimeProductionThreshold ??
                                ThresholdEntity.empty(),
                            overtime: k6OntimeProduction?[1] ??
                                OnTimeProductionEntity.empty(),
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
          }

          if (state is FetchOnTimeProductionFailure &&
              state.failure is NotFoundFailure) {
            final emptyOnTimeProduction = OnTimeProductionEntity.empty();
            final emptyThreshold = ThresholdEntity.empty();

            return RefreshIndicator(
              onRefresh: () async {
                _customerPromiseBloc.add(_fetchOnTimeProductionEvent.copyWith(
                  startDate: _dateFilterBloc.startDate,
                  endDate: _dateFilterBloc.endDate,
                ));
              },
              child: LayoutBuilder(builder: (context, constraints) {
                return SingleChildScrollView(
                  physics: const ClampingScrollPhysics(
                      parent: AlwaysScrollableScrollPhysics(),
                    ),
                  child: ConstrainedBox(
                    constraints: BoxConstraints(
                      minHeight: constraints.maxHeight,
                    ),
                    child: IntrinsicHeight(
                      child: Column(
                        children: [
                          SizedBox(height: 10.h),
                          OnTimeProductionOrganizationWidget(
                            organizationId: 'K1',
                            fotp: emptyOnTimeProduction,
                            fotpThreshold: emptyThreshold,
                            overtime: emptyOnTimeProduction,
                          ),
                          OnTimeProductionOrganizationWidget(
                            organizationId: 'K6',
                            fotp: emptyOnTimeProduction,
                            fotpThreshold: emptyThreshold,
                            overtime: emptyOnTimeProduction,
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
          }

          return const SizedBox.shrink();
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

    _customerPromiseBloc.add(_fetchOnTimeProductionEvent.copyWith(
      startDate: range.startDate,
      endDate: range.endDate,
    ));
  }
}
