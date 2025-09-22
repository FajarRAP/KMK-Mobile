import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:syncfusion_flutter_datepicker/datepicker.dart';

import '../../../../common/widgets/app_bar_widget.dart';
import '../../../../common/widgets/footer_widget.dart';
import '../../../../core/error/failure.dart';
import '../../../../core/shared/shared_methods.dart';
import '../bloc/health_safety_bloc.dart';
import '../widgets/near_miss_organization_card.dart';

class CriticalNearMissPage extends StatefulWidget {
  const CriticalNearMissPage({super.key});

  @override
  State<CriticalNearMissPage> createState() => _CriticalNearMissPageState();
}

class _CriticalNearMissPageState extends State<CriticalNearMissPage> {
  late final HealthSafetyBloc _healthSafetyBloc;
  late final FetchNearMissEvent _eventK1;
  late final FetchNearMissEvent _eventK6;

  @override
  void initState() {
    super.initState();
    _healthSafetyBloc = context.read<HealthSafetyBloc>();
    _eventK1 = FetchNearMissEvent(
      organizationId: 'K1',
      startDate: _healthSafetyBloc.startDate,
      endDate: _healthSafetyBloc.endDate,
    );
    _eventK6 = FetchNearMissEvent(
      organizationId: 'K6',
      startDate: _healthSafetyBloc.startDate,
      endDate: _healthSafetyBloc.endDate,
    );
    _healthSafetyBloc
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
          startDate: _healthSafetyBloc.startDate.toYmdFormat,
          endDate: _healthSafetyBloc.endDate.toYmdFormat,
          title: 'Near Miss',
          hasSwitch: false,
          hasBackButton: true,
        ),
      ),
      body: BlocBuilder<HealthSafetyBloc, HealthSafetyState>(
        bloc: _healthSafetyBloc,
        buildWhen: (previous, current) => current is FetchNearMiss,
        builder: (context, state) {
          if (state is FetchNearMissLoading) {
            return const Center(
              child: CircularProgressIndicator.adaptive(),
            );
          }

          if (state is FetchNearMissLoaded) {
            final k1NearMiss = state.nearMisses[0];
            final k6NearMiss = state.nearMisses[1];

            return RefreshIndicator(
              onRefresh: () async => _healthSafetyBloc
                ..add(_eventK1)
                ..add(_eventK6),
              child: CustomScrollView(
                slivers: [
                  SliverPadding(
                    padding: const EdgeInsets.symmetric(vertical: 20),
                    sliver: SliverList.list(
                      children: [
                        NearMissOrganizationCard(
                          organizationId: 'K1',
                          nearMiss: k1NearMiss,
                        ),
                        const SizedBox(height: 10),
                        NearMissOrganizationCard(
                          organizationId: 'K6',
                          nearMiss: k6NearMiss,
                        ),
                      ],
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

          if (state is FetchNearMissError && state.failure is NotFoundFailure) {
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

    setState(() {
      _healthSafetyBloc.startDate = range.startDate!;
      _healthSafetyBloc.endDate = range.endDate!;
    });

    _healthSafetyBloc
      ..add(_eventK1.copyWith(
        startDate: _healthSafetyBloc.startDate,
        endDate: _healthSafetyBloc.endDate,
      ))
      ..add(_eventK6.copyWith(
        startDate: _healthSafetyBloc.startDate,
        endDate: _healthSafetyBloc.endDate,
      ));
  }
}
