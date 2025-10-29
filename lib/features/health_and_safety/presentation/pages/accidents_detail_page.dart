import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:syncfusion_flutter_datepicker/datepicker.dart';

import '../../../../../common/widgets/app_bar_widget.dart';
import '../../../../../common/widgets/custom_card_widget.dart';
import '../../../../../common/widgets/footer_widget.dart';
import '../../../../../core/configs/theme/app_colors.dart';
import '../../../../../core/shared/shared_methods.dart';
import '../../../../common/widgets/data_not_found.dart';
import '../../../../core/presentation/blocs/date_filter/date_filter_bloc.dart';
import '../bloc/health_safety_bloc.dart';
import '../widgets/accidents_detail_widget.dart';

class AccidentsDetailPage extends StatefulWidget {
  const AccidentsDetailPage({
    super.key,
    required this.organizationId,
    required this.location,
  });

  final String organizationId;
  final String location;

  @override
  State<AccidentsDetailPage> createState() => _AccidentsDetailPageState();
}

class _AccidentsDetailPageState extends State<AccidentsDetailPage> {
  late final DateFilterBloc _dateFilterBloc;
  late final HealthSafetyBloc _healthSafetyBloc;
  late final GetAccidentsDetailsEvent _getAccidentsDetailsEvent;

  @override
  void initState() {
    super.initState();

    _dateFilterBloc = context.read<DateFilterBloc>();
    _healthSafetyBloc = context.read<HealthSafetyBloc>();

    _getAccidentsDetailsEvent = GetAccidentsDetailsEvent(
      organizationId: widget.organizationId,
      startDate: _dateFilterBloc.startDate,
      endDate: _dateFilterBloc.endDate,
      location: widget.location,
    );

    _healthSafetyBloc.add(_getAccidentsDetailsEvent);
  }

  void _onRangePicked(PickerDateRange range) {
    if (range.startDate == null || range.endDate == null) return;

    _dateFilterBloc.add(ChangeDateEvent(
      startDate: range.startDate!,
      endDate: range.endDate!,
    ));

    _healthSafetyBloc.add(_getAccidentsDetailsEvent.copyWith(
      startDate: range.startDate,
      endDate: range.startDate,
    ));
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
      body: BlocBuilder<HealthSafetyBloc, HealthSafetyState>(
        builder: (context, state) {
          if (state is GetAccidentsDetailsLoading) {
            return const Center(
              child: CircularProgressIndicator.adaptive(),
            );
          }

          if (state is GetAccidentsDetailsSuccess) {
            final accidentsDetails = state.accidentsDetails;

            return RefreshIndicator(
              onRefresh: () async =>
                  _healthSafetyBloc.add(_getAccidentsDetailsEvent.copyWith(
                startDate: _dateFilterBloc.startDate,
                endDate: _dateFilterBloc.endDate,
              )),
              child: CustomScrollView(
                slivers: [
                  const SliverToBoxAdapter(child: SizedBox(height: 20)),
                  SliverPadding(
                    padding: const EdgeInsets.symmetric(horizontal: 10),
                    sliver: SliverToBoxAdapter(
                      child: accidentsDetails.isEmpty
                          ? DataNotFound(
                              title:
                                  '${widget.organizationId} - ${widget.location}',
                              message: 'No Data Near Miss',
                            )
                          : CustomCardWidget(
                              isDetailCard: true,
                              title:
                                  '${widget.organizationId} - ${widget.location.toTitleCase} - Accidents',
                              color: AppColors.redKMK,
                              children: List.generate(
                                accidentsDetails.length,
                                (index) {
                                  final accidentDetail =
                                      accidentsDetails[index];

                                  return AccidentsDetailWidget(
                                    accidentsDetail: accidentDetail,
                                  );
                                },
                              ),
                            ),
                    ),
                  ),
                  const SliverToBoxAdapter(child: SizedBox(height: 20)),
                  const SliverFillRemaining(
                    hasScrollBody: false,
                    child: Align(
                      alignment: Alignment.bottomCenter,
                      child: FooterWidget(text: '-'),
                    ),
                  )
                ],
              ),
            );
          }

          if (state is GetAccidentsDetailsFailure) {
            return RefreshIndicator(
              onRefresh: () async =>
                  _healthSafetyBloc.add(_getAccidentsDetailsEvent.copyWith(
                startDate: _dateFilterBloc.startDate,
                endDate: _dateFilterBloc.endDate,
              )),
              child: CustomScrollView(
                slivers: [
                  SliverToBoxAdapter(
                    child: DataNotFound(
                      title:
                          '${widget.organizationId} - ${widget.location.toTitleCase}',
                      message: 'No Data Accidents',
                    ),
                  ),
                  // SliverPadding(
                  //   padding: const EdgeInsets.symmetric(horizontal: 10),
                  //   sliver: SliverToBoxAdapter(
                  //     child: CustomCardWidget(
                  //       title:
                  //           '${widget.organizationId} - ${widget.location.toTitleCase} - Accidents',
                  //       color: context.colors.greyKMK,
                  //       children: const [AccidentsDetailEmptyWidget()],
                  //     ),
                  //   ),
                  // ),
                  const SliverToBoxAdapter(child: SizedBox(height: 20)),
                  const SliverFillRemaining(
                    hasScrollBody: false,
                    child: Align(
                      alignment: Alignment.bottomCenter,
                      child: FooterWidget(text: '-'),
                    ),
                  )
                ],
              ),
            );
          }

          return const SizedBox();
        },
      ),
    );
  }
}
