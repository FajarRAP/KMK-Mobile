import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:syncfusion_flutter_datepicker/datepicker.dart';

import '../../../../common/widgets/app_bar_widget.dart';
import '../../../../common/widgets/data_not_found.dart';
import '../../../../core/domain/entities/threshold_entity.dart';
import '../../../../core/error/failure.dart';
import '../../../../core/presentation/blocs/date_filter/date_filter_bloc.dart';
import '../../../../core/presentation/widgets/loading_indicator.dart';
import '../../../../core/presentation/widgets/sliver_footer.dart';
import '../../../../core/shared/shared_methods.dart';
import '../../domain/entities/setting_ratio_by_building_entity.dart';
import '../bloc/manufacturing_bloc.dart';
import '../widgets/setting_ratio/L2/setting_ratio_by_building_item.dart';

class SettingRatioDetailPage extends StatefulWidget {
  const SettingRatioDetailPage({
    super.key,
    required this.organizationId,
    required this.building,
  });

  final String organizationId;
  final String building;

  @override
  State<SettingRatioDetailPage> createState() => _SettingRatioDetailPageState();
}

class _SettingRatioDetailPageState extends State<SettingRatioDetailPage> {
  late final ManufacturingBloc _manufacturingBloc;
  late final DateFilterBloc _dateFilterBloc;
  late final GetSettingRatioByBuildingEvent _event;

  @override
  void initState() {
    super.initState();

    _dateFilterBloc = context.read<DateFilterBloc>();
    _manufacturingBloc = context.read<ManufacturingBloc>();

    _event = GetSettingRatioByBuildingEvent(
      organizationId: widget.organizationId,
      startDate: _dateFilterBloc.state.startDate,
      endDate: _dateFilterBloc.state.endDate,
      building: widget.building,
    );

    _manufacturingBloc..add(_event);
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
        ),
      ),
      body: BlocConsumer<ManufacturingBloc, ManufacturingState>(
        buildWhen: (previous, current) =>
            current is GetSettingRatioByBuildingState,
        listenWhen: (previous, current) =>
            current is GetSettingRatioByBuildingState,
        listener: (context, state) {
          if (state is SettingRatioByBuildingFailure &&
              state.failure is NotFoundFailure) {
            dangerFlushbar(state.failure.message).show(context);
          }
        },
        builder: (context, state) {
          return switch (state) {
            SettingRatioByBuildingLoading _ => const LoadingIndicator(),
            SettingRatioByBuildingSuccess(:final data) => _SuccessWidget(
                organizationId: widget.organizationId,
                building: widget.building,
                data: data,
              ),
            SettingRatioByBuildingFailure(:final failure)
                when failure is NotFoundFailure =>
              _NotFoundWidget(
                organizationId: widget.organizationId,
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

    _manufacturingBloc.add(_event.copyWith(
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
  final (ThresholdEntity, List<SettingRatioByBuildingEntity>) data;

  @override
  Widget build(BuildContext context) {
    final manufacturingBloc = context.read<ManufacturingBloc>();
    final dateFilterBloc = context.read<DateFilterBloc>();
    final event = GetSettingRatioByBuildingEvent(
      organizationId: organizationId,
      building: building,
      startDate: dateFilterBloc.startDate,
      endDate: dateFilterBloc.endDate,
    );

    return RefreshIndicator(
      onRefresh: () async => manufacturingBloc.add(event),
      child: CustomScrollView(
        physics: const ClampingScrollPhysics(
          parent: AlwaysScrollableScrollPhysics(),
        ),
        slivers: [
          SliverPadding(
            padding: const EdgeInsets.symmetric(
              horizontal: 10,
              vertical: 20,
            ),
            sliver: SliverToBoxAdapter(
              child: SettingRatioByBuildingItem(
                organizationId: organizationId,
                building: building,
                settingRatioByBuildings: data.$2,
                threshold: data.$1,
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
    final manufacturingBloc = context.read<ManufacturingBloc>();
    final dateFilterBloc = context.read<DateFilterBloc>();
    final event = GetSettingRatioByBuildingEvent(
      organizationId: organizationId,
      startDate: dateFilterBloc.startDate,
      endDate: dateFilterBloc.endDate,
      building: building,
    );

    return RefreshIndicator(
      onRefresh: () async => manufacturingBloc.add(event),
      child: CustomScrollView(
        physics: const ClampingScrollPhysics(
          parent: AlwaysScrollableScrollPhysics(),
        ),
        slivers: [
          SliverToBoxAdapter(
            child: DataNotFound(
              title: '${organizationId} - ${building}',
              message: 'Data Not Found',
            ),
          ),
          const SliverFooter(),
        ],
      ),
    );
  }
}
