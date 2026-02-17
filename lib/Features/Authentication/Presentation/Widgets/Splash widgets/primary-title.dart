import 'package:flutter/material.dart';
import 'package:job_finder_n/Core/Constants/app-text-styles.dart';

class SplashPrimaryTitle extends StatelessWidget {
  const SplashPrimaryTitle({super.key});

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.centerRight,
      child: Text(
        'JobSpot',
        style: AppTextStyles.splashTitlePrimaryStyle(context),
      ),
    );
  }
}
