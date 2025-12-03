import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:syncfusion_flutter_datepicker/datepicker.dart';

import '../../../../common/widgets/app_bar_widget.dart';
import '../../../../common/widgets/data_not_found.dart';
import '../../../../common/widgets/footer_widget.dart';
import '../../../../core/configs/constants/constants.dart';
import '../../../../core/configs/theme/app_colors.dart';
import '../../../../core/error/failure.dart';
import '../../../../core/presentation/blocs/date_filter/date_filter_bloc.dart';
import '../../../../core/presentation/widgets/loading_indicator.dart';
import '../../../../core/shared/shared_methods.dart';
import '../../domain/entities/audit_compliance_detailed_entity.dart';
import '../bloc/health_safety_bloc.dart';
import '../widgets/action_badge.dart';

class AuditComplianceDetailPage extends StatefulWidget {
  const AuditComplianceDetailPage({
    super.key,
    required this.organizationId,
    required this.category,
    required this.indexName,
  });

  final String organizationId;
  final String category;
  final String indexName;

  @override
  State<AuditComplianceDetailPage> createState() =>
      _AuditComplianceDetailPageState();
}

class _AuditComplianceDetailPageState extends State<AuditComplianceDetailPage> {
  late final DateFilterBloc _dateFilterBloc;
  late final HealthSafetyBloc _healthSafetyBloc;
  late final FetchAuditComplianceDetailsEvent _event;

