import 'package:flutter/material.dart';
import 'package:kmk/core/configs/assets/app_images.dart';

class SplashBackgroundWidget extends StatelessWidget {
  const SplashBackgroundWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        image: DecorationImage(
          image: AssetImage(AppImages.splashBackground),
          fit: BoxFit.fill,
        ),
      ),
    );
  }
}
