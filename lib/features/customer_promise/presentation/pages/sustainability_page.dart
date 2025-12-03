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
import '../../domain/entities/sustainability_entity.dart';
import '../bloc/customer_promise_bloc.dart';
import '../widgets/sustainability/L1/sustainability_organization_card.dart';

class SustainabilityPage extends StatefulWidget {
  const SustainabilityPage({super.key});

  @override
  State<SustainabilityPage> createState() => _SustainabilityPageState();
}

class _SustainabilityPageState extends State<SustainabilityPage> {
  late final DateFilterBloc _dateFilterBloc;
  late final CustomerPromiseBloc _customerPromiseBloc;
  late final FetchSustainabilityEvent _event;

  @override
  void initState() {
    super.initState();
    _dateFilterBloc = context.read<DateFilterBloc>();
    _customerPromiseBloc = context.read<CustomerPromiseBloc>();

    _event = FetchSustainabilityEvent(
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
          title: 'Sustainability',
        ),
      ),
      body: BlocConsumer<CustomerPromiseBloc, CustomerPromiseState>(
        buildWhen: (previous, current) => current is FetchSustainability,
        listener: (context, state) {
          if (state is FetchSustainabilityFailure &&
              state.failure is NotFoundFailure) {
            dangerFlushbar(state.failure.message).show(context);
          }
        },
        builder: (context, state) {
          return switch (state) {
            FetchSustainabilityLoading _ => const LoadingIndicator(),
            FetchSustainabilitySuccess(:final datas) =>
              _SuccessWidget(datas: datas),
            FetchSustainabilityFailure(:final failure)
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
      startDate: range.startDate!,
      endDate: range.endDate!,
    ));
  }
}

class _SuccessWidget extends StatelessWidget {
  const _SuccessWidget({required this.datas});

  final List<(List<ThresholdEntity>, SustainabilityEntity)> datas;

  @override
  Widget build(BuildContext context) {
    final customerPromiseBloc = context.read<CustomerPromiseBloc>();
    final dateFilterBloc = context.read<DateFilterBloc>();
    final event = FetchSustainabilityEvent(
      startDate: dateFilterBloc.startDate,
      endDate: dateFilterBloc.endDate,
    );

    return RefreshIndicator(
      onRefresh: () async => customerPromiseBloc.add(event),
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
              itemBuilder: (context, index) => SustainabilityOrganizationCard(
                organizationId: Constants.organizationIds[index],
                sustainability: datas[index].$2,
                thresholds: datas[index].$1,
              ),
              separatorBuilder: (context, index) => const SizedBox(height: 20),
              itemCount: Constants.organizationIds.length,
            ),
          ),
          const SliverFooter(),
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
    final event = FetchSustainabilityEvent(
      startDate: dateFilterBloc.startDate,
      endDate: dateFilterBloc.endDate,
    );
    return RefreshIndicator(
      onRefresh: () async => customerPromiseBloc.add(event),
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
              itemBuilder: (context, index) => SustainabilityOrganizationCard(
                organizationId: Constants.organizationIds[index],
                sustainability: SustainabilityEntity.empty(
                    Constants.organizationIds[index]),
                thresholds: [],
              ),
              separatorBuilder: (context, index) => const SizedBox(height: 20),
              itemCount: Constants.organizationIds.length,
            ),
          ),
          const SliverFooter(),
        ],
      ),
    );
  }
}
