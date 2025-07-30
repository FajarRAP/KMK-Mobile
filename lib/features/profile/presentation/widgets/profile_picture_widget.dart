import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ProfilePictureWidget extends StatelessWidget {
  final ImageProvider image;

  const ProfilePictureWidget({super.key, required this.image});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 125.w,
      height: 125.h,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        image: DecorationImage(image: image, fit: BoxFit.cover),
      ),
    );
  }
}
