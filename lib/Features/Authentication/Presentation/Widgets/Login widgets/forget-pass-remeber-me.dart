import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:job_finder_n/Core/Constants/app-colors.dart';
import 'package:job_finder_n/Core/Constants/app-spacing.dart';
import 'package:job_finder_n/Core/Constants/app-text-styles.dart';
import 'package:job_finder_n/Core/Extentions/responsive-extention.dart';

class ForgetPassAndRememberMe extends StatelessWidget {
  final bool value = false;
  const ForgetPassAndRememberMe({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Row(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            Checkbox(
              value: value,
              onChanged: (_) {},
              activeColor: AppColors.primaryColor,
              checkColor: AppColors.secondaryColor,
              side: BorderSide(color: AppColors.primaryColor),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(context.xs),
              ),
            ),
            Text(
              'Remember me',
              style: AppTextStyles.subtitleStyle(
                context,
               color:  AppColors.primaryColor,
               fontSize:  context.responsiveFont(12),
                
              ),
            ),
          ],
        ),
        TextButton(
          onPressed: () {
            context.pushNamed('forgotPassword');
          },
          child: Text(
            'Forget Password?',
            style: AppTextStyles.subtitleStyle(
              context,
             color:  AppColors.primaryColor,
             fontSize:  context.responsiveFont(12), 
            ),
          ),
        ),
      ],
    );
  }
}
