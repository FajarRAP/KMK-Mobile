import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:syncfusion_flutter_datepicker/datepicker.dart';

import '../../../../common/widgets/app_bar_widget.dart';
import '../../../../common/widgets/footer_widget.dart';
import '../../../../core/shared/shared_methods.dart';
import '../bloc/customer_promise_bloc.dart';
import '../widgets/first_time_through_organization_card.dart';

class FirstTimeThroughPage extends StatefulWidget {
  const FirstTimeThroughPage({super.key});

  @override
  State<FirstTimeThroughPage> createState() => _FirstTimeThroughPageState();
}

class _FirstTimeThroughPageState extends State<FirstTimeThroughPage> {
  late final CustomerPromiseBloc _customerPromiseBloc;
  late final FetchFirstTimeThroughEvent _eventK1;
  late final FetchFirstTimeThroughEvent _eventK6;

  @override
  void initState() {
    super.initState();
    _customerPromiseBloc = context.read<CustomerPromiseBloc>();
    _eventK1 = FetchFirstTimeThroughEvent(
        organizationId: 'K1',
        startDate: _customerPromiseBloc.startDate,
        endDate: _customerPromiseBloc.endDate);
    _eventK6 = FetchFirstTimeThroughEvent(
        organizationId: 'K6',
        startDate: _customerPromiseBloc.startDate,
        endDate: _customerPromiseBloc.endDate);
    _customerPromiseBloc
      ..add(_eventK1)
      ..add(_eventK6);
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
          title: 'First Time Through',
          startDate: _customerPromiseBloc.startDate.toYmdFormat,
          endDate: _customerPromiseBloc.endDate.toYmdFormat,
          hasSwitch: false,
          hasBackButton: true,
        ),
      ),
      body: BlocConsumer<CustomerPromiseBloc, CustomerPromiseState>(
        bloc: _customerPromiseBloc,
        buildWhen: (previous, current) => current is FetchFirstTimeThrough,
        listener: (context, state) {
          if (state is TokenExpiredCustomerPromiseState) {
            context.goNamed('login');
          }
        },
        builder: (context, state) {
          if (state is FetchFirstTimeThroughLoading) {
            return const Center(
              child: CircularProgressIndicator.adaptive(),
            );
          }

          if (state is FetchFirstTimeThroughError) {
            return Center(
              child: Text(
                state.message,
                textAlign: TextAlign.center,
              ),
            );
          }

          if (state is FetchFirstTimeThroughLoaded) {
            final k1FTT = state.firstTimeThroughs[0];
            final k6FTT = state.firstTimeThroughs[1];

            return ListView(
              children: [
                SizedBox(height: 16.w),
                FirstTimeThroughOrganizationCard(
                  organizationId: 'K1',
                  firstTimeThrough: k1FTT,
                ),
                SizedBox(height: 27.h),
                FirstTimeThroughOrganizationCard(
                  organizationId: 'K6',
                  firstTimeThrough: k6FTT,
                ),
                SizedBox(height: 27.h),
                const FooterWidget(text: 'KPI Master Plan Footer Information'),
              ],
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

    setState(() {
      _customerPromiseBloc.startDate = range.startDate!;
      _customerPromiseBloc.endDate = range.endDate!;
    });

    _customerPromiseBloc
      ..add(_eventK1.copyWith(
        startDate: _customerPromiseBloc.startDate,
        endDate: _customerPromiseBloc.endDate,
      ))
      ..add(_eventK6.copyWith(
        startDate: _customerPromiseBloc.startDate,
        endDate: _customerPromiseBloc.endDate,
      ));
  }
}
