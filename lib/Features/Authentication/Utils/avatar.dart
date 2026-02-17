import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';


class Avatar extends StatelessWidget {
  final String imagePath;
  final double height;
  const Avatar({super.key,required this.imagePath, required this.height});

  @override
  Widget build(BuildContext context) {
    return SvgPicture.asset(
      imagePath,
      height: height,
    );
  }
}
