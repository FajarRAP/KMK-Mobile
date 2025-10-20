import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:syncfusion_flutter_datepicker/datepicker.dart';

import '../../../../common/widgets/app_bar_widget.dart';
import '../../../../common/widgets/footer_widget.dart';
import '../../../../core/error/failure.dart';
import '../../../../core/presentation/blocs/date_filter/date_filter_bloc.dart';
import '../../domain/entities/first_time_through_entity.dart';
import '../bloc/customer_promise_bloc.dart';
import '../widgets/first_time_through_organization_card.dart';

class FirstTimeThroughPage extends StatefulWidget {
  const FirstTimeThroughPage({super.key});

  @override
  State<FirstTimeThroughPage> createState() => _FirstTimeThroughPageState();
}

class _FirstTimeThroughPageState extends State<FirstTimeThroughPage> {
  late final CustomerPromiseBloc _customerPromiseBloc;
  late final DateFilterBloc _dateFilterBloc;
  late final FetchFirstTimeThroughEvent _event;

  @override
  void initState() {
    super.initState();
    _customerPromiseBloc = context.read<CustomerPromiseBloc>();
    _dateFilterBloc = context.read<DateFilterBloc>();
    _event = FetchFirstTimeThroughEvent(
      startDate: _dateFilterBloc.startDate,
      endDate: _dateFilterBloc.endDate,
    );
    _customerPromiseBloc.add(_event);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(140),
        child: AppBarWidget(
          onBackButtonPressed: context.pop,
          onWeeklySubmit: _onRangePicked,
          onMonthlySelectionChanged: _onRangePicked,
          onCustomSubmit: _onRangePicked,
          title: 'First Time Through',
          hasSwitch: false,
          hasBackButton: true,
        ),
      ),
      body: BlocBuilder<CustomerPromiseBloc, CustomerPromiseState>(
        bloc: _customerPromiseBloc,
        buildWhen: (previous, current) => current is FetchFirstTimeThrough,
        builder: (context, state) {
          if (state is FetchFirstTimeThroughLoading) {
            return const Center(
              child: CircularProgressIndicator.adaptive(),
            );
          }

          if (state is FetchFirstTimeThroughLoaded) {
            return RefreshIndicator(
              onRefresh: () async => _customerPromiseBloc
                ..add(_event.copyWith(
                  startDate: _dateFilterBloc.startDate,
                  endDate: _dateFilterBloc.endDate,
                )),
              child: CustomScrollView(
                slivers: [
                  SliverPadding(
                    padding: const EdgeInsets.symmetric(vertical: 20),
                    sliver: SliverList.list(
                      children: [
                        FirstTimeThroughOrganizationCard(
                          organizationId: 'K1',
                          firstTimeThrough: state.k1Datas.$1,
                          thresholds: state.k1Datas.$2,
                        ),
                        SizedBox(height: 27.h),
                        FirstTimeThroughOrganizationCard(
                          organizationId: 'K6',
                          firstTimeThrough: state.k6Datas.$1,
                          thresholds: state.k6Datas.$2,
                        ),
                      ],
                    ),
                  ),
                  const SliverFillRemaining(
                    hasScrollBody: false,
                    child: Align(
                      alignment: Alignment.bottomCenter,
                      child: FooterWidget(
                        text: 'KPI Master Plan Footer Information',
                      ),
                    ),
                  )
                ],
              ),
            );
          }

          if (state is FetchFirstTimeThroughError &&
              state.failure is NotFoundFailure) {
            final k1Datas = FirstTimeThroughEntity.empty('K1');
            final k6Datas = FirstTimeThroughEntity.empty('K6');

            return RefreshIndicator(
              onRefresh: () async => _customerPromiseBloc..add(_event),
              child: CustomScrollView(
                slivers: [
                  SliverPadding(
                    padding: const EdgeInsets.symmetric(vertical: 20),
                    sliver: SliverList.list(
                      children: [
                        FirstTimeThroughOrganizationCard(
                          organizationId: 'K1',
                          firstTimeThrough: k1Datas,
                          thresholds: [],
                        ),
                        SizedBox(height: 27.h),
                        FirstTimeThroughOrganizationCard(
                          organizationId: 'K6',
                          firstTimeThrough: k6Datas,
                          thresholds: [],
                        ),
                      ],
                    ),
                  ),
                  const SliverFillRemaining(
                    hasScrollBody: false,
                    child: Align(
                      alignment: Alignment.bottomCenter,
                      child: FooterWidget(
                        text: 'KPI Master Plan Footer Information',
                      ),
                    ),
                  )
                ],
              ),
            );
          }

          if (state is FetchFirstTimeThroughError) {
            return Center(
              child: Text(state.failure.message),
            );
          }

          return const SizedBox();
        },
      ),
    );
  }

  void _onRangePicked(PickerDateRange range) {
    if (range.startDate == null || range.endDate == null) return;

    _dateFilterBloc.add(ChangeDateEvent(
      startDate: range.startDate!,
      endDate: range.endDate!,
    ));

    _customerPromiseBloc.add(_event.copyWith(
      startDate: range.startDate,
      endDate: range.endDate,
    ));
  }
}
