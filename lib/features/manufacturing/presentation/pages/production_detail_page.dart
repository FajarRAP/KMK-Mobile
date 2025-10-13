import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:syncfusion_flutter_datepicker/datepicker.dart';

import '../../../../../common/widgets/app_bar_widget.dart';
import '../../../../../common/widgets/footer_widget.dart';
import '../../../../../core/shared/shared_methods.dart';
import '../../../../common/utils/map_color_util.dart';
import '../../../../core/presentation/blocs/date_filter/date_filter_bloc.dart';
import '../bloc/manufacturing_bloc.dart';
import '../widgets/production_by_building_card_widget.dart';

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
          if (state is ProductionByBuildingFailure) {
            showCustomSnackbar(context, state.failure.message);
          }
        },
        buildWhen: (previous, current) => current is ProductionByBuildingState,
        builder: (context, state) {
          if (state is ProductionByBuildingLoading) {
            return const Center(
              child: CircularProgressIndicator.adaptive(),
            );
          } else if (state is ProductionByBuildingSuccess) {
            final productionByBuilding = state.productionByBuilding;
            final productionThreshold = state.productionThreshold;

            return RefreshIndicator(
              onRefresh: () async {
                _manufacturingBloc.add(_getProductionByBuildingEvent.copyWith(
                  startDate: _dateFilterBloc.startDate,
                  endDate: _dateFilterBloc.endDate,
                ));
              },
              child: LayoutBuilder(
                builder: (context, constraints) {
                  return SingleChildScrollView(
                    child: ConstrainedBox(
                      constraints: BoxConstraints(
                        minHeight: constraints.maxHeight,
                      ),
                      child: IntrinsicHeight(
                        child: Column(
                          children: [
                            Container(
                              margin: EdgeInsets.symmetric(
                                horizontal: 10.w,
                                vertical: 20.h,
                              ),
                              padding: const EdgeInsets.only(bottom: 10),
                              decoration: BoxDecoration(
                                color: context.colors.primaryBackgroundColor,
                                border: Border.all(
                                  color: context.colors.borderColor,
                                  width: 0.7,
                                ),
                                borderRadius: BorderRadius.circular(8),
                                boxShadow: [
                                  BoxShadow(
                                    offset: const Offset(0, 4),
                                    color: Colors.black.withValues(alpha: 0.07),
                                    blurRadius: 50,
                                  ),
                                ],
                              ),
                              child: Column(
                                children: [
                                  Container(
                                    height: 35,
                                    padding: const EdgeInsets.only(left: 12),
                                    decoration: BoxDecoration(
                                      color: MapColorUtil.mapColor(
                                        context,
                                        productionByBuilding.first.rate,
                                        productionThreshold,
                                      ),
                                      borderRadius: const BorderRadius.only(
                                        topLeft: Radius.circular(8),
                                        topRight: Radius.circular(8),
                                      ),
                                    ),
                                    child: Align(
                                      alignment: Alignment.centerLeft,
                                      child: Text(
                                        '${widget.orgId} - ${widget.building}',
                                        style: const TextStyle(
                                          fontSize: 16,
                                          color: Colors.white,
                                          fontWeight: FontWeight.w500,
                                          letterSpacing: -0.02,
                                        ),
                                      ),
                                    ),
                                  ),
                                  ...List.generate(productionByBuilding.length,
                                      (index) {
                                    return Padding(
                                      padding: EdgeInsets.symmetric(
                                        horizontal: 10.w,
                                      ),
                                      child: ProductionByBuildingCardWidget(
                                        productionByBuilding:
                                            productionByBuilding[index],
                                        productionThreshold:
                                            productionThreshold,
                                      ),
                                    );
                                  }),
                                ],
                              ),
                            ),
                            const Spacer(),
                            const FooterWidget(text: '-'),
                          ],
                        ),
                      ),
                    ),
                  );
                },
              ),
            );
          }

          return const SizedBox();
        },
      ),
    );
  }

  void _onRangePicked(PickerDateRange range) {
    if (range.startDate == null || range.endDate == null) {
      return;
    }

    _dateFilterBloc.add(ChangeDate(
      startDate: range.startDate!,
      endDate: range.endDate!,
    ));

    _manufacturingBloc.add(_getProductionByBuildingEvent.copyWith(
      startDate: range.startDate,
      endDate: range.endDate,
    ));
  }
}
