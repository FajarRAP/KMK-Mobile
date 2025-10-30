import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:syncfusion_flutter_datepicker/datepicker.dart';

import '../../../../common/widgets/app_bar_widget.dart';
import '../../../../common/widgets/data_not_found.dart';
import '../../../../common/widgets/footer_widget.dart';
import '../../../../core/error/failure.dart';
import '../../../../core/presentation/blocs/date_filter/date_filter_bloc.dart';
import '../../../../core/shared/shared_methods.dart';
import '../bloc/customer_promise_bloc.dart';
import '../widgets/first_time_through/L2/first_time_through_detail_card_item_widget.dart';

class FirstTimeThroughDetailPage extends StatefulWidget {
  const FirstTimeThroughDetailPage({
    super.key,
    required this.organizationId,
    required this.category,
    required this.dataType,
  });

  final String organizationId;
  final String category;
  final String dataType;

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
          hasSwitch: false,
          hasBackButton: true,
        ),
      ),
      body: BlocConsumer<CustomerPromiseBloc, CustomerPromiseState>(
        bloc: _customerPromiseBloc,
        buildWhen: (previous, current) =>
            current is FetchFirstTimeThroughCategory,
        listener: (context, state) {
          if (state is FetchFirstTimeThroughCategoryError &&
              state.failure is NotFoundFailure) {
            dangerFlushbar(state.failure.message).show(context);
          }
        },
        builder: (context, state) {
          if (state is FetchFirstTimeThroughCategoryLoading) {
            return const Center(
              child: CircularProgressIndicator.adaptive(),
            );
          }

          if (state is FetchFirstTimeThroughCategoryLoaded) {
            return RefreshIndicator(
              onRefresh: () async => _customerPromiseBloc.add(_event.copyWith(
                startDate: _dateFilterBloc.startDate,
                endDate: _dateFilterBloc.endDate,
              )),
              child: CustomScrollView(
                slivers: [
                  SliverPadding(
                    padding: const EdgeInsets.all(16),
                    sliver: SliverList.separated(
                      itemBuilder: (context, index) =>
                          FirstTimeThroughDetailCardItemWidget(
                        firstTimeThroughCategory: state.categories[index],
                        thresholds: state.thresholds,
                      ),
                      separatorBuilder: (context, index) =>
                          const SizedBox(height: 15),
                      itemCount: state.categories.length,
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
          }

          if (state is FetchFirstTimeThroughCategoryError &&
              state.failure is NotFoundFailure) {
            return RefreshIndicator(
              onRefresh: () async => _customerPromiseBloc.add(_event),
              child: CustomScrollView(
                slivers: [
                  SliverToBoxAdapter(
                    child: DataNotFound(
                      title: '${widget.organizationId} - ${widget.dataType}',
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
          }

          return const SizedBox();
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
