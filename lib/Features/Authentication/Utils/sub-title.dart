import 'package:flutter/material.dart';
import 'package:job_finder_n/Core/Constants/app-colors.dart';
import 'package:job_finder_n/Core/Constants/app-text-styles.dart';
import 'package:job_finder_n/Core/Extentions/responsive-extention.dart';

class SubTitle extends StatelessWidget {
  final String content;
  const SubTitle({super.key, required this.content});

  @override
  Widget build(BuildContext context) {
    return Text(
      content,
      style: AppTextStyles.subtitleStyle(context,color: AppColors.smallFontColor,fontSize:  context.responsiveFont(14)),
    );
  }
}
