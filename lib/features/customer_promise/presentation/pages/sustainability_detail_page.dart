import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:syncfusion_flutter_datepicker/datepicker.dart';

import '../../../../common/utils/map_color_util.dart';
import '../../../../common/widgets/app_bar_widget.dart';
import '../../../../common/widgets/footer_widget.dart';
import '../../../../core/configs/router/app_router.dart';
import '../../../../core/error/failure.dart';
import '../../../../core/presentation/blocs/date_filter/date_filter_bloc.dart';
import '../../../../core/shared/shared_methods.dart';
import '../../domain/entities/sustainability_detail_entity.dart';
import '../../domain/entities/sustainability_detail_index_entity.dart';
import '../bloc/customer_promise_bloc.dart';
import '../widgets/sticky_header_delegate.dart';
import '../widgets/sustainability_detail/compliance_content.dart';
import '../widgets/sustainability_detail/cosma_content.dart';
import '../widgets/sustainability_detail/other_content.dart';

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
          hasBackButton: true,
          hasSwitch: false,
          title: '${widget.organizationId} - ${widget.groupName}',
        ),
      ),
      body: BlocConsumer<CustomerPromiseBloc, CustomerPromiseState>(
        bloc: _customerPromiseBloc,
        buildWhen: (previous, current) => current is FetchSustainabilityDetail,
        listener: (context, state) {
          if (state is FetchSustainabilityDetailError &&
              state.failure is NotFoundFailure) {
            dangerFlushbar(state.failure.message).show(context);
          }
        },
        builder: (context, state) {
          if (state is FetchSustainabilityDetailLoading) {
            return const Center(
              child: CircularProgressIndicator.adaptive(),
            );
          }

          if (state is FetchSustainabilityDetailLoaded) {
            return RefreshIndicator(
              onRefresh: () async => _customerPromiseBloc.add(_event),
              child: CustomScrollView(
                slivers: [
                  if (widget.groupName == 'COSMA' ||
                      widget.groupName == 'Compliance')
                    SliverToBoxAdapter(
                      child: Container(
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(10),
                          border: Border.all(color: context.colors.borderColor),
                          color: context.colors.cardSurface,
                        ),
                        margin: const EdgeInsets.symmetric(
                          horizontal: 10,
                          vertical: 20,
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Padding(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 10,
                                vertical: 4,
                              ),
                              child: Text(
                                '${widget.organizationId} - ${widget.groupName}',
                                style: TextStyle(
                                  color: context.colors.onSurface,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ),
                            Divider(
                              height: 1,
                              color: context.colors.borderColor,
                            ),
                            const SizedBox(height: 15),
                            switch (widget.groupName) {
                              'COSMA' => CosmaContent(
                                  sustainabilityDetails:
                                      state.sustainabilityDetails,
                                ),
                              'Compliance' => ComplianceContent(
                                  sustainabilityDetails:
                                      state.sustainabilityDetails,
                                ),
                              _ => OtherContent(
                                  groupName: widget.groupName,
                                  sustainabilityDetails:
                                      state.sustainabilityDetails,
                                ),
                            },
                            const SizedBox(height: 15),
                          ],
                        ),
                      ),
                    )
                  else
                    ..._buildContentSlivers(
                      widget.groupName,
                      state.sustainabilityDetails,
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

          if (state is FetchSustainabilityDetailError &&
              state.failure is NotFoundFailure) {
            return RefreshIndicator(
              onRefresh: () async => _customerPromiseBloc.add(_event),
              child: CustomScrollView(
                slivers: [
                  SliverToBoxAdapter(
                    child: Container(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(10),
                        border: Border.all(color: context.colors.borderColor),
                        color: context.colors.cardSurface,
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
                              horizontal: 10,
                              vertical: 4,
                            ),
                            child: Text(
                              '${widget.organizationId} - ${widget.groupName}',
                              style: TextStyle(
                                color: context.colors.onSurface,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                          Divider(
                            height: 1,
                            color: context.colors.borderColor,
                          ),
                          const SizedBox(height: 15),
                          Text(
                            state.failure.message.toUpperCase(),
                            style: TextStyle(
                              color: context.colors.onSurface,
                              fontWeight: FontWeight.w600,
                            ),
                            textAlign: TextAlign.center,
                          ),
                          const SizedBox(height: 15),
                        ],
                      ),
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

  void _onRangePicked(PickerDateRange range) {
    if (range.startDate == null || range.endDate == null) return;

    _dateFilterBloc.add(ChangeDate(
      startDate: range.startDate!,
      endDate: range.endDate!,
    ));

    _customerPromiseBloc.add(_event.copyWith(
      startDate: range.startDate,
      endDate: range.endDate,
    ));
  }
}

List<Widget> _buildContentSlivers(
  String groupName,
  List<SustainabilityDetailEntity> sustainabilityDetails,
) {
  final isAlternativeLayout = groupName == 'Energy Usage / Pr' ||
      groupName == 'Carbon Emission / Pr' ||
      groupName == 'Waste / Pr';

  return [
    const SliverToBoxAdapter(child: SizedBox(height: 15)),
    SliverPersistentHeader(
      pinned: true,
      delegate: StickyHeaderDelegate(
        height: 40.0,
        child: _buildHeaderRow(isAlternativeLayout, groupName),
      ),
    ),
    ...sustainabilityDetails.expand(
      (element) => [
        SliverList.builder(
          itemBuilder: (context, index) {
            final item = element.indices[index];

            return _buildDataRow(
              isAlternativeLayout,
              groupName,
              element.categoryName,
              item,
            );
          },
          itemCount: element.indices.length,
        ),
        SliverPersistentHeader(
          pinned: true,
          delegate: StickyHeaderDelegate(
            height: 40.0,
            child: _TotalRow(
              groupName: groupName,
              sustainabilityDetail: element,
            ),
          ),
        ),
      ],
    ),
    const SliverToBoxAdapter(child: SizedBox(height: 15)),
  ];
}

Widget _buildHeaderRow(bool isAlternative, String groupName) {
  final context = navigatorKey.currentContext!;
  const style = TextStyle(fontSize: 11, fontWeight: FontWeight.w500);

  final List<Widget> columns = [
    const Expanded(
      child: Text(
        'Category',
        style: style,
        textAlign: TextAlign.center,
      ),
    ),
    const VerticalDivider(),
    const Expanded(
      child: Text(
        'Sustainability Index Name',
        style: style,
        textAlign: TextAlign.center,
      ),
    ),
    const VerticalDivider(),
  ];

  if (isAlternative) {
    columns.addAll([
      Expanded(
        child: Text(
          groupName,
          style: style,
          textAlign: TextAlign.center,
        ),
      ),
      const VerticalDivider(),
      const Expanded(
        child: Text(
          'Result',
          style: style,
          textAlign: TextAlign.center,
        ),
      ),
    ]);
  } else {
    columns.add(
      const Expanded(
        child: Text(
          'Rate (%) / Cost (\$)',
          style: style,
          textAlign: TextAlign.center,
        ),
      ),
    );
  }

  return Container(
    decoration: BoxDecoration(
      border: Border.all(color: context.colors.borderColor),
      color: context.colors.greyF2F5F6,
    ),
    margin: const EdgeInsets.symmetric(horizontal: 10),
    child: Row(children: columns),
  );
}

Widget _buildDataRow(
  bool isAlternative,
  String groupName,
  String categoryName,
  SustainabilityDetailIndexEntity index,
) {
  final context = navigatorKey.currentContext!;
  final textStyle = TextStyle(color: context.colors.onSurface, fontSize: 10);

  final List<Widget> columns = [
    Expanded(
      child: Text(
        categoryName,
        style: textStyle,
        textAlign: TextAlign.center,
      ),
    ),
    VerticalDivider(color: context.colors.borderColor),
    Expanded(
      child: Text(
        index.indexName,
        style: textStyle,
        textAlign: TextAlign.center,
      ),
    ),
    VerticalDivider(color: context.colors.borderColor),
    Expanded(
      child: BlocBuilder<CustomerPromiseBloc, CustomerPromiseState>(
        buildWhen: (previous, current) =>
            current is FetchSustainabilityDetailLoaded,
        builder: (context, state) {
          final bucketColor = switch (state) {
            final FetchSustainabilityDetailLoaded s => switch (
                  groupName.toLowerCase()) {
                'gender equity index' => MapColorUtil.instance.mapColor(
                    index.result,
                    s.thresholds.firstWhere((e) =>
                        e.thresholdName.toLowerCase() == 'gender equity index'),
                  ),
                _ => context.colors.blackKMK,
              },
            _ => context.colors.blackKMK,
          };
          return Text(
            index.result,
            textAlign: TextAlign.center,
            style: textStyle.copyWith(color: bucketColor),
          );
        },
      ),
    ),
  ];

  if (isAlternative) {
    columns.addAll([
      VerticalDivider(color: context.colors.borderColor),
      Expanded(
        child: Text(
          index.target,
          style: textStyle,
          textAlign: TextAlign.center,
        ),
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
      color: context.colors.cardSurfaceSoft,
    ),
    margin: const EdgeInsets.symmetric(horizontal: 10),
    height: 50,
    child: Row(children: columns),
  );
}

class _TotalRow extends StatelessWidget {
  const _TotalRow({
    required this.groupName,
    required this.sustainabilityDetail,
  });

  final String groupName;
  final SustainabilityDetailEntity sustainabilityDetail;

  @override
  Widget build(BuildContext context) {
    final totalRate = sustainabilityDetail.indices
        .fold<double>(0, (prev, e) => prev + (e.result.toDouble));

    return Container(
      decoration: BoxDecoration(
        color: context.colors.greyF2F5F6,
        border: Border(
          left: BorderSide(color: context.colors.borderColor),
          right: BorderSide(color: context.colors.borderColor),
          bottom: BorderSide(color: context.colors.borderColor),
        ),
      ),
      margin: const EdgeInsets.symmetric(horizontal: 10.0),
      padding: const EdgeInsets.symmetric(horizontal: 8),
      height: 40,
      child: Row(
        children: [
          Expanded(
            flex: 3,
            child: Text(
              'TOTAL / AVERAGE RATE (${sustainabilityDetail.categoryName})',
              style: const TextStyle(
                fontSize: 10,
                fontWeight: FontWeight.w600,
              ),
              maxLines: 3,
            ),
          ),
          Expanded(
            flex: 2,
            child: BlocBuilder<CustomerPromiseBloc, CustomerPromiseState>(
              buildWhen: (previous, current) =>
                  current is FetchSustainabilityDetailLoaded,
              builder: (context, state) {
                final bucketColor = switch (state) {
                  final FetchSustainabilityDetailLoaded s => switch (
                        groupName.toLowerCase()) {
                      'gender equity index' => MapColorUtil.instance.mapColor(
                          '$totalRate',
                          s.thresholds.firstWhere((e) =>
                              e.thresholdName.toLowerCase() ==
                              'gender equity index')),
                      _ => context.colors.blackKMK,
                    },
                  _ => context.colors.blackKMK,
                };

                return Text(
                  '$totalRate',
                  style: TextStyle(
                    color: bucketColor,
                    fontSize: 10,
                    fontWeight: FontWeight.w600,
                  ),
                  textAlign: TextAlign.right,
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
