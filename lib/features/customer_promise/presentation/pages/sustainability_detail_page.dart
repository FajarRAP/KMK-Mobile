import 'package:flutter/material.dart';

import 'compliance_detail_page.dart';
import 'cosma_detail_page.dart';
import 'default_sustainability_detail_page.dart';

class SustainabilityDetailPage extends StatefulWidget {
  const SustainabilityDetailPage({
    super.key,
    required this.groupName,
  });

  final String groupName;

  @override
  State<SustainabilityDetailPage> createState() =>
      _SustainabilityDetailPageState();
}

class _SustainabilityDetailPageState extends State<SustainabilityDetailPage> {
  @override
  Widget build(BuildContext context) {
    switch (widget.groupName) {
      case 'COSMA':
        return const CosmaDetailPage();
      case 'Compliance':
        return const ComplianceDetailPage();
      default:
        return const DefaultSustainabilityDetailPage();
    }
  }
}
