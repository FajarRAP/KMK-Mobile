import 'package:flutter/material.dart';

class ItemNotFoundWidget extends StatelessWidget {
  final String organizationId;
  final String buildingId;

  const ItemNotFoundWidget({
    super.key,
    required this.organizationId,
    required this.buildingId,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 71,
      margin: const EdgeInsets.only(top: 10),
      child: Center(
        child: Text(
          'data $organizationId $buildingId not found'.toUpperCase(),
          style: const TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.w500,
            color: Colors.black,
          ),
        ),
      ),
    );
  }
}
