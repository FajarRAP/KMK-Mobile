import 'package:hive_ce_flutter/hive_flutter.dart';

import '../../features/customer_promise/data/models/bucket_model.dart';
import '../../features/customer_promise/data/models/first_time_through_category_model.dart';
import '../../features/customer_promise/data/models/first_time_through_model.dart';
import '../../features/customer_promise/data/models/group_model.dart';
import '../../features/customer_promise/data/models/quality_report_detail_model.dart';
import '../../features/customer_promise/data/models/quality_report_model.dart';
import '../../features/customer_promise/data/models/sustainability_detail_index_model.dart';
import '../../features/customer_promise/data/models/sustainability_detail_model.dart';
import '../../features/customer_promise/data/models/sustainability_model.dart';
import '../../features/customer_promise/domain/entities/bucket_entity.dart';
import '../../features/customer_promise/domain/entities/group_entity.dart';
import '../../features/customer_promise/domain/entities/quality_report_detail_entity.dart';
import '../../features/customer_promise/domain/entities/quality_report_entity.dart';
import '../../features/customer_promise/domain/entities/sustainability_detail_index_entity.dart';
import '../../features/dashboard/data/models/summary_model.dart';
import '../../features/health_and_safety/data/models/audit_compliance_detail_model.dart';
import '../../features/health_and_safety/data/models/audit_compliance_model.dart';
import '../../features/health_and_safety/data/models/audit_compliance_summary_model.dart';
import '../../features/health_and_safety/data/models/audit_finding_model.dart';
import '../../features/health_and_safety/data/models/daily_audit_compliance_model.dart';
import '../../features/health_and_safety/data/models/near_miss_by_org/near_miss_detail_model.dart';
import '../../features/health_and_safety/data/models/near_miss_by_org/near_miss_model.dart';
import '../../features/health_and_safety/domain/entities/audit_compliance_detail_entity.dart';
import '../../features/health_and_safety/domain/entities/audit_compliance_entity.dart';
import '../../features/health_and_safety/domain/entities/daily_audit_compliance_entity.dart';
import '../../features/health_and_safety/domain/entities/near_miss_by_org/near_miss_detail_entity.dart';
import '../../features/manufacturing/data/models/cost_budget_model.dart';
import '../../features/manufacturing/data/models/production_building_model.dart';
import '../../features/manufacturing/data/models/production_by_building_model.dart';
import '../../features/manufacturing/data/models/production_by_organization_model.dart';
import '../../features/manufacturing/data/models/setting_ratio_by_building_model.dart';
import '../../features/manufacturing/data/models/setting_ratio_by_organization_model.dart';
import '../../features/manufacturing/domain/entities/production_building_entity.dart';
import '../../features/manufacturing/domain/entities/setting_ratio_by_organization_entity.dart';
import '../data/models/threshold_model.dart';

@GenerateAdapters(
  [
    AdapterSpec<ThresholdModel>(),
    AdapterSpec<SummaryModel>(),

    // L1 Production
    AdapterSpec<ProductionByOrganizationModel>(),
    AdapterSpec<ProductionBuildingModel>(),
    // L2 Production
    AdapterSpec<ProductionByBuildingModel>(),
    // L1 Setting Ratio,
    AdapterSpec<SettingRatioByOrganizationModel>(),
    AdapterSpec<SettingRatioBuildingModel>(),
    // L2 Setting Ratio,
    AdapterSpec<SettingRatioByBuildingModel>(),
    // L1 & L2 Cost Budget
    AdapterSpec<CostBudgetModel>(),

    // L1 First Time Through
    AdapterSpec<FirstTimeThroughModel>(),
    AdapterSpec<QualityReportModel>(),
    AdapterSpec<QualityReportDetailModel>(),
    // L2 First Time Through
    AdapterSpec<FirstTimeThroughCategoryModel>(),
    // L1 Sustainability
    AdapterSpec<SustainabilityModel>(),
    AdapterSpec<BucketModel>(),
    AdapterSpec<GroupModel>(),
    // L2 Sustainability
    AdapterSpec<SustainabilityDetailModel>(),
    AdapterSpec<SustainabilityDetailIndexModel>(),
    // L1 NearMiss
    AdapterSpec<NearMissDetailModel>(),
    AdapterSpec<NearMissModel>(),
    // L1 Audit Compliance
    AdapterSpec<AuditComplianceSummaryModel>(),
    AdapterSpec<DailyAuditComplianceModel>(),
    AdapterSpec<AuditComplianceModel>(),
    AdapterSpec<AuditComplianceDetailModel>(),
    // L2 Audit Compliance (Findings)
    AdapterSpec<AuditFindingModel>(),
  ],
)
part 'hive_adapters.g.dart';
