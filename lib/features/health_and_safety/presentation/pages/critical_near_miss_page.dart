import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:syncfusion_flutter_datepicker/datepicker.dart';

import '../../../../common/widgets/app_bar_widget.dart';
import '../../../../common/widgets/footer_widget.dart';
import '../../../../core/error/failure.dart';
import '../../../../core/presentation/blocs/date_filter/date_filter_bloc.dart';
import '../../../../core/presentation/widgets/loading_indicator.dart';
import '../../../../core/shared/shared_methods.dart';
import '../../domain/entities/near_miss_by_org/near_miss_entity.dart';
import '../bloc/health_safety_bloc.dart';
import '../widgets/near_miss_organization_item_card.dart';

class CriticalNearMissPage extends StatefulWidget {
  const CriticalNearMissPage({super.key});

  @override
  State<CriticalNearMissPage> createState() => _CriticalNearMissPageState();
}

class _CriticalNearMissPageState extends State<CriticalNearMissPage> {
  late final DateFilterBloc _dateFilterBloc;
  late final HealthSafetyBloc _healthSafetyBloc;
  late final FetchNearMissEvent _event;

  @override
  void initState() {
    super.initState();
    _dateFilterBloc = context.read<DateFilterBloc>();
    _healthSafetyBloc = context.read<HealthSafetyBloc>();
    _event = FetchNearMissEvent(
      startDate: _dateFilterBloc.startDate,
      endDate: _dateFilterBloc.endDate,
    );
    _healthSafetyBloc.add(_event);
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
          title: 'Near Miss',
          hasSwitch: false,
          hasBackButton: true,
        ),
      ),
      body: BlocConsumer<HealthSafetyBloc, HealthSafetyState>(
        listener: (context, state) {
          if (state is FetchNearMissError) {
            dangerFlushbar(state.failure.message).show(context);
          }
        },
        buildWhen: (previous, current) => current is FetchNearMiss,
        builder: (context, state) {
          if (state is FetchNearMissLoading) {
            return const LoadingIndicator();
          }

          if (state is FetchNearMissLoaded) {
            final k1NearMiss = state.k1NearMiss;
            final k1NearMissThresholds = state.k1Thresholds;
            final k6NearMiss = state.k6NearMiss;
            final k6NearMissThresholds = state.k6Thresholds;

            return RefreshIndicator(
              onRefresh: () async => _healthSafetyBloc.add(_event.copyWith(
                startDate: _dateFilterBloc.startDate,
                endDate: _dateFilterBloc.endDate,
              )),
              child: CustomScrollView(
                physics: const ClampingScrollPhysics(
                  parent: AlwaysScrollableScrollPhysics(),
                ),
                slivers: [
                  SliverPadding(
                    padding: const EdgeInsets.symmetric(vertical: 20),
                    sliver: SliverList.list(
                      children: [
                        NearMissOrganizationItemCard(
                          organizationId: 'K1',
                          nearMiss: k1NearMiss,
                          thresholds: k1NearMissThresholds,
                        ),
                        const SizedBox(height: 10),
                        NearMissOrganizationItemCard(
                          organizationId: 'K6',
                          nearMiss: k6NearMiss,
                          thresholds: k6NearMissThresholds,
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
            final k1NearMiss = NearMissEntity.empty('K1');
            final k6NearMiss = NearMissEntity.empty('K6');

            return RefreshIndicator(
              onRefresh: () async => _healthSafetyBloc.add(_event),
              child: CustomScrollView(
                physics: const ClampingScrollPhysics(
                  parent: AlwaysScrollableScrollPhysics(),
                ),
                slivers: [
                  SliverPadding(
                    padding: const EdgeInsets.symmetric(vertical: 20),
                    sliver: SliverList.list(
                      children: [
                        NearMissOrganizationItemCard(
                          organizationId: 'K1',
                          nearMiss: k1NearMiss,
                          thresholds: [],
                        ),
                        const SizedBox(height: 10),
                        NearMissOrganizationItemCard(
                          organizationId: 'K6',
                          nearMiss: k6NearMiss,
                          thresholds: [],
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

          return const SizedBox();
        },
      ),
    );
  }

  void onRangePicked(PickerDateRange range) {
    if (range.startDate == null || range.endDate == null) return;

    _dateFilterBloc.add(ChangeDateEvent(
      startDate: range.startDate!,
      endDate: range.endDate!,
    ));

    _healthSafetyBloc.add(_event.copyWith(
      startDate: range.startDate,
      endDate: range.endDate,
    ));
  }
}
