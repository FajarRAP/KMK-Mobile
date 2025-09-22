import 'package:kmk/features/customer_promise/cost_defect/domain/entities/concp_qc_data_accuracy/concp_qc_data_accuracy_building_entity.dart';

class ConcpQcDataAccuracyEntity {
  List<Map<String, ConcpQcDataAccuracyBuildingEntity>> data;

  ConcpQcDataAccuracyEntity({
    required this.data,
  });
}
