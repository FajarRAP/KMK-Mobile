import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:syncfusion_flutter_datepicker/datepicker.dart';

import '../../../../../common/widgets/app_bar_widget.dart';
import '../../../../../common/widgets/footer_widget.dart';
import '../../../../../core/presentation/blocs/date_filter/date_filter_bloc.dart';
import '../../../../../core/shared/shared_methods.dart';
import '../../../../common/widgets/data_not_found.dart';
import '../../../../core/domain/entities/threshold_entity.dart';
import '../../../../core/error/failure.dart';
import '../../domain/entities/cost_defect_organization_entity.dart';
import '../bloc/customer_promise_bloc.dart';
import '../widgets/type_card_widget.dart';

class CostDefectPage extends StatefulWidget {
  const CostDefectPage({super.key});

  @override
  State<CostDefectPage> createState() => _CostDefectPageState();
}

class _CostDefectPageState extends State<CostDefectPage> {
  late final DateFilterBloc _dateFilterBloc;
  late final CustomerPromiseBloc _customerPromiseBloc;
  late final FetchCostDefectByOrganizationEvent
      _fetchCostDefectByOrganizationEvent;

  @override
  void initState() {
    super.initState();

    _dateFilterBloc = context.read<DateFilterBloc>();
    _customerPromiseBloc = context.read<CustomerPromiseBloc>();

    _fetchCostDefectByOrganizationEvent = FetchCostDefectByOrganizationEvent(
      startDate: _dateFilterBloc.startDate,
      endDate: _dateFilterBloc.endDate,
    );

    _customerPromiseBloc.add(_fetchCostDefectByOrganizationEvent);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(140),
        child: AppBarWidget(
          title: 'Cost of Defect',
          hasSwitch: false,
          hasBackButton: true,
          onWeeklySubmit: _onRangePicked,
          onMonthlySelectionChanged: _onRangePicked,
          onCustomSubmit: _onRangePicked,
          onBackButtonPressed: context.pop,
        ),
      ),
      body: BlocConsumer<CustomerPromiseBloc, CustomerPromiseState>(
        listener: (context, state) {
          if (state is FetchCostDefectByOrganizationFailure) {
            log('erroraw: ${state.failure.message}');
            dangerFlushbar(state.failure.message).show(context);
          }
        },
        builder: (context, state) {
          if (state is FetchCostDefectByOrganizationLoading) {
            return const Center(
              child: Center(
                child: CircularProgressIndicator.adaptive(),
              ),
            );
          }

          if (state is FetchCostDefectByOrganizationSuccess) {
            return RefreshIndicator(
              onRefresh: () async {
                _customerPromiseBloc
                    .add(_fetchCostDefectByOrganizationEvent.copyWith(
                  startDate: _dateFilterBloc.startDate,
                  endDate: _dateFilterBloc.endDate,
                ));
              },
              child: CustomScrollView(
                slivers: [
                  const SliverToBoxAdapter(child: SizedBox(height: 20)),
                  SliverToBoxAdapter(
                    child: _buildOrgCard(
                      'K1',
                      state.k1Datas.$1,
                      state.k1Datas.$2,
                    ),
                  ),
                  const SliverToBoxAdapter(child: SizedBox(height: 20)),
                  SliverToBoxAdapter(
                    child: _buildOrgCard(
                      'K6',
                      state.k6Datas.$1,
                      state.k6Datas.$2,
                    ),
                  ),
                  const SliverToBoxAdapter(child: SizedBox(height: 36)),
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

          if (state is FetchCostDefectByOrganizationFailure &&
              state.failure is NotFoundFailure) {
            final datas = (
              [
                CostDefectOrganizationEntity.emptyWithDetails('concp'),
                CostDefectOrganizationEntity.empty('hfpapassrate'),
                CostDefectOrganizationEntity.empty('qcdataaccuracy'),
              ],
              <ThresholdEntity>[],
            );

            return RefreshIndicator(
              onRefresh: () async {
                _customerPromiseBloc
                    .add(_fetchCostDefectByOrganizationEvent.copyWith(
                  startDate: _dateFilterBloc.startDate,
                  endDate: _dateFilterBloc.endDate,
                ));
              },
              child: CustomScrollView(
                slivers: [
                  const SliverToBoxAdapter(child: SizedBox(height: 20)),
                  SliverToBoxAdapter(
                    child: _buildOrgCard(
                      'K1',
                      datas.$1,
                      datas.$2,
                    ),
                  ),
                  const SliverToBoxAdapter(child: SizedBox(height: 20)),
                  SliverToBoxAdapter(
                    child: _buildOrgCard(
                      'K6',
                      datas.$1,
                      datas.$2,
                    ),
                  ),
                  const SliverToBoxAdapter(child: SizedBox(height: 36)),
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

  Column _buildOrgCard(
    String organizationId,
    List<CostDefectOrganizationEntity> costDefects,
    List<ThresholdEntity> costDefectThresholds,
  ) {
    return Column(
      children: List.generate(
        costDefects.length,
        (index) {
          return TypeCardWidget(
            index: index,
            organizationId: organizationId,
            costDefect: costDefects[index],
            threshold: costDefectThresholds.isNotEmpty
                ? costDefectThresholds[index]
                : null,
          );
        },
      ),
    );
  }

  void _onRangePicked(PickerDateRange range) {
    if (range.startDate == null || range.endDate == null) {
      return;
    }

    _dateFilterBloc.add(ChangeDateEvent(
      startDate: range.startDate!,
      endDate: range.endDate!,
    ));

    _customerPromiseBloc.add(_fetchCostDefectByOrganizationEvent.copyWith(
      startDate: range.startDate,
      endDate: range.endDate,
    ));
  }
}
