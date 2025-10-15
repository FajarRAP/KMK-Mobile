import 'package:hive_ce_flutter/hive_flutter.dart';

import '../../features/customer_promise/data/models/first_time_through_model.dart';
import '../../features/customer_promise/data/models/quality_report_detail_model.dart';
import '../../features/customer_promise/data/models/quality_report_model.dart';
import '../../features/customer_promise/domain/entities/quality_report_detail_entity.dart';
import '../../features/customer_promise/domain/entities/quality_report_entity.dart';
import '../data/models/threshold_model.dart';

@GenerateAdapters(
  [
    AdapterSpec<ThresholdModel>(),
    AdapterSpec<FirstTimeThroughModel>(),
    AdapterSpec<QualityReportModel>(),
    AdapterSpec<QualityReportDetailModel>(),
  ],
)
part 'hive_adapters.g.dart';
