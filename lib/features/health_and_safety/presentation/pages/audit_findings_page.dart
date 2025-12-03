import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:syncfusion_flutter_datepicker/datepicker.dart';

import '../../../../common/widgets/app_bar_widget.dart';
import '../../../../common/widgets/data_not_found.dart';
import '../../../../common/widgets/footer_widget.dart';
import '../../../../core/configs/constants/constants.dart';
import '../../../../core/error/failure.dart';
import '../../../../core/presentation/blocs/date_filter/date_filter_bloc.dart';
import '../../../../core/presentation/widgets/loading_indicator.dart';
import '../../../../core/shared/shared_methods.dart';
import '../../domain/entities/audit_finding_entity.dart';
import '../bloc/health_safety_bloc.dart';
import '../widgets/audit_findings_card.dart';

class AuditFindingsPage extends StatefulWidget {
  const AuditFindingsPage({
    super.key,
    required this.organizationId,
  });

  final String organizationId;

  @override
  State<AuditFindingsPage> createState() => _AuditComplianceDetailPageState();
}

class _AuditComplianceDetailPageState extends State<AuditFindingsPage> {
  late final DateFilterBloc _dateFilterBloc;
  late final HealthSafetyBloc _healthSafetyBloc;
  late final FetchAuditFindingsEvent _event;

  @override
  void initState() {
    super.initState();
    _dateFilterBloc = context.read<DateFilterBloc>();
    _healthSafetyBloc = context.read<HealthSafetyBloc>();
    _event = FetchAuditFindingsEvent(
        organizationId: widget.organizationId,
        startDate: _dateFilterBloc.startDate,
        endDate: _dateFilterBloc.endDate);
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
          title: 'Detail Information',
          hasSwitch: false,
          hasBackButton: true,
        ),
      ),
      body: BlocBuilder<HealthSafetyBloc, HealthSafetyState>(
        bloc: _healthSafetyBloc,
        buildWhen: (previous, current) => current is FetchAuditFindings,
        builder: (context, state) {
          if (state is FetchAuditFindingsLoading) {
            return const LoadingIndicator();
          }

          if (state is FetchAuditFindingsLoaded) {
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
                  SliverToBoxAdapter(
                    child: _MainCard(
                      organizationId: widget.organizationId,
                      auditFindings: state.auditFindings,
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

          if (state is FetchAuditFindingsError &&
              state.failure is NotFoundFailure) {
            return RefreshIndicator(
              onRefresh: () async => _healthSafetyBloc.add(_event),
              child: CustomScrollView(
                physics: const ClampingScrollPhysics(
                  parent: AlwaysScrollableScrollPhysics(),
                ),
                slivers: [
                  SliverToBoxAdapter(
                    child: DataNotFound(
                      title: '${widget.organizationId} - Information',
                      message: state.failure.message,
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

class _MainCard extends StatelessWidget {
  const _MainCard({
    required this.organizationId,
    required this.auditFindings,
  });

  final String organizationId;
  final List<AuditFindingEntity> auditFindings;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        border: Border.all(
          color: context.colors.borderColor,
          width: 0.7,
        ),
        borderRadius: BorderRadius.circular(10),
        boxShadow: BoxShadows.cardBoxShadow50,
        color: context.colors.cardSurfaceSoft,
      ),
      margin: const EdgeInsets.symmetric(
        horizontal: 10,
        vertical: 20,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: 12,
              vertical: 8,
            ),
            child: Text(
              '$organizationId - Information',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w500,
                color: context.colors.onSurface,
              ),
            ),
          ),
          Divider(
            color: context.colors.borderColor,
            height: 1,
          ),
          const SizedBox(height: 15),
          ListView.separated(
            itemBuilder: (context, index) =>
                AuditFindingsCard(auditFinding: auditFindings[index]),
            separatorBuilder: (context, index) => const SizedBox(height: 15),
            itemCount: auditFindings.length,
            physics: const NeverScrollableScrollPhysics(),
            shrinkWrap: true,
          ),
          const SizedBox(height: 15),
        ],
      ),
    );
  }
}
