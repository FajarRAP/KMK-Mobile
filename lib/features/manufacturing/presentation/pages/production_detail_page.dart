import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:syncfusion_flutter_datepicker/datepicker.dart';

import '../../../../../common/widgets/app_bar_widget.dart';
import '../../../../../core/shared/shared_methods.dart';
import '../../../../common/utils/map_color_util.dart';
import '../../../../common/widgets/data_not_found.dart';
import '../../../../core/configs/constants/constants.dart';
import '../../../../core/domain/entities/threshold_entity.dart';
import '../../../../core/error/failure.dart';
import '../../../../core/presentation/blocs/date_filter/date_filter_bloc.dart';
import '../../../../core/presentation/widgets/loading_indicator.dart';
import '../../../../core/presentation/widgets/sliver_footer.dart';
import '../../../dashboard/presentation/widgets/bucket_header.dart';
import '../../domain/entities/production_by_building_entity.dart';
import '../bloc/manufacturing_bloc.dart';
import '../widgets/production/L2/production_by_building_card.dart';

class ProductionDetailPage extends StatefulWidget {
  const ProductionDetailPage({
    super.key,
    required this.orgId,
    required this.building,
  });

  final String orgId;
  final String building;

  @override
  State<ProductionDetailPage> createState() => _ProductionDetailPageState();
}

class _ProductionDetailPageState extends State<ProductionDetailPage> {
  late final ManufacturingBloc _manufacturingBloc;
  late final DateFilterBloc _dateFilterBloc;
  late final GetProductionByBuildingEvent _getProductionByBuildingEvent;

  @override
  void initState() {
    super.initState();

    _manufacturingBloc = context.read<ManufacturingBloc>();
    _dateFilterBloc = context.read<DateFilterBloc>();

    _getProductionByBuildingEvent = GetProductionByBuildingEvent(
      organizationId: widget.orgId,
      startDate: _dateFilterBloc.startDate,
      endDate: _dateFilterBloc.endDate,
      building: widget.building,
    );

    _manufacturingBloc.add(_getProductionByBuildingEvent);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(140),
        child: AppBarWidget(
          title: 'Detail Information',
          hasSwitch: false,
          hasBackButton: true,
          onWeeklySubmit: _onRangePicked,
          onMonthlySelectionChanged: _onRangePicked,
          onCustomSubmit: _onRangePicked,
          onBackButtonPressed: context.pop,
        ),
      ),
      body: BlocConsumer<ManufacturingBloc, ManufacturingState>(
        listener: (context, state) {
          if (state is ProductionByBuildingFailure &&
              state.failure is NotFoundFailure) {
            dangerFlushbar(state.failure.message).show(context);
          }
        },
        buildWhen: (previous, current) => current is ProductionByBuildingState,
        builder: (context, state) {
          return switch (state) {
            ProductionByBuildingLoading() => const LoadingIndicator(),
            final ProductionByBuildingSuccess s => _SuccessWidget(
                organizationId: widget.orgId,
                building: widget.building,
                data: s.data,
              ),
            ProductionByBuildingFailure()
                when state.failure is NotFoundFailure =>
              _NotFoundWidget(
                organizationId: widget.orgId,
                building: widget.building,
              ),
            _ => const SizedBox(),
          };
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

    _manufacturingBloc.add(_getProductionByBuildingEvent.copyWith(
      startDate: range.startDate,
      endDate: range.endDate,
    ));
  }
}

class _SuccessWidget extends StatelessWidget {
  const _SuccessWidget({
    required this.organizationId,
    required this.building,
    required this.data,
  });

  final String organizationId;
  final String building;
  final (ThresholdEntity, List<ProductionByBuildingEntity>) data;

  @override
  Widget build(BuildContext context) {
    final manufacturingBloc = context.read<ManufacturingBloc>();
    final dateFilterBloc = context.read<DateFilterBloc>();
    final event = GetProductionByBuildingEvent(
      organizationId: organizationId,
      startDate: dateFilterBloc.startDate,
      endDate: dateFilterBloc.endDate,
      building: building,
    );

    return RefreshIndicator(
      onRefresh: () async => manufacturingBloc.add(event),
      child: CustomScrollView(
        slivers: [
          SliverToBoxAdapter(
            child: Container(
              decoration: context.cardDecoration.copyWith(
                borderRadius: BorderRadius.circular(8),
                boxShadow: BoxShadows.cardBoxShadow50,
              ),
              margin: const EdgeInsets.symmetric(
                horizontal: 10,
                vertical: 20,
              ),
              child: Column(
                children: [
                  BucketHeader(
                    bucketColor: MapColorUtil.instance
                        .mapColor(data.$2.first.rate, data.$1),
                    title: '$organizationId - $building',
                  ),
                  ListView.separated(
                    itemBuilder: (context, index) => Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 10),
                      child: ProductionByBuildingCard(
                        productionByBuilding: data.$2[index],
                        threshold: data.$1,
                      ),
                    ),
                    separatorBuilder: (context, index) =>
                        const SizedBox(height: 10),
                    itemCount: data.$2.length,
                    padding: EdgeInsets.zero,
                    physics: const NeverScrollableScrollPhysics(),
                    shrinkWrap: true,
                  ),
                  const SizedBox(height: 10),
                ],
              ),
            ),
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
    required this.building,
  });

  final String organizationId;
  final String building;

  @override
  Widget build(BuildContext context) {
    final _manufacturingBloc = context.read<ManufacturingBloc>();
    final _dateFilterBloc = context.read<DateFilterBloc>();
    final _event = GetProductionByBuildingEvent(
      organizationId: organizationId,
      startDate: _dateFilterBloc.startDate,
      endDate: _dateFilterBloc.endDate,
      building: building,
    );

    return RefreshIndicator(
      onRefresh: () async => _manufacturingBloc.add(_event),
      child: CustomScrollView(
        slivers: [
          SliverToBoxAdapter(
            child: DataNotFound(
              title: '${organizationId} - ${building}',
              message: 'DATA NOT FOUND',
            ),
          ),
          const SliverFooter(),
        ],
      ),
    );
  }
}
