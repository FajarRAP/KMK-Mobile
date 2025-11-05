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
  late final CarouselSliderController _carouselController;
  var _currentIndex = 0;

  @override
  void initState() {
    super.initState();
    _carouselController = CarouselSliderController();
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
          }

          if (state is FetchNearMissDetailsLoaded) {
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
                            decoration: BoxDecoration(
                              color: context.colors.cardSurface,
                              border: Border.all(
                                color: context.colors.borderColor,
                                width: 0.7,
                              ),
                              borderRadius: BorderRadius.circular(10.r),
                              boxShadow: cardBoxShadow,
                            ),
                            margin: EdgeInsets.all(15.dg),
                            child: Column(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                _Header(
                                  title:
                                      '${widget.organizationId} - ${widget.location}',
                                  updates: state
                                      .nearMissDetails[_currentIndex].updates,
                                ),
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
          }

          if (state is FetchNearMissDetailsError &&
              state.failure is NotFoundFailure) {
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
          }

          return const SizedBox.shrink();
        },
      ),
    );
  }

  Widget _buildSliderIndicator(List<NearMissDetailsEntity> nearMissDetails) {
    return Padding(
      padding: EdgeInsets.only(bottom: 15.h),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        spacing: 3.w,
        children: List.generate(
          nearMissDetails.length > 5 ? 5 : nearMissDetails.length,
          (indicatorIndex) => Container(
            width: 8.w,
            height: 8.h,
            decoration: BoxDecoration(
              color: indicatorIndex == _currentIndex
                  ? context.colors.primaryIdeasBlue
                  : context.colors.greyD0D0DB,
              shape: BoxShape.circle,
            ),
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
        (index) => NearMissDetailItemWidget(neaMiss: nearMissDetails[index]),
      ),
      options: CarouselOptions(
        viewportFraction: 1,
        height: 300,
        onPageChanged: (index, reason) => setState(() => _currentIndex = index),
      ),
    );
  }
}

class _Header extends StatelessWidget {
  const _Header({
    required this.title,
    required this.updates,
  });

  final String title;
  final String updates;

  @override
  Widget build(BuildContext context) {
    return Container(
      alignment: Alignment.centerLeft,
      padding: const EdgeInsets.symmetric(
        horizontal: 12,
        vertical: 6,
      ),
      decoration: BoxDecoration(
        border: Border(
          bottom: BorderSide(
            color: context.colors.borderColor,
            width: 0.7,
          ),
        ),
        borderRadius: const BorderRadius.vertical(
          top: Radius.circular(8),
        ),
        color: context.colors.cardColor,
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            title,
            style: TextStyle(
              fontSize: 14,
              color: context.colors.onSurface,
              fontWeight: FontWeight.w600,
            ),
          ),
          GestureDetector(
            onTap: () => showDialog(
              context: context,
              builder: (dialogContext) => _UpdatesDialog(updates: updates),
            ),
            child: const Icon(Icons.more_horiz),
          ),
        ],
      ),
    );
  }
}

class _UpdatesDialog extends StatelessWidget {
  const _UpdatesDialog({required this.updates});

  final String updates;

  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: Colors.transparent,
      insetPadding: const EdgeInsets.symmetric(horizontal: 20),
      child: Stack(
        children: [
          Container(
            constraints: const BoxConstraints(
              minWidth: double.infinity,
              minHeight: 600,
            ),
            margin: const EdgeInsets.only(top: 34),
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              border: Border.all(
                color: context.colors.borderColor,
                width: 0.7,
              ),
              borderRadius: BorderRadius.circular(10),
              boxShadow: cardBoxShadow,
              color: context.colors.cardColor,
            ),
            child: Scrollbar(
              thickness: 8,
              radius: const Radius.circular(8),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Updates',
                    style: TextStyle(
                      color: context.colors.softGreyColor,
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    updates,
                    style: TextStyle(
                      color: context.colors.blackKMK,
                      fontSize: 14,
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                ],
              ),
            ),
          ),
          Positioned(
            top: 0,
            right: 0,
            child: GestureDetector(
              onTap: context.pop,
              child: Container(
                width: 24,
                height: 24,
                decoration: BoxDecoration(
                  color: context.colors.cardSurface,
                  shape: BoxShape.circle,
                ),
                child: const Icon(Icons.close_rounded, size: 20),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
