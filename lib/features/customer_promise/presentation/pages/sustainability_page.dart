import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:syncfusion_flutter_datepicker/datepicker.dart';

import '../../../../common/widgets/app_bar_widget.dart';
import '../../../../common/widgets/footer_widget.dart';
import '../../../../core/shared/shared_methods.dart';
import '../bloc/customer_promise_bloc.dart';
import '../widgets/sustainability_organization_card.dart';

class SustainabilityPage extends StatefulWidget {
  const SustainabilityPage({super.key});
  // const SustainabilityPage({
  //   super.key,
  //   required this.startDate,
  //   required this.endDate,
  // });

  // final String startDate;
  // final String endDate;

  @override
  State<SustainabilityPage> createState() => _SustainabilityPageState();
}

class _SustainabilityPageState extends State<SustainabilityPage> {
  late final CustomerPromiseBloc _customerPromiseBloc;
  late final FetchSustainabilityEvent _eventK1;
  late final FetchSustainabilityEvent _eventK6;

  @override
  void initState() {
    super.initState();
    _customerPromiseBloc = context.read<CustomerPromiseBloc>();
    _eventK1 = FetchSustainabilityEvent(
      organizationId: 'K1',
      startDate: _customerPromiseBloc.startDate,
      endDate: _customerPromiseBloc.endDate,
    );
    _eventK6 = FetchSustainabilityEvent(
      organizationId: 'K6',
      startDate: _customerPromiseBloc.startDate,
      endDate: _customerPromiseBloc.endDate,
    );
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
          onWeeklySubmit: _onRangePicked,
          onMonthlySelectionChanged: _onRangePicked,
          onCustomSubmit: _onRangePicked,
          title: 'Sustainability',
          hasSwitch: false,
          hasBackButton: true,
          startDate: _customerPromiseBloc.startDate.toYmdFormat,
          endDate: _customerPromiseBloc.endDate.toYmdFormat,
        ),
      ),
      body: BlocConsumer<CustomerPromiseBloc, CustomerPromiseState>(
        bloc: _customerPromiseBloc,
        buildWhen: (previous, current) => current is FetchSustainability,
        listener: (context, state) {
          if (state is TokenExpiredCustomerPromiseState) {
            context.goNamed('login');
          }
        },
        builder: (context, state) {
          if (state is FetchSustainabilityLoading) {
            return const Center(
              child: CircularProgressIndicator.adaptive(),
            );
          }

          if (state is FetchSustainabilityError) {
            return Center(
              child: Text(
                state.message,
                textAlign: TextAlign.center,
              ),
            );
          }

          if (state is FetchSustainabilityLoaded) {
            final k1Sustainability = state.sustainabilties[0];
            final k6Sustainability = state.sustainabilties[1];

            return ListView(
              children: <Widget>[
                SizedBox(height: 20.h),
                SustainabilityOrganizationCard(
                  organizationId: 'K1',
                  sustainability: k1Sustainability,
                ),
                SizedBox(height: 20.h),
                SustainabilityOrganizationCard(
                  organizationId: 'K6',
                  sustainability: k6Sustainability,
                ),
                SizedBox(height: 51.h),
                const FooterWidget(
                  text: 'KPI Master Plan Footer Information',
                ),
              ],
            );
          }

          return const SizedBox();
        },
      ),
    );
    // return BlocProvider(
    //   create: (context) => injection<SustainabilityBloc>()
    //     ..add(
    //       SustainabilityGetDataByOrganization(
    //         startDate: startDate,
    //         endDate: endDate,
    //       ),
    //     ),
    //   child: Scaffold(
    //     appBar: PreferredSize(
    //       preferredSize: const Size.fromHeight(140),
    //       child: AppBarWidget(
    //         title: 'Sustainability',
    //         hasSwitch: false,
    //         hasBackButton: true,
    //         startDate: startDate,
    //         endDate: endDate,
    //         onBackButtonPressed: () => context.pop(context),
    //       ),
    //     ),
    //     body: BlocConsumer<SustainabilityBloc, SustainabilityState>(
    //       listener: (context, state) {
    //         if (state is SustainabilityFailure) {
    //           log('error message: ${state.message}');
    //           showCustomSnackbar(context, state.message);
    //         }
    //       },
    //       builder: (context, state) {
    //         if (state is SustainabilityLoading) {
    //           return const Center(
    //             child: CircularProgressIndicator(
    //               color: AppColors.primaryPurple,
    //             ),
    //           );
    //         } else if (state is SustainabilitySuccess) {
    //           final dataK1 = state.dataK1;
    //           final dataK6 = state.dataK6;

    //           return LayoutBuilder(
    //             builder: (context, constraints) {
    //               return SingleChildScrollView(
    //                 physics: const ClampingScrollPhysics(),
    //                 child: ConstrainedBox(
    //                   constraints: BoxConstraints(
    //                     minHeight: constraints.maxHeight,
    //                   ),
    //                   child: IntrinsicHeight(
    //                     child: Column(
    //                       children: [
    //                         SizedBox(height: 20.h),
    //                         OrganizationCardWidget(orgId: 'K1', data: dataK1),
    //                         SizedBox(height: 20.h),
    //                         OrganizationCardWidget(orgId: 'K6', data: dataK6),
    //                         SizedBox(height: 51.h),
    //                         const Spacer(),
    //                         const FooterWidget(
    //                           text: 'KPI Master Plan Footer Information',
    //                         ),
    //                       ],
    //                     ),
    //                   ),
    //                 ),
    //               );
    //             },
    //           );
    //         } else {
    //           return const SizedBox();
    //         }
    //       },
    //     ),
    //   ),
    // );
  }

  void _onRangePicked(PickerDateRange range) {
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
