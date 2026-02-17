import 'package:flutter/widgets.dart';
import 'package:job_finder_n/Core/Constants/app-colors.dart';
import 'package:job_finder_n/Core/Constants/app-fonts.dart';
import 'package:job_finder_n/Core/Extentions/responsive-extention.dart';


class AppTextStyles{
  //logo
 static TextStyle logoTextStyle(BuildContext context) => TextStyle(
  fontFamily: AppFonts.primaryFont,
    fontSize: context.responsiveFont(26),
    fontWeight: FontWeight.w700,
    color: AppColors.secondaryColor,
  );

  //splash screen
  static TextStyle splashTitlePrimaryStyle(BuildContext context) => TextStyle(
    fontFamily: AppFonts.primaryFont,
    fontSize: context.responsiveFont(18),
    fontWeight: FontWeight.bold,
    color: AppColors.blackColor,
    
  );
   static TextStyle splashTitleSecondaryStyleL1_3(BuildContext context) => TextStyle(
    fontFamily: AppFonts.primaryFont,
    fontSize: context.responsiveFont(40),
    fontWeight: FontWeight.bold,
    color: AppColors.blackColor,
    height: 1.0
  );
  static TextStyle splashTitleSecondaryStyleL2(BuildContext context) => TextStyle(
    fontFamily: AppFonts.primaryFont,
    fontSize: context.responsiveFont(40),
    fontWeight: FontWeight.bold,
    color: AppColors.orgColor,
    height: 1.0,
    decoration: TextDecoration.underline,
    decorationColor: AppColors.orgColor
    
  );
    static TextStyle subtitleStyle(BuildContext context,{required Color color,required double fontSize,TextDecoration? textDecoration, Color? decorationColor}) => TextStyle(
    fontFamily: AppFonts.primaryFont,
    fontSize:fontSize,
    fontWeight: FontWeight.w400,
    color: color,
    decoration: textDecoration ?? TextDecoration.none,
    decorationColor: decorationColor,
  );

  static TextStyle buttonTextStyle(BuildContext context, Color color) => TextStyle(
    fontFamily: AppFonts.primaryFont,
    fontSize: context.responsiveFont(14),
    fontWeight: FontWeight.bold,
    color: color,
  );

 static TextStyle labelTextStyle(BuildContext context, )=> TextStyle(
  fontFamily: AppFonts.primaryFont,
  color: AppColors.primaryColor,
  fontSize: context.responsiveFont(12),
  fontWeight: FontWeight.bold,
 );
  static TextStyle authHeading(BuildContext context, )=> TextStyle(
  fontFamily: AppFonts.primaryFont,
  color: AppColors.primaryColor,
  fontSize: context.responsiveFont(30),
  fontWeight: FontWeight.bold,
 );
 
  
  
}