import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:syncfusion_flutter_datepicker/datepicker.dart';

import '../../../../common/widgets/app_bar_widget.dart';
import '../../../../common/widgets/data_not_found.dart';
import '../../../../core/domain/entities/target_entity.dart';
import '../../../../core/domain/entities/threshold_entity.dart';
import '../../../../core/error/failure.dart';
import '../../../../core/presentation/blocs/date_filter/date_filter_bloc.dart';
import '../../../../core/presentation/widgets/loading_indicator.dart';
import '../../../../core/presentation/widgets/sliver_footer.dart';
import '../../../../core/shared/shared_methods.dart';
import '../../domain/entities/sustainability_detail_entity.dart';
import '../../domain/entities/sustainability_detail_index_entity.dart';
import '../bloc/customer_promise_bloc.dart';
import '../widgets/sustainability/L2/compliance_content.dart';
import '../widgets/sustainability/L2/cosma_content.dart';
import '../widgets/sustainability/L2/sticky_header_delegate.dart';

class SustainabilityDetailPage extends StatefulWidget {
  const SustainabilityDetailPage({
    super.key,
    required this.organizationId,
    required this.bucketName,
    required this.groupName,
  });

  final String organizationId;
  final String bucketName;
  final String groupName;

  @override
  State<SustainabilityDetailPage> createState() =>
      _SustainabilityDetailPageState();
}

class _SustainabilityDetailPageState extends State<SustainabilityDetailPage> {
  late final DateFilterBloc _dateFilterBloc;
  late final CustomerPromiseBloc _customerPromiseBloc;
  late final FetchSustainabilityDetailEvent _event;

  @override
  void initState() {
    super.initState();
    _dateFilterBloc = context.read<DateFilterBloc>();
    _customerPromiseBloc = context.read<CustomerPromiseBloc>();

    _event = FetchSustainabilityDetailEvent(
      organizationId: widget.organizationId,
      startDate: _dateFilterBloc.startDate,
      endDate: _dateFilterBloc.endDate,
      bucketName: widget.bucketName,
      groupName: widget.groupName,
    );

    _customerPromiseBloc.add(_event);
  }

  void _onRangePicked(PickerDateRange range) {
    if (range.startDate == null || range.endDate == null) return;

    _dateFilterBloc.add(
      ChangeDateEvent(startDate: range.startDate!, endDate: range.endDate!),
    );

    _customerPromiseBloc.add(
      _event.copyWith(startDate: range.startDate, endDate: range.endDate),
    );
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
          title: '${widget.organizationId} - ${widget.groupName}',
        ),
      ),
      body: BlocConsumer<CustomerPromiseBloc, CustomerPromiseState>(
        bloc: _customerPromiseBloc,
        buildWhen: (previous, current) => current is FetchSustainabilityDetail,
        listener: (context, state) {
          if (state is FetchSustainabilityDetailFailure &&
              state.failure is NotFoundFailure) {
            dangerFlushbar(state.failure.message).show(context);
          }
        },
        builder: (context, state) {
          return switch (state) {
            FetchSustainabilityDetailLoading _ => const LoadingIndicator(),
            FetchSustainabilityDetailSuccess(:final data) => _SuccessWidget(
              organizationId: widget.organizationId,
              bucketName: widget.bucketName,
              groupName: widget.groupName,
              data: data,
            ),
            FetchSustainabilityDetailFailure(:final failure)
                when failure is NotFoundFailure =>
              _NotFoundWidget(
                organizationId: widget.organizationId,
                bucketName: widget.bucketName,
                groupName: widget.groupName,
                message: failure.message,
              ),
            _ => const SizedBox(),
          };
        },
      ),
    );
  }
}

class _SuccessWidget extends StatelessWidget {
  const _SuccessWidget({
    required this.organizationId,
    required this.bucketName,
    required this.groupName,
    required this.data,
  });

