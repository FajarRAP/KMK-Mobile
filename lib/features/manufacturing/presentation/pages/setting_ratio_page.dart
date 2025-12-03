import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:syncfusion_flutter_datepicker/datepicker.dart';

import '../../../../common/widgets/app_bar_widget.dart';
import '../../../../core/configs/constants/constants.dart';
import '../../../../core/domain/entities/threshold_entity.dart';
import '../../../../core/error/failure.dart';
import '../../../../core/presentation/blocs/date_filter/date_filter_bloc.dart';
import '../../../../core/presentation/widgets/loading_indicator.dart';
import '../../../../core/presentation/widgets/sliver_footer.dart';
import '../../../../core/shared/shared_methods.dart';
import '../../domain/entities/setting_ratio_by_organization_entity.dart';
import '../bloc/manufacturing_bloc.dart';
import '../widgets/setting_ratio/L1/setting_ratio_by_organization_item.dart';

class SettingRatioPage extends StatefulWidget {
  const SettingRatioPage({
    super.key,
  });

  @override
  State<SettingRatioPage> createState() => _SettingRatioPageState();
}

class _SettingRatioPageState extends State<SettingRatioPage> {
  late final ManufacturingBloc _manufacturingBloc;
  late final DateFilterBloc _dateFilterBloc;
  late final GetSettingRatioByOrganizationEvent _event;

  @override
  void initState() {
    super.initState();

    _manufacturingBloc = context.read<ManufacturingBloc>();
    _dateFilterBloc = context.read<DateFilterBloc>();

    _event = GetSettingRatioByOrganizationEvent(
      startDate: _dateFilterBloc.startDate,
      endDate: _dateFilterBloc.endDate,
    );

    _manufacturingBloc.add(_event);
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
          title: 'Assembly Setting Ratio',
        ),
      ),
      body: BlocConsumer<ManufacturingBloc, ManufacturingState>(
        buildWhen: (previous, current) =>
            current is GetSettingRatioByOrganizationState,
        listener: (context, state) {
          if (state is SettingRatioByOrganizationFailure &&
              state.failure is NotFoundFailure) {
            dangerFlushbar(state.failure.message).show(context);
          }
        },
        builder: (context, state) {
          return switch (state) {
            SettingRatioByOrganizationLoading _ => const LoadingIndicator(),
            SettingRatioByOrganizationSuccess(:final datas) =>
              _SuccessWidget(datas: datas),
            SettingRatioByOrganizationFailure(:final failure)
                when failure is NotFoundFailure =>
              const _NotFoundWidget(),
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
  const _SuccessWidget({required this.datas});

  final List<(ThresholdEntity, SettingRatioByOrganizationEntity)> datas;

  @override
  Widget build(BuildContext context) {
    final manufacturingBloc = context.read<ManufacturingBloc>();
    final dateFilterBloc = context.read<DateFilterBloc>();
    final event = GetSettingRatioByOrganizationEvent(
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
            sliver: SliverList.separated(
              itemBuilder: (context, index) => SettingRatioByOrganizationItem(
                organizationId: Constants.organizationIds[index],
                settingRatioByOrganization: datas[index].$2,
                threshold: datas[index].$1,
              ),
              separatorBuilder: (context, index) => const SizedBox(height: 20),
              itemCount: datas.length,
            ),
          ),
          const SliverFooter(),
        ],
      ),
    );
  }
}

class _NotFoundWidget extends StatelessWidget {
  const _NotFoundWidget();

  @override
  Widget build(BuildContext context) {
    final manufacturingBloc = context.read<ManufacturingBloc>();
    final dateFilterBloc = context.read<DateFilterBloc>();
    final event = GetSettingRatioByOrganizationEvent(
      startDate: dateFilterBloc.startDate,
      endDate: dateFilterBloc.endDate,
    );
    final datas = Constants.organizationIds
        .map((e) => e == 'K1'
            ? SettingRatioByOrganizationEntity.empty(e).copyWith(buildings: [
                BuildingEntity.empty('D1'),
                BuildingEntity.empty('D2'),
                BuildingEntity.empty('D3'),
              ])
            : SettingRatioByOrganizationEntity.empty(e).copyWith(buildings: [
                BuildingEntity.empty('CVS'),
                BuildingEntity.empty('IM2'),
                BuildingEntity.empty('QM2'),
                BuildingEntity.empty('XM2'),
              ]))
        .toList();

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
            sliver: SliverList.separated(
              itemBuilder: (context, index) => SettingRatioByOrganizationItem(
                organizationId: Constants.organizationIds[index],
                settingRatioByOrganization: datas[index],
                threshold: ThresholdEntity.empty(),
              ),
              separatorBuilder: (context, index) => const SizedBox(height: 20),
              itemCount: Constants.organizationIds.length,
            ),
          ),
          const SliverFooter(),
        ],
      ),
    );
  }
}
