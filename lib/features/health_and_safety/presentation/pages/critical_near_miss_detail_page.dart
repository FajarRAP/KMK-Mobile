import 'dart:developer';

import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:syncfusion_flutter_datepicker/datepicker.dart';

import '../../../../common/widgets/app_bar_widget.dart';
import '../../../../common/widgets/footer_widget.dart';
import '../../../../core/configs/theme/app_colors.dart';
import '../../../../core/shared/shared_methods.dart';
import '../../domain/entities/near_miss_details/near_miss_detail_entity.dart';
import '../bloc/health_safety_bloc.dart';
import '../widgets/near_miss_detail_item_widget.dart';

class CriticalNearMissDetailPage extends StatefulWidget {
  const CriticalNearMissDetailPage({
    super.key,
    required this.organizationId,
    required this.location,
  });

  final String organizationId;
  final String location;

  @override
  State<CriticalNearMissDetailPage> createState() =>
      _CriticalNearMissDetailPageState();
}

class _CriticalNearMissDetailPageState
    extends State<CriticalNearMissDetailPage> {
  late final HealthSafetyBloc _healthSafetyBloc;
  late final FetchNearMissDetailsEvent _fetchNearMissDetailsEvent;
  final _carouselController = CarouselSliderController();

  @override
  void initState() {
    super.initState();
    _healthSafetyBloc = context.read<HealthSafetyBloc>();
    _fetchNearMissDetailsEvent = FetchNearMissDetailsEvent(
      organizationId: widget.organizationId,
      startDate: _healthSafetyBloc.startDate,
      endDate: _healthSafetyBloc.endDate,
      location: widget.location,
    );
    ;
    _healthSafetyBloc..add(_fetchNearMissDetailsEvent);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(140),
        child: AppBarWidget(
          onBackButtonPressed: context.pop,
          onWeeklySubmit: (dateRange) => onRangePicked(context, dateRange),
          onMonthlySelectionChanged: (dateRange) =>
              onRangePicked(context, dateRange),
          onCustomSubmit: (dateRange) => onRangePicked(context, dateRange),
          startDate: _healthSafetyBloc.startDate.toYmdFormat,
          endDate: _healthSafetyBloc.endDate.toYmdFormat,
          title: 'Detail Information',
          hasSwitch: false,
          hasBackButton: true,
        ),
      ),
      body: BlocConsumer<HealthSafetyBloc, HealthSafetyState>(
        listener: (context, state) {
          if (state is TokenExpiredHealthSafetyState) {
            context.goNamed('login');
          }
        },
        buildWhen: (previous, current) => current is FetchNearMissDetails,
        builder: (context, state) {
          if (state is FetchNearMissDetailsLoading) {
            return const Center(
              child: CircularProgressIndicator.adaptive(
                valueColor: AlwaysStoppedAnimation(AppColors.primaryPurple),
              ),
            );
          } else if (state is FetchNearMissDetailsLoaded) {
            final nearMissDetails = state.nearMissDetails;

            return RefreshIndicator(
              onRefresh: () async =>
                  _healthSafetyBloc..add(_fetchNearMissDetailsEvent),
              child: CustomScrollView(
                slivers: [
                  SliverToBoxAdapter(
                    child: Container(
                      margin: EdgeInsets.all(15.dg),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(10.r),
                        boxShadow: [
                          BoxShadow(
                            blurRadius: 25.r,
                            color: Colors.black.withValues(alpha: 0.2),
                          ),
                          BoxShadow(
                            blurRadius: 10.r,
                            color: Colors.black.withValues(alpha: 0.05),
                          )
                        ],
                      ),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          _buildCardHeader(),
                          _buildNearMissDetail([]),
                          _buildSliderIndicator(),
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
          } /* else if (state is FetchNearMissDetailsError) {
            if (state.message == 'Data not found.') {
              return RefreshIndicator(
                onRefresh: () async =>
                    _healthSafetyBloc..add(_fetchNearMissDetailsEvent),
                child: CustomScrollView(
                  slivers: [
                    SliverToBoxAdapter(
                      child: ItemNotFoundWidget(
                        organizationId: widget.organizationId,
                        category: widget.location,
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
            } else {
              return const SizedBox.shrink();
            }
          } */
          else {
            // return const SizedBox.shrink();
            return CustomScrollView(
              slivers: [
                SliverToBoxAdapter(
                  child: Container(
                    margin: EdgeInsets.all(15.dg),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(10.r),
                      boxShadow: [
                        BoxShadow(
                          blurRadius: 25.r,
                          color: Colors.black.withValues(alpha: 0.2),
                        ),
                        BoxShadow(
                          blurRadius: 10.r,
                          color: Colors.black.withValues(alpha: 0.05),
                        )
                      ],
                    ),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        _buildCardHeader(),
                        _buildNearMissDetail([]),
                        _buildSliderIndicator(),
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
            );
          }
        },
      ),
    );
  }

  Padding _buildSliderIndicator() {
    return Padding(
      padding: EdgeInsets.only(bottom: 15.h),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        spacing: 3.w,
        children: List.generate(
          5,
          (indicatorIndex) => BlocBuilder<HealthSafetyBloc, HealthSafetyState>(
            buildWhen: (previous, current) => current is DetailSliderIndexState,
            builder: (context, state) {
              final index = state is DetailSliderIndexState ? state.index : 0;
              return Container(
                width: 8.w,
                height: 8.h,
                decoration: BoxDecoration(
                  color: indicatorIndex == index
                      ? AppColors.primaryIdeasBlue
                      : AppColors.greyD0D0DB,
                  shape: BoxShape.circle,
                ),
              );
            },
          ),
        ),
      ),
    );
  }

  CarouselSlider _buildNearMissDetail(
      List<NearMissDetailEntity> nearMissDetails) {
    return CarouselSlider(
      carouselController: _carouselController,
      // items: nearMissDetails.map(
      //   (nearMissDetail) {
      //     return const NearMissDetailItemWidget();
      //   },
      // ).toList(),
      items: [
        NearMissDetailItemWidget(),
        NearMissDetailItemWidget(),
        NearMissDetailItemWidget(),
        NearMissDetailItemWidget(),
        NearMissDetailItemWidget(),
      ],
      options: CarouselOptions(
        viewportFraction: 1,
        onPageChanged: (index, reason) {
          log('index: $index');
          _healthSafetyBloc
              .add(UpdateNearMissDetailSliderIndex(newIndex: index));
        },
      ),
    );
  }

  Container _buildCardHeader() {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(10.r),
        ),
        color: AppColors.greenKMK,
      ),
      padding: EdgeInsets.symmetric(
        horizontal: 10.w,
        vertical: 4.h,
      ),
      width: double.infinity,
      child: Text(
        '${widget.organizationId} - ${widget.location}',
        style: const TextStyle(
          color: Colors.white,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }

  void onRangePicked(BuildContext context, PickerDateRange range) {
    if (range.startDate == null || range.endDate == null) {
      return;
    }

    setState(() {
      _healthSafetyBloc.startDate = range.startDate!;
      _healthSafetyBloc.endDate = range.endDate!;
    });

    _healthSafetyBloc
      ..add(_fetchNearMissDetailsEvent.copyWith(
        startDate: _healthSafetyBloc.startDate,
        endDate: _healthSafetyBloc.endDate,
      ));
  }
}
