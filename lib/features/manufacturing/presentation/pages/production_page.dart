import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:syncfusion_flutter_datepicker/datepicker.dart';

import '../../../../../common/widgets/app_bar_widget.dart';
import '../../../../core/configs/constants/constants.dart';
import '../../../../core/domain/entities/threshold_entity.dart';
import '../../../../core/error/failure.dart';
import '../../../../core/presentation/blocs/date_filter/date_filter_bloc.dart';
import '../../../../core/presentation/widgets/loading_indicator.dart';
import '../../../../core/presentation/widgets/sliver_footer.dart';
import '../../../../core/shared/shared_methods.dart';
import '../../domain/entities/production_building_entity.dart';
import '../../domain/entities/production_by_organization_entity.dart';
import '../bloc/manufacturing_bloc.dart';
import '../widgets/production/L1/production_organization_card.dart';

class ProductionPage extends StatefulWidget {
  const ProductionPage({super.key});

  @override
  State<ProductionPage> createState() => _ProductionPageState();
}

class _ProductionPageState extends State<ProductionPage> {
  late final ManufacturingBloc _manufacturingBloc;
  late final DateFilterBloc _dateFilterBloc;
  late final GetProductionByOrganizationEvent _event;

  @override
  void initState() {
    super.initState();

    _manufacturingBloc = context.read<ManufacturingBloc>();
    _dateFilterBloc = context.read<DateFilterBloc>();

    _event = GetProductionByOrganizationEvent(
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
          title: 'Production',
        ),
      ),
      body: BlocConsumer<ManufacturingBloc, ManufacturingState>(
        buildWhen: (previous, current) =>
            current is ProductionByOrganizationState,
        listener: (context, state) {
          if (state is ProductionByOrganizationFailure &&
              state.failure is NotFoundFailure) {
            dangerFlushbar(state.failure.message).show(context);
          }
        },
        builder: (context, state) {
          return switch (state) {
            ProductionByOrganizationLoading _ => const LoadingIndicator(),
            ProductionByOrganizationSuccess(:final datas) =>
              _SuccessWidget(datas: datas),
            ProductionByOrganizationFailure(:final failure)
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

  final List<(ThresholdEntity, ProductionByOrganizationEntity)> datas;

  @override
  Widget build(BuildContext context) {
    final manufacturingBloc = context.read<ManufacturingBloc>();
    final dateFilterBloc = context.read<DateFilterBloc>();
    final event = GetProductionByOrganizationEvent(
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
              itemBuilder: (context, index) => ProductionOrganizationCard(
                threshold: datas[index].$1,
                production: datas[index].$2,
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

class _NotFoundWidget extends StatelessWidget {
  const _NotFoundWidget();

  @override
  Widget build(BuildContext context) {
    final _manufacturingBloc = context.read<ManufacturingBloc>();
    final _dateFilterBloc = context.read<DateFilterBloc>();
    final _event = GetProductionByOrganizationEvent(
      startDate: _dateFilterBloc.startDate,
      endDate: _dateFilterBloc.endDate,
    );
    final datas = Constants.organizationIds
        .map((e) => e == 'K1'
            ? ProductionByOrganizationEntity.empty(e).copyWith(buildings: [
                ProductionBuildingEntity.empty('D1'),
                ProductionBuildingEntity.empty('D2'),
                ProductionBuildingEntity.empty('D3'),
              ])
            : ProductionByOrganizationEntity.empty(e).copyWith(buildings: [
                ProductionBuildingEntity.empty('IM2'),
                ProductionBuildingEntity.empty('QM2'),
                ProductionBuildingEntity.empty('XM2'),
                ProductionBuildingEntity.empty('CVS'),
              ]))
        .toList();

    return RefreshIndicator(
      onRefresh: () async => _manufacturingBloc.add(_event),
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
              itemBuilder: (context, index) => ProductionOrganizationCard(
                production: datas[index],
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
