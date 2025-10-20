import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:syncfusion_flutter_datepicker/datepicker.dart';

import '../../../../../common/widgets/app_bar_widget.dart';
import '../../../../../common/widgets/custom_card_widget.dart';
import '../../../../../common/widgets/footer_widget.dart';
import '../../../../../core/presentation/blocs/date_filter/date_filter_bloc.dart';
import '../../../../core/error/failure.dart';
import '../../../../core/shared/shared_methods.dart';
import '../bloc/health_safety_bloc.dart';
import '../utils/accidents_util.dart';
import '../widgets/accidents_severity_status_widget.dart';
import '../widgets/accidents_severity_table_widget.dart';

class AccidentsPage extends StatefulWidget {
  const AccidentsPage({super.key});

  @override
  State<AccidentsPage> createState() => _AccidentsPageState();
}

class _AccidentsPageState extends State<AccidentsPage> {
  late final DateFilterBloc _dateFilterBloc;
  late final HealthSafetyBloc _healthSafetyBloc;
  late final GetAccidentsByOrganizationEvent _getAccidentsByOrganizationEvent;

  @override
  void initState() {
    super.initState();

    _dateFilterBloc = context.read<DateFilterBloc>();
    _healthSafetyBloc = context.read<HealthSafetyBloc>();

    _getAccidentsByOrganizationEvent = GetAccidentsByOrganizationEvent(
      startDate: _dateFilterBloc.startDate,
      endDate: _dateFilterBloc.endDate,
    );

    _healthSafetyBloc.add(_getAccidentsByOrganizationEvent);
  }

  void _onRangePicked(PickerDateRange range) {
    if (range.startDate == null || range.endDate == null) return;

    _dateFilterBloc.add(ChangeDateEvent(
      startDate: range.startDate!,
      endDate: range.endDate!,
    ));

    _healthSafetyBloc.add(_getAccidentsByOrganizationEvent.copyWith(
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
          title: 'Accidents',
          hasSwitch: false,
          hasBackButton: true,
          onWeeklySubmit: _onRangePicked,
          onMonthlySelectionChanged: _onRangePicked,
          onCustomSubmit: _onRangePicked,
          onBackButtonPressed: context.pop,
        ),
      ),
      body: BlocConsumer<HealthSafetyBloc, HealthSafetyState>(
        listener: (context, state) {
          if (state is GetAccidentsByOrganizationFailure) {
            if (state.failure is NotFoundFailure) {
              showCustomSnackbar(context, 'Data Not Found');
            } else {
              showCustomSnackbar(context, state.failure.message);
            }
          }
        },
        builder: (context, state) {
          if (state is GetAccidentsByOrganizationLoading) {
            return const Center(
              child: CircularProgressIndicator.adaptive(),
            );
          } else if (state is GetAccidentsByOrganizationSuccess) {
            final k1Accidents = state.allAccidents['K1'];
            final k6Accidents = state.allAccidents['K6'];
            final k1Threshold = state.allThresholds['K1'];
            final k6Threshold = state.allThresholds['K6'];

            return LayoutBuilder(
              builder: (context, constraints) {
                return RefreshIndicator(
                  onRefresh: () async => _healthSafetyBloc
                      .add(_getAccidentsByOrganizationEvent.copyWith(
                    startDate: _dateFilterBloc.startDate,
                    endDate: _dateFilterBloc.startDate,
                  )),
                  child: SingleChildScrollView(
                    child: ConstrainedBox(
                      constraints: BoxConstraints(
                        minHeight: constraints.maxHeight,
                      ),
                      child: Padding(
                        padding: EdgeInsets.fromLTRB(10.w, 20.h, 10.w, 0),
                        child: Column(
                          spacing: 20.h,
                          children: [
                            CustomCardWidget(
                              title: 'K1',
                              color: AccidentsUtil.mapBucketColor(
                                context,
                                k1Accidents!,
                                k1Threshold!,
                              ),
                              children: [
                                AccidentsSeverityStatusWidget(
                                  medium: k1Accidents.medium,
                                  serious: k1Accidents.serious,
                                  fatality: k1Accidents.fatality,
                                ),
                                AccidentsSeverityTableWidget(
                                  orgId: 'K1',
                                  details: k1Accidents.details,
                                ),
                              ],
                            ),
                            CustomCardWidget(
                              title: 'K6',
                              color: AccidentsUtil.mapBucketColor(
                                context,
                                k6Accidents!,
                                k6Threshold!,
                              ),
                              children: [
                                AccidentsSeverityStatusWidget(
                                  medium: k1Accidents.medium,
                                  serious: k1Accidents.serious,
                                  fatality: k1Accidents.fatality,
                                ),
                                AccidentsSeverityTableWidget(
                                  orgId: 'K6',
                                  details: k6Accidents.details,
                                ),
                              ],
                            ),
                            // const Spacer(),
                            const FooterWidget(text: '-'),
                          ],
                        ),
                      ),
                    ),
                  ),
                );
              },
            );
          }

          return const SizedBox();
        },
      ),
    );
  }
}
