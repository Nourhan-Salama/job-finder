import 'package:flutter/material.dart';
import 'package:job_finder_n/Core/Constants/app-text-styles.dart';

class SplashTitle extends StatelessWidget {
  const SplashTitle({super.key});

  @override
  Widget build(BuildContext context) {
    return // Left-aligned text section
                Align(
                  alignment: Alignment.centerLeft,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Find Your',
                        style: AppTextStyles.splashTitleSecondaryStyleL1_3(context),
                      ),
                      Text(
                        'Dream Job',
                        style: AppTextStyles.splashTitleSecondaryStyleL2(context),
                      ),
                      Text(
                        'Here!',
                        style: AppTextStyles.splashTitleSecondaryStyleL1_3(context),
                      ),
                    ],
                  ),
                );
  }
}