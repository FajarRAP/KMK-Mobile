import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

import '../../../../common/widgets/app_bar_widget.dart';
import '../../../../common/widgets/footer_widget.dart';
import '../../../../core/di/injections.dart';
import '../../../../core/shared/shared_methods.dart';
import '../../sustainability/presentation/bloc/sustainability_bloc.dart';
import '../bloc/customer_promise_bloc.dart';
import '../widgets/sustainability_organization_card.dart';

class SustainabilityPage extends StatelessWidget {
  const SustainabilityPage({super.key});

  // final String startDate;
  // final String endDate;

  // const SustainabilityPage({
  //   super.key,
  //   required this.startDate,
  //   required this.endDate,
  // });

  @override
  Widget build(BuildContext context) {
    final customerPromiseBloc = context.read<CustomerPromiseBloc>();
    final eventK1 = FetchSustainabilityEvent(
      organizationId: 'K1',
      startDate: customerPromiseBloc.startDate,
      endDate: customerPromiseBloc.endDate,
    );
    final eventK6 = FetchSustainabilityEvent(
      organizationId: 'K6',
      startDate: customerPromiseBloc.startDate,
      endDate: customerPromiseBloc.endDate,
    );

    return BlocProvider(
      create: (context) => injection<SustainabilityBloc>()
        ..add(
          SustainabilityGetDataByOrganization(
            startDate: customerPromiseBloc.startDate.toYmdFormat,
            endDate: customerPromiseBloc.endDate.toYmdFormat,
          ),
        ),
      child: Scaffold(
        appBar: PreferredSize(
          preferredSize: const Size.fromHeight(140),
          child: AppBarWidget(
            title: 'Sustainability',
            hasSwitch: false,
            hasBackButton: true,
            startDate: customerPromiseBloc.startDate.toYmdFormat,
            endDate: customerPromiseBloc.endDate.toYmdFormat,
            onBackButtonPressed: context.pop,
          ),
        ),
        body: BlocConsumer<CustomerPromiseBloc, CustomerPromiseState>(
          bloc: customerPromiseBloc
            ..add(eventK1)
            ..add(eventK6),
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
}
