import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:syncfusion_flutter_datepicker/datepicker.dart';

import '../../../../../common/widgets/app_bar_widget.dart';
import '../../../../../common/widgets/custom_card_widget.dart';
import '../../../../../common/widgets/footer_widget.dart';
import '../../../../../core/presentation/blocs/date_filter/date_filter_bloc.dart';
import '../../../../core/configs/constants/constants.dart';
import '../../../../core/error/failure.dart';
import '../../../../core/presentation/widgets/loading_indicator.dart';
import '../../../../core/shared/shared_methods.dart';
import '../../domain/entities/accidents_by_organization/accidents_detail_entity.dart';
import '../../domain/entities/accidents_by_organization/accidents_summary_entity.dart';
import '../bloc/health_safety_bloc.dart';
import '../utils/accidents_util.dart';
import '../widgets/accidents_severity_status_widget.dart';
import '../widgets/accidents_severity_table_widget.dart';

class AccidentsPage extends StatefulWidget {
  const AccidentsPage({super.key});

  @override
  State<AccidentsPage> createState() => _AccidentsPageState();
}

class _AccidentsPageState extends State<AccidentsPage> {
  late final DateFilterBloc _dateFilterBloc;
  late final HealthSafetyBloc _healthSafetyBloc;
  late final GetAccidentsByOrganizationEvent _getAccidentsByOrganizationEvent;

  @override
  void initState() {
    super.initState();

    _dateFilterBloc = context.read<DateFilterBloc>();
    _healthSafetyBloc = context.read<HealthSafetyBloc>();

    _getAccidentsByOrganizationEvent = GetAccidentsByOrganizationEvent(
      startDate: _dateFilterBloc.startDate,
      endDate: _dateFilterBloc.endDate,
    );

    _healthSafetyBloc.add(_getAccidentsByOrganizationEvent);
  }

  void _onRangePicked(PickerDateRange range) {
    if (range.startDate == null || range.endDate == null) return;

    _dateFilterBloc.add(ChangeDateEvent(
      startDate: range.startDate!,
      endDate: range.endDate!,
    ));

    _healthSafetyBloc.add(_getAccidentsByOrganizationEvent.copyWith(
      startDate: range.startDate,
      endDate: range.endDate,
    ));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(140),
        child: AppBarWidget(
          title: 'Accidents',
          hasSwitch: false,
          hasBackButton: true,
          onWeeklySubmit: _onRangePicked,
          onMonthlySelectionChanged: _onRangePicked,
          onCustomSubmit: _onRangePicked,
          onBackButtonPressed: context.pop,
        ),
      ),
      body: BlocConsumer<HealthSafetyBloc, HealthSafetyState>(
        listener: (context, state) {
          if (state is GetAccidentsByOrganizationFailure) {
            dangerFlushbar(state.failure.message).show(context);
          }
        },
        builder: (context, state) {
          if (state is GetAccidentsByOrganizationLoading) {
            return const LoadingIndicator();
          }

          if (state is GetAccidentsByOrganizationSuccess) {
            return RefreshIndicator(
              onRefresh: () async => _healthSafetyBloc
                  .add(_getAccidentsByOrganizationEvent.copyWith(
                startDate: _dateFilterBloc.startDate,
                endDate: _dateFilterBloc.endDate,
              )),
              child: CustomScrollView(
                physics: const ClampingScrollPhysics(
                  parent: AlwaysScrollableScrollPhysics(),
                ),
                slivers: [
                  const SliverToBoxAdapter(child: SizedBox(height: 20)),
                  SliverPadding(
                    padding: const EdgeInsets.symmetric(horizontal: 10),
                    sliver: SliverList.separated(
                      itemBuilder: (context, index) => CustomCardWidget(
                        title: Constants.organizationIds[index],
                        color: AccidentsUtil.mapBucketColor(
                          context,
                          state.combinedDatas[index].$1,
                          state.combinedDatas[index].$2,
                        ),
                        children: [
                          AccidentsSeverityStatusWidget(
                            medium: state.combinedDatas[index].$1.medium,
                            serious: state.combinedDatas[index].$1.serious,
                            fatality: state.combinedDatas[index].$1.fatality,
                          ),
                          AccidentsSeverityTableWidget(
                            orgId: Constants.organizationIds[index],
                            details: state.combinedDatas[index].$1.details,
                          ),
                        ],
                      ),
                      separatorBuilder: (context, index) =>
                          const SizedBox(height: 20),
                      itemCount: Constants.organizationIds.length,
                    ),
                  ),
                  const SliverToBoxAdapter(child: SizedBox(height: 20)),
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

          if (state is GetAccidentsByOrganizationFailure &&
              state.failure is NotFoundFailure) {
            final emptyDatas = [
              AccidentsSummaryEntity.empty([
                AccidentsDetailEntity.empty('D1'),
                AccidentsDetailEntity.empty('D2'),
                AccidentsDetailEntity.empty('D3'),
                AccidentsDetailEntity.empty('D4'),
                AccidentsDetailEntity.empty('D5'),
                AccidentsDetailEntity.empty('D6'),
                AccidentsDetailEntity.empty('D7'),
                AccidentsDetailEntity.empty('Others'),
              ]),
              AccidentsSummaryEntity.empty([
                AccidentsDetailEntity.empty('MAIN OFFICE'),
                AccidentsDetailEntity.empty('T1'),
                AccidentsDetailEntity.empty('T2'),
                AccidentsDetailEntity.empty('Others'),
              ]),
            ];

            return RefreshIndicator(
              onRefresh: () async => _healthSafetyBloc
                  .add(_getAccidentsByOrganizationEvent.copyWith(
                startDate: _dateFilterBloc.startDate,
                endDate: _dateFilterBloc.endDate,
              )),
              child: CustomScrollView(
                physics: const ClampingScrollPhysics(
                  parent: AlwaysScrollableScrollPhysics(),
                ),
                slivers: [
                  const SliverToBoxAdapter(child: SizedBox(height: 20)),
                  SliverPadding(
                    padding: const EdgeInsets.symmetric(horizontal: 10),
                    sliver: SliverList.separated(
                      itemBuilder: (context, index) => CustomCardWidget(
                        title: Constants.organizationIds[index],
                        color: context.colors.greyKMK,
                        children: [
                          AccidentsSeverityStatusWidget(
                            medium: emptyDatas[index].medium,
                            serious: emptyDatas[index].serious,
                            fatality: emptyDatas[index].fatality,
                          ),
                          AccidentsSeverityTableWidget(
                            orgId: Constants.organizationIds[index],
                            details: emptyDatas[index].details,
                          ),
                        ],
                      ),
                      separatorBuilder: (context, index) =>
                          const SizedBox(height: 20),
                      itemCount: Constants.organizationIds.length,
                    ),
                  ),
                  const SliverToBoxAdapter(child: SizedBox(height: 20)),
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
}
