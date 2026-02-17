import 'package:flutter/material.dart';
import 'package:job_finder_n/Core/Constants/app-colors.dart';
import 'package:job_finder_n/Core/Constants/app-spacing.dart';
import 'package:job_finder_n/Core/Constants/app-text-styles.dart';
import 'package:job_finder_n/Core/Extentions/responsive-extention.dart';

class AuthCheck extends StatelessWidget {
  final String text;
  final String textButt;
  final VoidCallback onTap;
  const AuthCheck({super.key,required this.text,required this.textButt, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding:  EdgeInsets.all(context.md),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(text,
          style: AppTextStyles.subtitleStyle(context,color:  AppColors.primaryColor,fontSize:  context.responsiveFont(12)),),
          InkWell(
            onTap: onTap,
            child: Text(textButt,
            style: AppTextStyles.subtitleStyle(context,color:  AppColors.orgColor, fontSize: context.responsiveFont(12), textDecoration: TextDecoration.underline,decorationColor: AppColors.orgColor),  ),
            
          ),
        ],
      ),
    );
  }
}