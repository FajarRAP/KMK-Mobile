import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

import '../../configs/assets/app_vectors.dart';

class SplashLogoWidget extends StatelessWidget {
  const SplashLogoWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: const Alignment(0, -.35),
      child: SvgPicture.asset(AppVectors.splashLogo),
    );
  }
}
