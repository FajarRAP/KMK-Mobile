import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:syncfusion_flutter_datepicker/datepicker.dart';

import '../../../../common/widgets/app_bar_widget.dart';
import '../../../../core/configs/constants/constants.dart';
import '../../../../core/domain/entities/threshold_entity.dart';
import '../../../../core/error/failure.dart';
import '../../../../core/presentation/blocs/date_filter/date_filter_bloc.dart';
import '../../../../core/presentation/widgets/loading_indicator.dart';
import '../../../../core/presentation/widgets/sliver_footer.dart';
import '../../../../core/shared/shared_methods.dart';
import '../../domain/entities/first_time_through_entity.dart';
import '../bloc/customer_promise_bloc.dart';
import '../widgets/first_time_through/L1/first_time_through_organization_card.dart';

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
        ),
      ),
      body: BlocConsumer<CustomerPromiseBloc, CustomerPromiseState>(
        buildWhen: (previous, current) => current is FetchFirstTimeThrough,
        listener: (context, state) {
          if (state is FetchFirstTimeThroughFailure &&
              state.failure is NotFoundFailure) {
            dangerFlushbar(state.failure.message).show(context);
          }
        },
        builder: (context, state) {
          return switch (state) {
            FetchFirstTimeThroughLoading _ => const LoadingIndicator(),
            FetchFirstTimeThroughSuccess(:final datas) =>
              _SuccessWidget(datas: datas),
            FetchFirstTimeThroughFailure(:final failure)
                when failure is NotFoundFailure =>
              const _NotFoundWidget(),
            _ => const SizedBox(),
          };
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

class _SuccessWidget extends StatelessWidget {
  const _SuccessWidget({required this.datas});

  final List<(List<ThresholdEntity>, FirstTimeThroughEntity)> datas;

  @override
  Widget build(BuildContext context) {
    final customerPromiseBloc = context.read<CustomerPromiseBloc>();
    final dateFilterBloc = context.read<DateFilterBloc>();
    final event = FetchFirstTimeThroughEvent(
      startDate: dateFilterBloc.startDate,
      endDate: dateFilterBloc.endDate,
    );

    return RefreshIndicator(
      onRefresh: () async => customerPromiseBloc.add(event.copyWith(
        startDate: dateFilterBloc.startDate,
        endDate: dateFilterBloc.endDate,
      )),
      child: CustomScrollView(
        physics: const ClampingScrollPhysics(
          parent: AlwaysScrollableScrollPhysics(),
        ),
        slivers: [
          SliverPadding(
            padding: const EdgeInsets.symmetric(
              horizontal: 10,
              vertical: 20,
            ),
            sliver: SliverList.separated(
              itemBuilder: (context, index) => FirstTimeThroughOrganizationCard(
                organizationId: Constants.organizationIds[index],
                firstTimeThrough: datas[index].$2,
                thresholds: datas[index].$1,
              ),
              separatorBuilder: (context, index) => const SizedBox(height: 27),
              itemCount: Constants.organizationIds.length,
            ),
          ),
          const SliverFooter(text: 'KPI Master Plan Footer Information'),
        ],
      ),
    );
  }
}

class _NotFoundWidget extends StatelessWidget {
  const _NotFoundWidget();

  @override
  Widget build(BuildContext context) {
    final customerPromiseBloc = context.read<CustomerPromiseBloc>();
    final dateFilterBloc = context.read<DateFilterBloc>();
    final event = FetchFirstTimeThroughEvent(
      startDate: dateFilterBloc.startDate,
      endDate: dateFilterBloc.endDate,
    );

    return RefreshIndicator(
      onRefresh: () async => customerPromiseBloc.add(event.copyWith(
        startDate: dateFilterBloc.startDate,
        endDate: dateFilterBloc.endDate,
      )),
      child: CustomScrollView(
        physics: const ClampingScrollPhysics(
          parent: AlwaysScrollableScrollPhysics(),
        ),
        slivers: [
          SliverPadding(
            padding: const EdgeInsets.symmetric(
              horizontal: 10,
              vertical: 20,
            ),
            sliver: SliverList.separated(
              itemBuilder: (context, index) => FirstTimeThroughOrganizationCard(
                organizationId: Constants.organizationIds[index],
                firstTimeThrough: FirstTimeThroughEntity.empty(
                  Constants.organizationIds[index],
                ),
                thresholds: [ThresholdEntity.empty(), ThresholdEntity.empty()],
              ),
              separatorBuilder: (context, index) => const SizedBox(height: 27),
              itemCount: Constants.organizationIds.length,
            ),
          ),
          const SliverFooter(text: 'KPI Master Plan Footer Information'),
        ],
      ),
    );
  }
}
