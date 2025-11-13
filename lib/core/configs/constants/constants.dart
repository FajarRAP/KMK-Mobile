import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:package_info_plus/package_info_plus.dart';

class Constants {
  const Constants._();

  static const organizationIds = ['K1', 'K6'];
}

class BoxShadows {
  const BoxShadows._();

  static const List<BoxShadow> cardBoxShadow = [
    BoxShadow(
      color: Color(0x33000000),
      blurRadius: 15,
    ),
    BoxShadow(
      color: Color(0x0D000000),
      blurRadius: 10,
    )
  ];
  static const List<BoxShadow> cardBoxShadow25 = [
    BoxShadow(
      blurRadius: 25,
      color: Color(0x33000000),
    ),
    BoxShadow(
      blurRadius: 10,
      color: Color(0x0D000000),
    ),
  ];
  static const List<BoxShadow> cardBoxShadow50 = [
    BoxShadow(
      blurRadius: 50,
      offset: const Offset(0, 4),
      color: Color(0x12000000),
    ),
  ];
}

const cardBoxShadow = [
  BoxShadow(
    color: Color(0x33000000),
    blurRadius: 15,
  ),
  BoxShadow(
    color: Color(0x0D000000),
    blurRadius: 10,
  )
];

const cardBoxShadow25 = [
  BoxShadow(
    blurRadius: 25,
    color: Color(0x33000000),
  ),
  BoxShadow(
    blurRadius: 10,
    color: Color(0x0D000000),
  ),
];

const cardBoxShadow50 = [
  BoxShadow(
    blurRadius: 50,
    offset: const Offset(0, 4),
    color: Color(0x12000000),
  ),
];

late final PackageInfo packageInfo;