  @override
  void initState() {
    super.initState();
    _dateFilterBloc = context.read<DateFilterBloc>();
    _healthSafetyBloc = context.read<HealthSafetyBloc>();

    _event = FetchAuditComplianceDetailsEvent(
      organizationId: widget.organizationId,
      startDate: _dateFilterBloc.state.startDate,
      endDate: _dateFilterBloc.state.endDate,
      category: widget.category,
      indexName: widget.indexName,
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
          title: widget.indexName,
          hasSwitch: false,
          hasBackButton: true,
        ),
      ),
      body: BlocConsumer<HealthSafetyBloc, HealthSafetyState>(
        listener: (context, state) {
          if (state is FetchAuditComplianceDetailsError) {
            dangerFlushbar(state.failure.message).show(context);
          }
        },
        builder: (context, state) {
          if (state is FetchAuditComplianceDetailsLoading) {
            return const LoadingIndicator();
          }

          if (state is FetchAuditComplianceDetailsLoaded) {
            return RefreshIndicator(
              onRefresh: () async => _healthSafetyBloc.add(
                _event.copyWith(
                  startDate: _dateFilterBloc.startDate,
                  endDate: _dateFilterBloc.endDate,
                ),
              ),
              child: CustomScrollView(
                physics: const ClampingScrollPhysics(
                  parent: AlwaysScrollableScrollPhysics(),
                ),
                slivers: [
                  SliverToBoxAdapter(
                    child: _MainCard(
                      organizationId: widget.organizationId,
                      datas: state.auditComplianceDetails,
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

          if (state is FetchAuditComplianceDetailsError &&
              state.failure is NotFoundFailure) {
            return RefreshIndicator(
              onRefresh: () async => _healthSafetyBloc.add(
                _event.copyWith(
                  startDate: _dateFilterBloc.startDate,
                  endDate: _dateFilterBloc.endDate,
                ),
              ),
              child: CustomScrollView(
                physics: const ClampingScrollPhysics(
                  parent: AlwaysScrollableScrollPhysics(),
                ),
                slivers: [
                  SliverToBoxAdapter(
                    child: DataNotFound(
                      title: '${widget.organizationId} - Information',
                      message: 'Data Compliance Not Found',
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

    _dateFilterBloc.add(
      ChangeDateEvent(startDate: range.startDate!, endDate: range.endDate!),
    );

    _healthSafetyBloc.add(
      _event.copyWith(startDate: range.startDate, endDate: range.endDate),
    );
  }
}

class _MainCard extends StatelessWidget {
  const _MainCard({required this.organizationId, required this.datas});

  final String organizationId;
  final List<AuditComplianceDetailedEntity> datas;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: context.colors.borderColor),
        color: context.colors.cardSurface,
      ),
      margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
            child: Text(
              '${organizationId} - Information',
              style: TextStyle(
                color: context.colors.onSurface,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          Divider(height: 1, color: context.colors.borderColor),
          ListView.builder(
            itemBuilder: (context, index) =>
                _AuditComplianceDetailedCard(data: datas[index]),
            itemCount: datas.length,
            physics: const NeverScrollableScrollPhysics(),
            shrinkWrap: true,
          ),
        ],
      ),
    );
  }
}

class _AuditComplianceDetailedCard extends StatelessWidget {
  const _AuditComplianceDetailedCard({required this.data});

  final AuditComplianceDetailedEntity data;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        border: Border.all(color: context.colors.borderColor, width: .7),
        borderRadius: BorderRadius.circular(10),
        boxShadow: BoxShadows.cardBoxShadow,
        color: context.colors.cardSurface,
      ),
      margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 15),
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 15),
      child: Column(
        spacing: 30,
        children: [
          _InfoRow(label: 'Date', value: data.date),
          _InfoRow(label: 'Issue', value: data.description),
          _InfoRow(label: 'Action Plan', value: data.actionPlan),
          _InfoRow(label: 'Category', value: data.category),
          _InfoRow(label: 'Type', value: data.type),
          _InfoRow(label: 'PIC', value: data.personInCharge),

          Row(
            children: [
              Expanded(
                child: Text(
                  'Photo',
                  style: TextStyle(
                    color: context.colors.softGreyColor,
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              Expanded(
                child: FilledButton.icon(
                  icon: const Icon(
                    Icons.edit_square,
                    color: AppColors.greenKMK,
                    size: 20,
                  ),
                  style: const ButtonStyle(
                    backgroundColor: WidgetStatePropertyAll(
                      AppColors.greenBgCardColor,
                    ),
                  ),
                  onPressed: () {
                    showDialog(
                      context: context,
                      builder: (context) => Dialog(
                        backgroundColor: Colors.transparent,
                        insetPadding: const EdgeInsets.symmetric(
                          horizontal: 20,
                        ),
                        child: Stack(
                          children: [
                            Container(
                              constraints: const BoxConstraints(
                                minWidth: double.infinity,
                                minHeight: 0,
                              ),
                              margin: const EdgeInsets.only(top: 34),
                              padding: const EdgeInsets.all(10),
                              decoration: BoxDecoration(
                                border: Border.all(
                                  color: context.colors.borderColor,
                                  width: 0.7,
                                ),
                                borderRadius: BorderRadius.circular(10),
                                boxShadow: BoxShadows.cardBoxShadow,
                                color: context.colors.cardColor,
                              ),
                              child: CachedNetworkImage(
                                imageUrl: data.photoUrl,
                                placeholder: (context, url) =>
                                    const SizedBox(height: 200),
                                imageBuilder: (context, imageProvider) =>
                                    Container(
                                      height: 200,
                                      decoration: BoxDecoration(
                                        image: DecorationImage(
                                          image: imageProvider,
                                        ),
                                      ),
                                    ),
                                errorWidget: (context, url, error) => Container(
                                  height: 200,
                                  child: const Icon(
                                    Icons.image_not_supported_outlined,
                                    size: 50,
                                  ),
                                ),
                              ),
                            ),
                            Positioned(
                              top: 0,
                              right: 0,
                              child: GestureDetector(
                                onTap: context.pop,
                                child: Container(
                                  width: 24,
                                  height: 24,
                                  decoration: BoxDecoration(
                                    color: context.colors.cardSurface,
                                    shape: BoxShape.circle,
                                  ),
                                  child: const Icon(
                                    Icons.close_rounded,
                                    size: 20,
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                  label: const Text(
                    'View',
                    style: TextStyle(color: AppColors.greenKMK, fontSize: 14),
                  ),
                ),
              ),
            ],
          ),

          // _InfoRow(label: 'Photo', value: data.photoUrl),
          _InfoRow(label: 'Area', value: data.area),
          _InfoRow(label: 'Deadline', value: data.dueDate),
          Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Expanded(
                child: Text(
                  'Action Status',
                  style: TextStyle(
                    color: context.colors.softGreyColor,
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              Expanded(
                child: ActionBadge(
                  text: data.actionStatus,
                  color: context.colors.greenKMK,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _InfoRow extends StatelessWidget {
  const _InfoRow({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: Text(
            label,
            style: TextStyle(
              color: context.colors.softGreyColor,
              fontSize: 14,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
        Expanded(
          child: Text(
            value,
            style: TextStyle(color: context.colors.onSurface, fontSize: 14),
          ),
        ),
      ],
    );
  }
}
