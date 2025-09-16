import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:syncfusion_flutter_datepicker/datepicker.dart';

import '../../../../common/widgets/app_bar_widget.dart';
import '../../../../core/shared/shared_methods.dart';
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
  late final CustomerPromiseBloc _customerPromiseBloc;
  late final FetchFirstTimeThroughCategoryEvent event;

  @override
  void initState() {
    super.initState();
    _customerPromiseBloc = context.read<CustomerPromiseBloc>();
    event = FetchFirstTimeThroughCategoryEvent(
        organizationId: widget.organizationId,
        category: widget.category,
        dataType: widget.dataType,
        startDate: _customerPromiseBloc.startDate,
        endDate: _customerPromiseBloc.endDate);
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
          startDate: _customerPromiseBloc.startDate.toYmdFormat,
          endDate: _customerPromiseBloc.endDate.toYmdFormat,
          hasSwitch: false,
          hasBackButton: true,
        ),
      ),
      body: BlocConsumer<CustomerPromiseBloc, CustomerPromiseState>(
        bloc: _customerPromiseBloc,
        buildWhen: (previous, current) =>
            current is FetchFirstTimeThroughCategory,
        listener: (context, state) {
          if (state is TokenExpiredCustomerPromiseState) {
            context.goNamed('login');
          }
        },
        builder: (context, state) {
          if (state is FetchFirstTimeThroughCategoryLoading) {
            return const Center(
              child: CircularProgressIndicator.adaptive(),
            );
          }

          if (state is FetchFirstTimeThroughCategoryError) {
            return Center(
              child: Text(state.message),
            );
          }

          if (state is FetchFirstTimeThroughCategoryLoaded) {
            // return CustomScrollView(
            //   slivers: [
            //     SliverList.separated(
            //       itemBuilder: (context, index) => FttBuildingCardItemWidget(
            //           firstTimeThroughCategory: state.categories[index]),
            //       separatorBuilder: (context, index) => SizedBox(height: 15.h),
            //       itemCount: state.categories.length,
            //     ),
            //     SliverFillRemaining(
            //       fillOverscroll: false,
            //       hasScrollBody: false,
            //       child:
            //           FooterWidget(text: 'KPI Master Plan Footer Information'),
            //     ),
            //   ],
            // );

            return ListView.separated(
              itemBuilder: (context, index) =>
                  FirstTimeThroughDetailCardItemWidget(
                firstTimeThroughCategory: state.categories[index],
              ),
              separatorBuilder: (context, index) => SizedBox(height: 15.h),
              itemCount: state.categories.length,
              padding: const EdgeInsets.all(16),
            );

            // return LayoutBuilder(
            //   builder: (context, constraints) {
            //     return SingleChildScrollView(
            //       child: ConstrainedBox(
            //         constraints:
            //             BoxConstraints(minHeight: constraints.maxHeight),
            //         child: IntrinsicHeight(
            //           child: Column(
            //             children: [
            //               SizedBox(height: 15.h),
            //               const FttBuildingCardItemWidget(),
            //               const FttBuildingCardItemWidget(),
            //               const Spacer(),
            //               SizedBox(height: 49.h),
            //               const FooterWidget(
            //                 text: 'KPI Master Plan Footer Information',
            //               ),
            //             ],
            //           ),
            //         ),
            //       ),
            //     );
            //   },
            // );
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

    setState(() {
      _customerPromiseBloc.startDate = range.startDate!;
      _customerPromiseBloc.endDate = range.endDate!;
    });

    _customerPromiseBloc.add(event.copyWith(
      startDate: _customerPromiseBloc.startDate,
      endDate: _customerPromiseBloc.endDate,
    ));
  }
}
