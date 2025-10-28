import 'dart:developer';

import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:syncfusion_flutter_datepicker/datepicker.dart';

import '../../../../common/widgets/app_bar_widget.dart';
import '../../../../common/widgets/data_not_found.dart';
import '../../../../common/widgets/footer_widget.dart';
import '../../../../core/configs/constants/constants.dart';
import '../../../../core/error/failure.dart';
import '../../../../core/presentation/blocs/date_filter/date_filter_bloc.dart';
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
  late final DateFilterBloc _dateFilterBloc;
  late final HealthSafetyBloc _healthSafetyBloc;
  late final FetchNearMissDetailsEvent _fetchNearMissDetailsEvent;
  final _carouselController = CarouselSliderController();

  @override
  void initState() {
    super.initState();
    _dateFilterBloc = context.read<DateFilterBloc>();
    _healthSafetyBloc = context.read<HealthSafetyBloc>();
    _fetchNearMissDetailsEvent = FetchNearMissDetailsEvent(
      organizationId: widget.organizationId,
      startDate: _dateFilterBloc.startDate,
      endDate: _dateFilterBloc.endDate,
      location: widget.location,
    );
    _healthSafetyBloc.add(_fetchNearMissDetailsEvent);
  }

  void _onRangePicked(PickerDateRange range) {
    if (range.startDate == null || range.endDate == null) return;

    _dateFilterBloc.add(ChangeDateEvent(
      startDate: range.startDate!,
      endDate: range.endDate!,
    ));

    _healthSafetyBloc.add(_fetchNearMissDetailsEvent.copyWith(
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
          onBackButtonPressed: context.pop,
          onWeeklySubmit: _onRangePicked,
          onMonthlySelectionChanged: _onRangePicked,
          onCustomSubmit: _onRangePicked,
          title: 'Detail Information',
          hasSwitch: false,
          hasBackButton: true,
        ),
      ),
      body: BlocBuilder<HealthSafetyBloc, HealthSafetyState>(
        buildWhen: (previous, current) => current is FetchNearMissDetails,
        builder: (context, state) {
          if (state is FetchNearMissDetailsLoading) {
            return const Center(
              child: CircularProgressIndicator.adaptive(),
            );
          } else if (state is FetchNearMissDetailsLoaded) {
            final nearMissDetails = state.nearMissDetails;

            return RefreshIndicator(
              onRefresh: () async =>
                  _healthSafetyBloc.add(_fetchNearMissDetailsEvent.copyWith(
                startDate: _dateFilterBloc.startDate,
                endDate: _dateFilterBloc.endDate,
              )),
              child: CustomScrollView(
                slivers: [
                  SliverToBoxAdapter(
                    child: nearMissDetails.isEmpty
                        ? DataNotFound(
                            title:
                                '${widget.organizationId} - ${widget.location}',
                            message: 'No Data Near Miss',
                          ) 
                        : Container(
                            margin: EdgeInsets.all(15.dg),
                            decoration: BoxDecoration(
                              color: context.colors.cardSurface,
                              border: Border.all(
                                color: context.colors.borderColor,
                                width: 0.7,
                              ),
                              borderRadius: BorderRadius.circular(10.r),
                              boxShadow: cardBoxShadow,
                            ),
                            child: Column(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                _buildCardHeader(),
                                _buildNearMissDetail(nearMissDetails),
                                _buildSliderIndicator(nearMissDetails),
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
          } else if (state is FetchNearMissDetailsError) {
            if (state.failure is NotFoundFailure) {
              return RefreshIndicator(
                onRefresh: () async => _healthSafetyBloc
                  ..add(_fetchNearMissDetailsEvent.copyWith(
                    startDate: _dateFilterBloc.startDate,
                    endDate: _dateFilterBloc.endDate,
                  )),
                child: CustomScrollView(
                  slivers: [
                    SliverToBoxAdapter(
                      child: DataNotFound(
                        title: '${widget.organizationId} - ${widget.location}',
                        message: 'No Data Near Miss',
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
          } else {
            return const SizedBox.shrink();
          }
        },
      ),
    );
  }

  Padding _buildSliderIndicator(List<NearMissDetailsEntity> nearMissDetails) {
    return Padding(
      padding: EdgeInsets.only(bottom: 15.h),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        spacing: 3.w,
        children: List.generate(
          nearMissDetails.length > 5 ? 5 : nearMissDetails.length,
          (indicatorIndex) => BlocBuilder<HealthSafetyBloc, HealthSafetyState>(
            buildWhen: (previous, current) => current is DetailSliderIndexState,
            builder: (context, state) {
              final index = state is DetailSliderIndexState ? state.index : 0;
              return Container(
                width: 8.w,
                height: 8.h,
                decoration: BoxDecoration(
                  color: indicatorIndex == index
                      ? context.colors.primaryIdeasBlue
                      : context.colors.greyD0D0DB,
                  shape: BoxShape.circle,
                ),
              );
            },
          ),
        ),
      ),
    );
  }

  Widget _buildNearMissDetail(List<NearMissDetailsEntity> nearMissDetails) {
    return CarouselSlider(
      carouselController: _carouselController,
      items: List.generate(
        nearMissDetails.length,
        (index) {
          return NearMissDetailItemWidget(
            neaMiss: nearMissDetails[index],
          );
        },
      ),
      options: CarouselOptions(
        viewportFraction: 1,
        height: 400,
        onPageChanged: (index, reason) {
          log('index: $index');
          _healthSafetyBloc
              .add(UpdateNearMissDetailSliderIndex(newIndex: index));
        },
      ),
    );
  }

  Widget _buildCardHeader() {
    return Container(
      alignment: Alignment.centerLeft,
      padding: const EdgeInsets.symmetric(
        horizontal: 12,
        vertical: 6,
      ),
      decoration: BoxDecoration(
        border: Border.all(
          color: context.colors.borderColor,
          width: 0.7,
        ),
        borderRadius: const BorderRadius.vertical(
          top: Radius.circular(8),
        ),
        color: context.colors.cardColor,
      ),
      child: Text(
        '${widget.organizationId} - ${widget.location}',
        style: TextStyle(
          fontSize: 14,
          color: context.colors.onSurface,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}
