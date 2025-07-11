import 'package:kmk/features/health_and_safety/accidents/data/models/detail_nodel.dart';

class Summary {
  final int? medium;
  final int? serious;
  final int? fatality;
  final List<Detail> details;

  const Summary(this.medium, this.serious, this.fatality, this.details);
}
