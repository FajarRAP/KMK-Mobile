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
import '../../domain/entities/audit_compliance_summary_entity.dart';
import '../bloc/health_safety_bloc.dart';
import '../widgets/audit_compliance_organization_card.dart';

class AuditCompliancePage extends StatefulWidget {
  const AuditCompliancePage({super.key});

  @override
  State<AuditCompliancePage> createState() => _AuditCompliancePageState();
}

class _AuditCompliancePageState extends State<AuditCompliancePage> {
  late final DateFilterBloc _dateFilterBloc;
  late final HealthSafetyBloc _healthSafetyBloc;
  late final FetchAuditComplianceEvent _event;

  @override
  void initState() {
    super.initState();
    _dateFilterBloc = context.read<DateFilterBloc>();
    _healthSafetyBloc = context.read<HealthSafetyBloc>();
    _event = FetchAuditComplianceEvent(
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
          onWeeklySubmit: _onRangePicked,
          onMonthlySelectionChanged: _onRangePicked,
          onCustomSubmit: _onRangePicked,
          title: 'Audit Compliance',
          hasSwitch: false,
          hasBackButton: true,
        ),
      ),
      body: BlocConsumer<HealthSafetyBloc, HealthSafetyState>(
        listener: (context, state) {
          if (state is FetchAuditComplianceError) {
            dangerFlushbar(state.failure.message).show(context);
          }
        },
        bloc: _healthSafetyBloc,
        buildWhen: (previous, current) => current is FetchAuditCompliance,
        builder: (context, state) {
          if (state is FetchAuditComplianceLoading) {
            return const LoadingIndicator();
          }

          if (state is FetchAuditComplianceLoaded) {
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
                        AuditComplianceOrganizationCard(
                          organizationId: 'K1',
                          auditComplianceSummary: state.k1Datas.$1,
                          thresholds: state.k1Datas.$2,
                        ),
                        const SizedBox(height: 20),
                        AuditComplianceOrganizationCard(
                          organizationId: 'K6',
                          auditComplianceSummary: state.k6Datas.$1,
                          thresholds: state.k6Datas.$2,
                        ),
                      ],
                    ),
                  ),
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

          if (state is FetchAuditComplianceError &&
              state.failure is NotFoundFailure) {
            final k1Datas = AuditComplianceSummaryEntity.empty('K1');
            final k6Datas = AuditComplianceSummaryEntity.empty('K6');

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
                        AuditComplianceOrganizationCard(
                          organizationId: 'K1',
                          auditComplianceSummary: k1Datas,
                          thresholds: [],
                          errorMessage: 'Data Compliance Not Found',
                        ),
                        const SizedBox(height: 20),
                        AuditComplianceOrganizationCard(
                          organizationId: 'K6',
                          auditComplianceSummary: k6Datas,
                          thresholds: [],
                          errorMessage: 'Data Compliance Not Found',
                        ),
                      ],
                    ),
                  ),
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

  void _onRangePicked(PickerDateRange range) {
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
