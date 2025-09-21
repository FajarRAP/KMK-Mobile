import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:syncfusion_flutter_datepicker/datepicker.dart';

import '../../../../common/widgets/app_bar_widget.dart';
import '../../../../common/widgets/footer_widget.dart';
import '../../../../core/error/failure.dart';
import '../../../../core/shared/shared_methods.dart';
import '../bloc/customer_promise_bloc.dart';
import '../widgets/sustainability_organization_card.dart';

class SustainabilityPage extends StatefulWidget {
  const SustainabilityPage({super.key});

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
      body: BlocBuilder<CustomerPromiseBloc, CustomerPromiseState>(
        bloc: _customerPromiseBloc,
        buildWhen: (previous, current) => current is FetchSustainability,
        builder: (context, state) {
          if (state is FetchSustainabilityLoading) {
            return const Center(
              child: CircularProgressIndicator.adaptive(),
            );
          }

          if (state is FetchSustainabilityLoaded) {
            final [item1, item2] = state.sustainabilties;
            final (k1Sustainability, k6Sustainability) =
                item1.organizationId == 'K1' ? (item1, item2) : (item2, item1);

            return RefreshIndicator(
              onRefresh: () async => _customerPromiseBloc
                ..add(_eventK1)
                ..add(_eventK6),
              child: CustomScrollView(
                slivers: [
                  SliverPadding(
                    padding: const EdgeInsets.symmetric(vertical: 20),
                    sliver: SliverList.list(
                      children: [
                        SustainabilityOrganizationCard(
                          organizationId: 'K1',
                          sustainability: k1Sustainability,
                        ),
                        const SizedBox(height: 20),
                        SustainabilityOrganizationCard(
                          organizationId: 'K6',
                          sustainability: k6Sustainability,
                        ),
                      ],
                    ),
                  ),
                  const SliverFillRemaining(
                    hasScrollBody: false,
                    child: Align(
                      alignment: Alignment.bottomCenter,
                      child: const FooterWidget(
                        text: 'KPI Master Plan Footer Information',
                      ),
                    ),
                  )
                ],
              ),
            );
          }

          if (state is FetchSustainabilityError &&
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
