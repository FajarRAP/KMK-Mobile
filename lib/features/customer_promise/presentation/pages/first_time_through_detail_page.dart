import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:syncfusion_flutter_datepicker/datepicker.dart';

import '../../../../common/widgets/app_bar_widget.dart';
import '../../../../common/widgets/data_not_found.dart';
import '../../../../core/domain/entities/threshold_entity.dart';
import '../../../../core/error/failure.dart';
import '../../../../core/presentation/blocs/date_filter/date_filter_bloc.dart';
import '../../../../core/presentation/widgets/loading_indicator.dart';
import '../../../../core/presentation/widgets/sliver_footer.dart';
import '../../../../core/shared/shared_methods.dart';
import '../../domain/entities/first_time_through_category_entity.dart';
import '../bloc/customer_promise_bloc.dart';
import '../widgets/first_time_through/L2/first_time_through_detail_card_item.dart';

class FirstTimeThroughDetailPage extends StatefulWidget {
  const FirstTimeThroughDetailPage({
    super.key,
    required this.organizationId,
    required this.category,
    required this.dataType,
    required this.title,
  });

  final String organizationId;
  final String category;
  final String dataType;
  final String title;

  @override
  State<FirstTimeThroughDetailPage> createState() =>
      _FirstTimeThroughDetailPageState();
}

class _FirstTimeThroughDetailPageState
    extends State<FirstTimeThroughDetailPage> {
  late final DateFilterBloc _dateFilterBloc;
  late final CustomerPromiseBloc _customerPromiseBloc;
  late final FetchFirstTimeThroughCategoryEvent _event;

  @override
  void initState() {
    super.initState();
    _dateFilterBloc = context.read<DateFilterBloc>();
    _customerPromiseBloc = context.read<CustomerPromiseBloc>();

    _event = FetchFirstTimeThroughCategoryEvent(
        organizationId: widget.organizationId,
        category: widget.category,
        dataType: widget.dataType,
        startDate: _dateFilterBloc.startDate,
        endDate: _dateFilterBloc.endDate);

    _customerPromiseBloc.add(_event);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(140),
        child: AppBarWidget(
          onBackButtonPressed: context.pop,
          onWeeklySubmit: onRangePicked,
          onMonthlySelectionChanged: onRangePicked,
          onCustomSubmit: onRangePicked,
          title: 'Detail Information',
        ),
      ),
      body: BlocConsumer<CustomerPromiseBloc, CustomerPromiseState>(
        buildWhen: (previous, current) =>
            current is FetchFirstTimeThroughCategory,
        listener: (context, state) {
          if (state is FetchFirstTimeThroughCategoryFailure &&
              state.failure is NotFoundFailure) {
            dangerFlushbar(state.failure.message).show(context);
          }
        },
        builder: (context, state) {
          return switch (state) {
            FetchFirstTimeThroughCategoryLoading _ => const LoadingIndicator(),
            FetchFirstTimeThroughCategorySuccess(:final data) => _SuccessWidget(
                organizationId: widget.organizationId,
                category: widget.category,
                dataType: widget.dataType,
                title: widget.title,
                data: data,
              ),
            FetchFirstTimeThroughCategoryFailure(:final failure)
                when failure is NotFoundFailure =>
              _NotFoundWidget(
                organizationId: widget.organizationId,
                category: widget.category,
                dataType: widget.dataType,
                message: state.failure.message,
              ),
            _ => const SizedBox(),
          };
        },
      ),
    );
  }

  void onRangePicked(PickerDateRange range) {
    if (range.startDate == null || range.endDate == null) {
      return;
    }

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
  const _SuccessWidget({
    required this.organizationId,
    required this.category,
    required this.dataType,
    required this.title,
    required this.data,
  });

  final String organizationId;
  final String category;
  final String dataType;
  final String title;
  final (ThresholdEntity, List<FirstTimeThroughCategoryEntity>) data;

  @override
  Widget build(BuildContext context) {
    final customerPromiseBloc = context.read<CustomerPromiseBloc>();
    final dateFilterBloc = context.read<DateFilterBloc>();
    final event = FetchFirstTimeThroughCategoryEvent(
      organizationId: organizationId,
      category: category,
      dataType: dataType,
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
              itemBuilder: (context, index) =>
                  FirstTimeThroughDetailCardItemWidget(
                title: title,
                dataType: dataType,
                firstTimeThroughCategory: data.$2[index],
                threshold: data.$1,
              ),
              separatorBuilder: (context, index) => const SizedBox(height: 15),
              itemCount: data.$2.length,
            ),
          ),
          const SliverFooter(),
        ],
      ),
    );
  }
}

class _NotFoundWidget extends StatelessWidget {
  const _NotFoundWidget({
    required this.organizationId,
    required this.category,
    required this.dataType,
    required this.message,
  });

  final String organizationId;
  final String category;
  final String dataType;
  final String message;

  @override
  Widget build(BuildContext context) {
    final customerPromiseBloc = context.read<CustomerPromiseBloc>();
    final dateFilterBloc = context.read<DateFilterBloc>();
    final event = FetchFirstTimeThroughCategoryEvent(
      organizationId: organizationId,
      category: category,
      dataType: dataType,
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
          SliverToBoxAdapter(
            child: DataNotFound(
              title: '${organizationId} - ${dataType}',
              message: message,
            ),
          ),
          const SliverFooter(),
        ],
      ),
    );
  }
}
