import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:syncfusion_flutter_datepicker/datepicker.dart';

import '../../../../common/widgets/app_bar_widget.dart';
import '../../../../common/widgets/footer_widget.dart';
import '../../../../core/error/failure.dart';
import '../../../../core/presentation/blocs/date_filter/date_filter_bloc.dart';
import '../bloc/customer_promise_bloc.dart';
import '../widgets/first_time_through_detail_card_item_widget.dart';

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
  late final FetchFirstTimeThroughCategoryEvent event;

  @override
  void initState() {
    super.initState();
    _dateFilterBloc = context.read<DateFilterBloc>();
    _customerPromiseBloc = context.read<CustomerPromiseBloc>();
    event = FetchFirstTimeThroughCategoryEvent(
        organizationId: widget.organizationId,
        category: widget.category,
        dataType: widget.dataType,
        startDate: _dateFilterBloc.startDate,
        endDate: _dateFilterBloc.endDate);
    _customerPromiseBloc.add(event);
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
      body: BlocBuilder<CustomerPromiseBloc, CustomerPromiseState>(
        bloc: _customerPromiseBloc,
        buildWhen: (previous, current) =>
            current is FetchFirstTimeThroughCategory,
        builder: (context, state) {
          if (state is FetchFirstTimeThroughCategoryLoading) {
            return const Center(
              child: CircularProgressIndicator.adaptive(),
            );
          }

          if (state is FetchFirstTimeThroughCategoryLoaded) {
            return RefreshIndicator(
              onRefresh: () async => _customerPromiseBloc.add(event),
              child: CustomScrollView(
                slivers: [
                  SliverPadding(
                    padding: const EdgeInsets.all(16),
                    sliver: SliverList.separated(
                      itemBuilder: (context, index) =>
                          FirstTimeThroughDetailCardItemWidget(
                        firstTimeThroughCategory: state.categories[index],
                      ),
                      separatorBuilder: (context, index) =>
                          SizedBox(height: 15.h),
                      itemCount: state.categories.length,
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
                  ),
                ],
              ),
            );
          }

          if (state is FetchFirstTimeThroughCategoryError &&
              state.failure is NotFoundFailure) {
            return Center(
              child: Text(
                state.failure.message,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                ),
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

    _dateFilterBloc.add(ChangeDate(
      startDate: range.startDate!,
      endDate: range.endDate!,
    ));

    _customerPromiseBloc.add(event.copyWith(
      startDate: range.startDate,
      endDate: range.endDate,
    ));
  }
}
