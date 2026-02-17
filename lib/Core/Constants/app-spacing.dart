import 'package:flutter/material.dart';
import 'package:job_finder_n/Core/Extentions/responsive-extention.dart';


extension AppSpacing on BuildContext {
  // Automatically scales based on device type
  double get xs => space(4);    // 4/5.6/7.2
  double get sm => space(8);    // 8/11.2/14.4
  double get md => space(16);   // 16/22.4/28.8
  double get lg => space(24);   // 24/33.6/43.2
  double get xl => space(32);   // 32/44.8/57.6
  double get xxl => space(48);  // 48/67.2/86.4
  double get xxxl => space(250); // 250/350/450

  double get paddingTiny => xs;
  double get paddingSmall => sm;
  double get paddingMedium => md;
  double get paddingLarge => lg;
  
  double get gapTiny => xs;
  double get gapSmall => sm;
  double get gapMedium => md;
  double get gapLarge => lg;
  double get gapXLarge => xl;
  double get gapXXLarge => xxl;
}