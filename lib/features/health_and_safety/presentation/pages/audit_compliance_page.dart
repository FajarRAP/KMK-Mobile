import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:syncfusion_flutter_datepicker/datepicker.dart';

import '../../../../common/widgets/app_bar_widget.dart';
import '../../../../common/widgets/footer_widget.dart';
import '../../../../core/error/failure.dart';
import '../../../../core/shared/shared_methods.dart';
import '../bloc/health_safety_bloc.dart';
import '../widgets/audit_compliance_organization_card.dart';

class AuditCompliancePage extends StatefulWidget {
  const AuditCompliancePage({super.key});

  @override
  State<AuditCompliancePage> createState() => _AuditCompliancePageState();
}

class _AuditCompliancePageState extends State<AuditCompliancePage> {
  late final HealthSafetyBloc _healthSafetyBloc;
  late final FetchAuditComplianceEvent _eventK1;
  late final FetchAuditComplianceEvent _eventK6;

  @override
  void initState() {
    super.initState();
    _healthSafetyBloc = context.read<HealthSafetyBloc>();
    _eventK1 = FetchAuditComplianceEvent(
      organizationId: 'K1',
      startDate: DateTime(2025, 5, 1),
      endDate: DateTime(2025, 5, 30),
    );
    _eventK6 = FetchAuditComplianceEvent(
      organizationId: 'K6',
      startDate: DateTime(2025, 5, 1),
      endDate: DateTime(2025, 5, 30),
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
          title: 'Audit Compliance',
          hasSwitch: false,
          hasBackButton: true,
        ),
      ),
      body: BlocBuilder<HealthSafetyBloc, HealthSafetyState>(
        bloc: _healthSafetyBloc,
        buildWhen: (previous, current) => current is FetchAuditCompliance,
        builder: (context, state) {
          if (state is FetchAuditComplianceLoading) {
            return const Center(
              child: CircularProgressIndicator.adaptive(),
            );
          }

          if (state is FetchAuditComplianceLoaded) {
            final [item1, item2] = state.auditComplianceSummaries;
            final (k1Audit, k6Audit) =
                item1.organizationId == 'K1' ? (item1, item2) : (item2, item1);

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
                        AuditComplianceOrganizationCard(
                          organizationId: 'K1',
                          auditComplianceSummary: k1Audit,
                        ),
                        const SizedBox(height: 20),
                        AuditComplianceOrganizationCard(
                          organizationId: 'K6',
                          auditComplianceSummary: k6Audit,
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

          if (state is FetchAuditComplianceError &&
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