  final String organizationId;
  final String bucketName;
  final String groupName;
  final (
    List<ThresholdEntity>,
    List<TargetEntity>,
    List<SustainabilityDetailEntity>,
  )
  data;

  List<Widget> _buildContentSlivers({
    required String groupName,
    required List<SustainabilityDetailEntity> sustainabilityDetails,
    required List<ThresholdEntity> thresholds,
  }) {
    final isAlternativeLayout =
        groupName == 'Energy Usage / Pr' ||
        groupName == 'Carbon Emission / Pr' ||
        groupName == 'Waste / Pr';

    return [
      const SliverToBoxAdapter(child: SizedBox(height: 20)),
      SliverPersistentHeader(
        pinned: true,
        delegate: StickyHeaderDelegate(
          height: 50.0,
          child: _HeaderRow(
            isAlternative: isAlternativeLayout,
            groupName: groupName,
          ),
        ),
      ),
      ...sustainabilityDetails.expand(
        (element) => [
          SliverList.builder(
            itemBuilder: (context, index) {
              final item = element.indices[index];
              log('categoryName: ${element.categoryName}');

              return _DataRow(
                isAlternative: isAlternativeLayout,
                groupName: groupName,
                categoryName: element.categoryName,
                index: item,
                thresholds: thresholds,
              );
            },
            itemCount: element.indices.length,
          ),
          if (element.categoryName.toLowerCase() != 'women representation')
            SliverPersistentHeader(
              pinned: true,
              delegate: StickyHeaderDelegate(
                height: 50.0,
                child: _TotalRow(
                  isAlternative: isAlternativeLayout,
                  groupName: groupName,
                  sustainabilityDetail: element,
                  thresholds: thresholds,
                ),
              ),
            ),
        ],
      ),
      const SliverToBoxAdapter(child: SizedBox(height: 20)),
    ];
  }

