import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:syncfusion_flutter_datepicker/datepicker.dart';

import '../../../../../common/widgets/app_bar_widget.dart';
import '../../../../../common/widgets/footer_widget.dart';
import '../../../../../core/configs/theme/app_colors.dart';
import '../../../../../core/shared/shared_methods.dart';
import '../../../../common/utils/map_color_util.dart';
import '../../../../core/domain/entities/threshold_entity.dart';
import '../../../../core/presentation/blocs/date_filter/date_filter_bloc.dart';
import '../../../auth/presentation/bloc/auth_bloc.dart';
import '../../domain/entities/production_by_organization_entity.dart';
import '../bloc/manufacturing_bloc.dart';
import '../widgets/production_building_widget.dart';

class ProductionPage extends StatefulWidget {
  const ProductionPage({super.key});

  @override
  State<ProductionPage> createState() => _ProductionPageState();
}

class _ProductionPageState extends State<ProductionPage> {
  late final ManufacturingBloc _manufacturingBloc;
  late final DateFilterBloc _dateFilterBloc;
  late final GetProductionByOrganizationEvent _getProductionByK1Event;
  late final GetProductionByOrganizationEvent _getProductionByK6Event;

  @override
  void initState() {
    super.initState();

    _manufacturingBloc = context.read<ManufacturingBloc>();
    _dateFilterBloc = context.read<DateFilterBloc>();

    _getProductionByK1Event = GetProductionByOrganizationEvent(
      organizationId: 'K1',
      startDate: _dateFilterBloc.state.startDate!,
      endDate: _dateFilterBloc.state.endDate!,
    );
    _getProductionByK6Event = GetProductionByOrganizationEvent(
      organizationId: 'K6',
      startDate: _dateFilterBloc.state.startDate!,
      endDate: _dateFilterBloc.state.endDate!,
    );

    _manufacturingBloc
      ..add(_getProductionByK1Event)
      ..add(_getProductionByK6Event);
  }

  void _onRangePicked(PickerDateRange range) {
    if (range.startDate == null || range.endDate == null) {
      return;
    }

    _dateFilterBloc.add(ChangeDate(
      startDate: range.startDate!,
      endDate: range.endDate!,
    ));

    _manufacturingBloc
      ..add(_getProductionByK1Event.copyWith(
        startDate: range.startDate,
        endDate: range.endDate,
      ))
      ..add(_getProductionByK6Event.copyWith(
        startDate: range.startDate,
        endDate: range.endDate,
      ));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(140),
        child: AppBarWidget(
          title: 'Production',
          fontSize: 20.sp,
          hasSwitch: false,
          hasBackButton: true,
          startDate: _dateFilterBloc.state.startDate!.toYmdFormat,
          endDate: _dateFilterBloc.state.endDate!.toYmdFormat,
          onWeeklySubmit: _onRangePicked,
          onMonthlySelectionChanged: _onRangePicked,
          onCustomSubmit: _onRangePicked,
          onBackButtonPressed: () => context.goNamed('dashboard'),
        ),
      ),
      body: MultiBlocListener(
        listeners: [
          BlocListener<AuthBloc, AuthState>(
            listener: (context, state) {
              if (state is TokenExpired) {
                context.goNamed('login');
              }
            },
          )
        ],
        child: BlocBuilder<ManufacturingBloc, ManufacturingState>(
          builder: (context, state) {
            if (state is ProductionByOrganizationLoading) {
              return const Center(
                child: CircularProgressIndicator(
                  color: AppColors.primaryPurple,
                ),
              );
            } else if (state is ProductionByOrganizationSuccess) {
              final [e1, e2] = state.productionByOrganization;
              final (k1Production, k6Production) =
                  e1.organizationId == 'K1' ? (e1, e2) : (e2, e1);
              final [e3, e4] = state.productionThreshold;
              final (k1ProductionThreshold, k6ProductionThreshold) =
                  e3.orgId == 'K1' ? (e3, e4) : (e4, e3);

              return RefreshIndicator(
                color: AppColors.primaryPurple,
                onRefresh: () async {
                  _manufacturingBloc
                    ..add(_getProductionByK1Event)
                    ..add(_getProductionByK6Event);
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
                              Padding(
                                padding: EdgeInsets.symmetric(vertical: 20.h),
                                child: Column(
                                  children: [
                                    ProductionOrganizationCardWidget(
                                      productionByOrganization: k1Production,
                                      productionThreshold:
                                          k1ProductionThreshold,
                                    ),
                                    SizedBox(height: 20.h),
                                    ProductionOrganizationCardWidget(
                                      productionByOrganization: k6Production,
                                      productionThreshold:
                                          k6ProductionThreshold,
                                    ),
                                  ],
                                ),
                              ),
                              const Spacer(),
                              const FooterWidget(
                                text:
                                    'Finishing production result by building or factory',
                              ),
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
      ),
    );
  }
}

class ProductionOrganizationCardWidget extends StatelessWidget {
  final ProductionByOrganizationEntity productionByOrganization;
  final ThresholdEntity productionThreshold;

  const ProductionOrganizationCardWidget({
    super.key,
    required this.productionByOrganization,
    required this.productionThreshold,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(
        horizontal: 10.w,
      ),
      padding: EdgeInsets.only(bottom: 10.h),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(
          color: AppColors.borderColor,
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
                productionByOrganization.buildings.first.rate,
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
                productionByOrganization.organizationId,
                style: const TextStyle(
                  fontSize: 16,
                  color: Colors.white,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
          ),
          SizedBox(height: 10.h),
          ...List.generate(productionByOrganization.buildings.length, (index) {
            final building = productionByOrganization.buildings[index];
            return Padding(
              padding: EdgeInsets.symmetric(
                horizontal: 10.w,
              ),
              child: ProductionBuildingWidget(
                building: building,
                productionThreshold: productionThreshold,
                onTap: () => context.goNamed(
                  'production-detail',
                  queryParameters: {
                    'orgId': productionByOrganization.organizationId,
                    'building': building.building,
                  },
                ),
              ),
            );
          }),
        ],
      ),
    );
  }
}
