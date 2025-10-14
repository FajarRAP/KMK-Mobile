import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:package_info_plus/package_info_plus.dart';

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

const cardBoxShadow50 = [
  BoxShadow(
    blurRadius: 50,
    offset: const Offset(0, 4),
    color: Color(0x12000000),
  ),
];

late final PackageInfo packageInfo;