  @override
  Widget build(BuildContext context) {
    final customerPromiseBloc = context.read<CustomerPromiseBloc>();
    final dateFilterBloc = context.read<DateFilterBloc>();
    final event = FetchSustainabilityDetailEvent(
      organizationId: organizationId,
      bucketName: bucketName,
      groupName: groupName,
      startDate: dateFilterBloc.startDate,
      endDate: dateFilterBloc.endDate,
    );

    return RefreshIndicator(
      onRefresh: () async => customerPromiseBloc.add(event),
      child: CustomScrollView(
        physics: const ClampingScrollPhysics(
          parent: AlwaysScrollableScrollPhysics(),
        ),
        slivers: [
          if (groupName == 'COSMA' || groupName == 'Compliance')
            SliverToBoxAdapter(
              child: Container(
                decoration: context.cardDecoration.copyWith(boxShadow: []),
                margin: const .symmetric(horizontal: 10, vertical: 20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Padding(
                      padding: const .symmetric(horizontal: 10, vertical: 4),
                      child: Text(
                        '${organizationId} - ${groupName}',
                        style: TextStyle(
                          color: context.colors.onSurface,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                    Divider(height: 1, color: context.colors.borderColor),
                    switch (groupName) {
                      'COSMA' => CosmaContent(
                        sustainabilityDetails: data.$3,
                        targets: data.$2,
                      ),
                      'Compliance' => Padding(
                        padding: const .all(10),
                        child: ComplianceContent(
                          sustainabilityDetails: data.$3,
                        ),
                      ),
                      _ => const SizedBox(),
                    },
                  ],
                ),
              ),
            )
          else
            ..._buildContentSlivers(
              groupName: groupName,
              sustainabilityDetails: data.$3,
              thresholds: data.$1,
            ),
          const SliverFooter(),
        ],
      ),
    );
  }
}

class _NotFoundWidget extends StatelessWidget {
  const _NotFoundWidget({
    required this.organizationId,
    required this.bucketName,
    required this.groupName,
    required this.message,
  });

  final String organizationId;
  final String bucketName;
  final String groupName;
  final String message;

  @override
  Widget build(BuildContext context) {
    final customerPromiseBloc = context.read<CustomerPromiseBloc>();
    final dateFilterBloc = context.read<DateFilterBloc>();
    final event = FetchSustainabilityDetailEvent(
      organizationId: organizationId,
      bucketName: bucketName,
      groupName: groupName,
      startDate: dateFilterBloc.startDate,
      endDate: dateFilterBloc.endDate,
    );

    return RefreshIndicator(
      onRefresh: () async => customerPromiseBloc.add(event),
      child: CustomScrollView(
        physics: const ClampingScrollPhysics(
          parent: AlwaysScrollableScrollPhysics(),
        ),
        slivers: [
          SliverToBoxAdapter(
            child: DataNotFound(
              title: '$organizationId - $groupName',
              message: message,
            ),
          ),
          const SliverFooter(),
        ],
      ),
    );
  }
}

class _HeaderRow extends StatelessWidget {
  const _HeaderRow({required this.groupName, required this.isAlternative});

  final String groupName;
  final bool isAlternative;

  @override
  Widget build(BuildContext context) {
    final style = TextStyle(
      color: context.colors.resultTextColor,
      fontSize: 11,
      fontWeight: .w500,
    );

    final List<Widget> columns = [
      Expanded(
        child: Text('Category', style: style, textAlign: .center),
      ),
      const VerticalDivider(),
      Expanded(
        child: Text(
          'Sustainability Index Name',
          style: style,
          textAlign: .center,
        ),
      ),
      const VerticalDivider(),
    ];

    if (isAlternative) {
      final title = switch (groupName) {
        'Energy Usage / Pr' => 'Energy Usage (kWh)',
        'Carbon Emission / Pr' => 'Carbon Emission (kgCO2e)',
        'Waste / Pr' => 'Waste (Gr)',
        _ => 'Result',
      };

      columns.addAll([
        Expanded(
          child: Text(groupName, style: style, textAlign: .center),
        ),
        const VerticalDivider(),
        Expanded(
          child: Text(
            title,
            style: style,
            textAlign: .center,
            overflow: .ellipsis,
          ),
        ),
      ]);
    } else {
      columns.add(
        Expanded(
          child: Text('Rate (%)', style: style, textAlign: .center),
        ),
      );
    }

    return Container(
      decoration: BoxDecoration(
        border: .all(color: context.colors.borderColor),
        color: context.colors.greyF2F5F6,
      ),
      margin: const .symmetric(horizontal: 10),

      child: Row(children: columns),
    );
  }
}

class _DataRow extends StatelessWidget {
  const _DataRow({
    required this.isAlternative,
    required this.groupName,
    required this.categoryName,
    required this.index,
    required this.thresholds,
  });

  final bool isAlternative;
  final String groupName;
  final String categoryName;
  final SustainabilityDetailIndexEntity index;
  final List<ThresholdEntity> thresholds;

  Color _mapColor(
    BuildContext context,
    String categoryName,
    String result,
    ThresholdEntity threshold,
  ) {
    if (categoryName.toLowerCase() == 'critical enablers' ||
        categoryName.toLowerCase() == 'domain scores') {
      final parsedResult = result.toDouble;

      if (parsedResult == 100) {
        return context.colors.greenKMK;
      } else {
        return context.colors.redKMK;
      }
    }

    return context.colors.greyKMK;
  }

  @override
  Widget build(BuildContext context) {
    final textStyle = TextStyle(color: context.colors.onSurface, fontSize: 10);
    final formattedResult = index.result.toThousandSeparator;
    final formattedTarget = index.target.toThousandSeparator;
    final result = isAlternative
        ? (formattedResult == '0' ? 'N/A' : formattedResult)
        : formattedResult;
    final target = isAlternative
        ? (formattedTarget == '0' ? 'N/A' : formattedTarget)
        : formattedTarget;
    final bucketColor = switch (groupName.toLowerCase()) {
      'gender equity index' => _mapColor(
        context,
        categoryName,
        index.result,
        thresholds.getByName('gender equity index detail'),
      ),

      _ => context.colors.resultTextColor,
    };

    final List<Widget> columns = [
      Expanded(
        child: Text(categoryName, style: textStyle, textAlign: .center),
      ),
      VerticalDivider(color: context.colors.borderColor),
      Expanded(
        child: Text(index.indexName, style: textStyle, textAlign: .center),
      ),
      VerticalDivider(color: context.colors.borderColor),
      Expanded(
        child: Text(
          categoryName.toLowerCase() == 'women representation'
              ? index.resultLabel
              : result,
          textAlign: .center,
          style: textStyle.copyWith(color: bucketColor),
        ),
      ),
    ];

    if (isAlternative) {
      columns.addAll([
        VerticalDivider(color: context.colors.borderColor),
        Expanded(
          child: Text(target, style: textStyle, textAlign: .center),
        ),
      ]);
    }

    return Container(
      decoration: BoxDecoration(
        border: Border(
          left: BorderSide(color: context.colors.borderColor),
          right: BorderSide(color: context.colors.borderColor),
          bottom: BorderSide(color: context.colors.borderColor),
        ),
        color: context.colors.cardColor,
      ),
      margin: const .symmetric(horizontal: 10),
      height: 50,
      child: Row(children: columns),
    );
  }
}

class _TotalRow extends StatelessWidget {
  const _TotalRow({
    required this.isAlternative,
    required this.groupName,
    required this.sustainabilityDetail,
    required this.thresholds,
  });

  final bool isAlternative;
  final String groupName;
  final SustainabilityDetailEntity sustainabilityDetail;
  final List<ThresholdEntity> thresholds;

  Color _mapColor(
    BuildContext context,
    String categoryName,
    String result,
    ThresholdEntity threshold,
  ) {
    if (categoryName.toLowerCase() == 'critical enablers' ||
        categoryName.toLowerCase() == 'domain scores') {
      final parsedResult = result.toDouble;

      if (parsedResult == 100) {
        return context.colors.greenKMK;
      } else {
        return context.colors.redKMK;
      }
    }

    return context.colors.greyKMK;
  }

  @override
  Widget build(BuildContext context) {
    final totalRate = sustainabilityDetail.total;
    final bucketColor = switch (groupName.toLowerCase()) {
      'gender equity index' => _mapColor(
        context,
        sustainabilityDetail.categoryName,
        totalRate,
        thresholds.getByName('gender equity index detail'),
      ),
      _ => context.colors.resultTextColor,
    };
    const textStyle = TextStyle(fontSize: 10, fontWeight: .w600);

    return Container(
      decoration: BoxDecoration(
        color: context.colors.greyF2F5F6,
        border: Border(
          left: BorderSide(color: context.colors.borderColor),
          right: BorderSide(color: context.colors.borderColor),
          bottom: BorderSide(color: context.colors.borderColor),
        ),
      ),
      margin: const .symmetric(horizontal: 10),
      height: 50,
      child: Row(
        children: [
          Expanded(
            flex: 2,
            child: Padding(
              padding: const .symmetric(horizontal: 8),
              child: Text(
                'TOTAL / AVERAGE RATE (${sustainabilityDetail.categoryName})',
                style: textStyle,
                maxLines: 3,
              ),
            ),
          ),
          if (isAlternative)
            Expanded(
              child: Text(
                '${sustainabilityDetail.totalResult}'.toThousandSeparator,
                style: textStyle.copyWith(color: bucketColor),
                textAlign: .center,
              ),
            ),
          Expanded(
            child: Text(
              '${totalRate}'.toThousandSeparator,
              style: textStyle.copyWith(color: bucketColor),
              textAlign: .center,
            ),
          ),
        ],
      ),
    );
  }
}
