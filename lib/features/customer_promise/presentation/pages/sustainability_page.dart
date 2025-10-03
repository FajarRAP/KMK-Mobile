import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:syncfusion_flutter_datepicker/datepicker.dart';

import '../../../../common/widgets/app_bar_widget.dart';
import '../../../../common/widgets/data_not_found.dart';
import '../../../../common/widgets/footer_widget.dart';
import '../../../../core/error/failure.dart';
import '../../../../core/presentation/blocs/date_filter/date_filter_bloc.dart';
import '../bloc/customer_promise_bloc.dart';
import '../widgets/sustainability_organization_card.dart';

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
          hasSwitch: false,
          hasBackButton: true,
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
            // final [item1, item2] = state.sustainabilties;
            // final (k1Sustainability, k6Sustainability) =
            //     item1.organizationId == 'K1' ? (item1, item2) : (item2, item1);

            return RefreshIndicator(
              onRefresh: () async => _customerPromiseBloc.add(_event),
              child: CustomScrollView(
                slivers: [
                  SliverPadding(
                    padding: const EdgeInsets.symmetric(vertical: 20),
                    sliver: SliverList.list(
                      children: [
                        SustainabilityOrganizationCard(
                          organizationId: 'K1',
                          sustainability: state.k1Datas.$1,
                          thresholds: state.k1Datas.$2,
                        ),
                        const SizedBox(height: 20),
                        SustainabilityOrganizationCard(
                          organizationId: 'K6',
                          sustainability: state.k6Datas.$1,
                          thresholds: state.k6Datas.$2,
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
            return DataNotFound(message: state.failure.message);
          }

          return const SizedBox();
        },
      ),
    );
  }

  void _onRangePicked(PickerDateRange range) {
    if (range.startDate == null || range.endDate == null) return;

    _dateFilterBloc.add(ChangeDate(
      startDate: range.startDate!,
      endDate: range.endDate!,
    ));

    _customerPromiseBloc.add(_event.copyWith(
      startDate: range.startDate!,
      endDate: range.endDate!,
    ));
  }
}
