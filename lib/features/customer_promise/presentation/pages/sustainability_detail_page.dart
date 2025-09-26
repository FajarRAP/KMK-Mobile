import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:syncfusion_flutter_datepicker/datepicker.dart';

import '../../../../common/widgets/app_bar_widget.dart';
import '../../../../common/widgets/data_not_found.dart';
import '../../../../common/widgets/footer_widget.dart';
import '../../../../core/configs/theme/app_colors.dart';
import '../../../../core/error/failure.dart';
import '../../../../core/shared/shared_methods.dart';
import '../bloc/customer_promise_bloc.dart';
import '../widgets/sustainability_detail/compliance_content.dart';
import '../widgets/sustainability_detail/cosma_content.dart';
import '../widgets/sustainability_detail/other_content.dart';

class SustainabilityDetailPage extends StatefulWidget {
  const SustainabilityDetailPage({
    super.key,
    required this.organizationId,
    required this.bucketName,
    required this.groupName,
  });

  final String organizationId;
  final String bucketName;
  final String groupName;

  @override
  State<SustainabilityDetailPage> createState() =>
      _SustainabilityDetailPageState();
}

class _SustainabilityDetailPageState extends State<SustainabilityDetailPage> {
  late final CustomerPromiseBloc _customerPromiseBloc;
  late final FetchSustainabilityDetailEvent _event;

  @override
  void initState() {
    super.initState();
    _customerPromiseBloc = context.read<CustomerPromiseBloc>();
    _event = FetchSustainabilityDetailEvent(
      organizationId: widget.organizationId,
      startDate: DateTime(2025, 5, 1),
      endDate: DateTime(2025, 5, 31),
      bucketName: widget.bucketName,
      groupName: widget.groupName,
    );
    _customerPromiseBloc.add(_event);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(140),
        child: AppBarWidget(
          onBackButtonPressed: context.pop,
          onWeeklySubmit: onRangePicked,
          onMonthlySelectionChanged: onRangePicked,
          onCustomSubmit: onRangePicked,
          startDate: _customerPromiseBloc.startDate.toYmdFormat,
          endDate: _customerPromiseBloc.endDate.toYmdFormat,
          hasBackButton: true,
          hasSwitch: false,
          title: 'Detail Information',
        ),
      ),
      body: BlocBuilder<CustomerPromiseBloc, CustomerPromiseState>(
        bloc: _customerPromiseBloc,
        buildWhen: (previous, current) => current is FetchSustainabilityDetail,
        builder: (context, state) {
          if (state is FetchSustainabilityDetailLoading) {
            return const Center(
              child: CircularProgressIndicator.adaptive(),
            );
          }

          if (state is FetchSustainabilityDetailLoaded) {
            return RefreshIndicator(
              onRefresh: () async => _customerPromiseBloc.add(_event),
              child: CustomScrollView(
                slivers: [
                  SliverToBoxAdapter(
                    child: Container(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(10),
                        border: Border.all(color: AppColors.borderColor),
                        color: Colors.white,
                      ),
                      margin: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 20,
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Padding(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 10,
                              vertical: 4,
                            ),
                            child: Text(
                              '${widget.organizationId} - ${widget.groupName}',
                              style: const TextStyle(
                                color: AppColors.blackKMK,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                          const Divider(
                            height: 1,
                            color: AppColors.borderColor,
                          ),
                          const SizedBox(height: 15),
                          switch (widget.groupName) {
                            'COSMA' => CosmaContent(
                                sustainabilityDetails:
                                    state.sustainabilityDetails,
                              ),
                            'Compliance' => ComplianceContent(
                                sustainabilityDetails:
                                    state.sustainabilityDetails,
                              ),
                            _ => OtherContent(
                                groupName: widget.groupName,
                                sustainabilityDetails:
                                    state.sustainabilityDetails,
                              ),
                          },
                          const SizedBox(height: 15),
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

          if (state is FetchSustainabilityDetailError &&
              state.failure is NotFoundFailure) {
            return DataNotFound(message: state.failure.message);
          }

          return const SizedBox();
        },
      ),
    );
  }

  void onRangePicked(PickerDateRange range) {
    if (range.startDate == null || range.endDate == null) {
      return;
    }

    setState(() {
      _customerPromiseBloc.startDate = range.startDate!;
      _customerPromiseBloc.endDate = range.endDate!;
    });

    _customerPromiseBloc.add(_event.copyWith(
      startDate: _customerPromiseBloc.startDate,
      endDate: _customerPromiseBloc.endDate,
    ));
  }
}
