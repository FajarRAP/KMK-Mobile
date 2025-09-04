import 'package:kmk/features/customer_promise/sustainability/domain/entities/threshold/threshold_entity.dart';

class AssignColorUseCase {
  String call(ThresholdEntity threshold, String rate) {
    final parsedRate = double.tryParse(rate.replaceAll('%', '')) ?? 0.0;

    switch (threshold.thresholdType) {
      case 'Under':
        if (parsedRate == 0) {
          return 'grey';
        } else if (parsedRate >= threshold.max) {
          return 'red';
        } else if (parsedRate >= threshold.mid && parsedRate < threshold.max) {
          return 'yellow';
        } else if (parsedRate > threshold.min && parsedRate < threshold.mid) {
          return 'green';
        } else {
          return 'grey';
        }
      case 'Over':
        if (parsedRate == 0) {
          return 'grey';
        } else if (parsedRate >= threshold.max) {
          return 'green';
        } else if (parsedRate >= threshold.mid && parsedRate < threshold.max) {
          return 'yellow';
        } else if (parsedRate > threshold.min && parsedRate < threshold.mid) {
          return 'red';
        } else {
          return 'grey';
        }
      case 'Exact':
        return parsedRate != threshold.max ? 'red' : 'green';
      default:
        return 'grey';
    }
  }
}
