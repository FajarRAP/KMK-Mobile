import 'package:hive_ce_flutter/hive_flutter.dart';

import '../../features/customer_promise/data/models/bucket_model.dart';
import '../../features/customer_promise/data/models/cost_defect_details_detail_model.dart';
import '../../features/customer_promise/data/models/cost_defect_details_line_model.dart';
import '../../features/customer_promise/data/models/cost_defect_details_model.dart';
import '../../features/customer_promise/data/models/cost_defect_organization_detail_model.dart';
import '../../features/customer_promise/data/models/cost_defect_organization_model.dart';
import '../../features/customer_promise/data/models/cost_defect_qc_accuracy_detail_model.dart';
import '../../features/customer_promise/data/models/cost_defect_qc_accuracy_line_model.dart';
import '../../features/customer_promise/data/models/cost_defect_qc_accuracy_model.dart';
import '../../features/customer_promise/data/models/cost_defect_qc_detection_detail_model.dart';
import '../../features/customer_promise/data/models/cost_defect_qc_detection_line_model.dart';
import '../../features/customer_promise/data/models/cost_defect_qc_detection_model.dart';
import '../../features/customer_promise/data/models/costing_mi_score_model.dart';
import '../../features/customer_promise/data/models/first_time_through_category_model.dart';
import '../../features/customer_promise/data/models/first_time_through_model.dart';
import '../../features/customer_promise/data/models/group_model.dart';
import '../../features/customer_promise/data/models/on_time_production_detail_model.dart';
import '../../features/customer_promise/data/models/on_time_production_issue_model.dart';
import '../../features/customer_promise/data/models/on_time_production_model.dart';
import '../../features/customer_promise/data/models/quality_report_detail_model.dart';
import '../../features/customer_promise/data/models/quality_report_model.dart';
import '../../features/customer_promise/data/models/sustainability_detail_index_model.dart';
import '../../features/customer_promise/data/models/sustainability_detail_model.dart';
import '../../features/customer_promise/data/models/sustainability_model.dart';
import '../../features/customer_promise/domain/entities/bucket_entity.dart';
import '../../features/customer_promise/domain/entities/cost_defect_details_detail_entity.dart';
import '../../features/customer_promise/domain/entities/cost_defect_details_line_entity .dart';
import '../../features/customer_promise/domain/entities/cost_defect_organization_detail_entity.dart';
import '../../features/customer_promise/domain/entities/cost_defect_qc_accuracy_detail_entity.dart';
import '../../features/customer_promise/domain/entities/cost_defect_qc_accuracy_line_entity .dart';
import '../../features/customer_promise/domain/entities/cost_defect_qc_detection_detail_entity.dart';
import '../../features/customer_promise/domain/entities/cost_defect_qc_detection_line_entity.dart';
import '../../features/customer_promise/domain/entities/group_entity.dart';
import '../../features/customer_promise/domain/entities/on_time_production_detail_entity.dart';
import '../../features/customer_promise/domain/entities/on_time_production_issue_entity.dart';
import '../../features/customer_promise/domain/entities/quality_report_detail_entity.dart';
import '../../features/customer_promise/domain/entities/quality_report_entity.dart';
import '../../features/customer_promise/domain/entities/sustainability_detail_index_entity.dart';
import '../../features/dashboard/data/models/summary_model.dart';
import '../../features/health_and_safety/data/models/accidents_by_organization/accidents_detail_model.dart';
import '../../features/health_and_safety/data/models/accidents_by_organization/accidents_summary_model.dart';
import '../../features/health_and_safety/data/models/accidents_details/accidents_detail_model.dart';
import '../../features/health_and_safety/data/models/audit_compliance_detail_model.dart';
import '../../features/health_and_safety/data/models/audit_compliance_detailed_model.dart';
import '../../features/health_and_safety/data/models/audit_compliance_model.dart';
import '../../features/health_and_safety/data/models/audit_compliance_summary_model.dart';
import '../../features/health_and_safety/data/models/audit_finding_model.dart';
import '../../features/health_and_safety/data/models/daily_audit_compliance_model.dart';
import '../../features/health_and_safety/data/models/near_miss_by_org/near_miss_detail_model.dart';
import '../../features/health_and_safety/data/models/near_miss_by_org/near_miss_model.dart';
import '../../features/health_and_safety/data/models/near_miss_details/near_miss_details_model.dart';
import '../../features/health_and_safety/domain/entities/accidents_by_organization/accidents_detail_entity.dart';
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
import '../data/models/target_model.dart';
import '../data/models/threshold_model.dart';

@GenerateAdapters(
  [
    AdapterSpec<ThresholdModel>(),
    AdapterSpec<TargetModel>(),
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
    // L1 On Time Production,
    AdapterSpec<OnTimeProductionModel>(),
    AdapterSpec<OnTimeProductionDetailModel>(),
    AdapterSpec<OnTimeProductionIssueModel>(),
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
    // L2 NearMiss
    AdapterSpec<NearMissDetailsModel>(),
    // L1 Audit Compliance
    AdapterSpec<AuditComplianceSummaryModel>(),
    AdapterSpec<DailyAuditComplianceModel>(),
    AdapterSpec<AuditComplianceModel>(),
    AdapterSpec<AuditComplianceDetailModel>(),
    // L2 Audit Compliance (Findings)
    AdapterSpec<AuditFindingModel>(),
    // L2 Audit Compliance
    AdapterSpec<AuditComplianceDetailedModel>(),
    // L1 Costing Mi Score
    AdapterSpec<CostingMiScoreModel>(),
    // L1 Cost Defect
    AdapterSpec<CostDefectOrganizationDetailModel>(),
    AdapterSpec<CostDefectOrganizationModel>(),
    // L2 Cost Defect (CONCP)
    AdapterSpec<CostDefectDetailsLineModel>(),
    AdapterSpec<CostDefectDetailsDetailModel>(),
    AdapterSpec<CostDefectDetailsModel>(),
    // L2 Cost Defect (HFPA)
    AdapterSpec<CostDefectQcAccuracyLineModel>(),
    AdapterSpec<CostDefectQcAccuracyDetailModel>(),
    AdapterSpec<CostDefectQcAccuracyModel>(),
    // L2 Cost Defect (QC Detection)
    AdapterSpec<CostDefectQcDetectionLineModel>(),
    AdapterSpec<CostDefectQcDetectionDetailModel>(),
    AdapterSpec<CostDefectQcDetectionModel>(),
    // L1 Accidents
    AdapterSpec<AccidentsDetailModel>(),
    AdapterSpec<AccidentsSummaryModel>(),
    // L2 Accidents
    AdapterSpec<AccidentsDetailL2Model>(),
  ],
)
part 'hive_adapters.g.dart';
