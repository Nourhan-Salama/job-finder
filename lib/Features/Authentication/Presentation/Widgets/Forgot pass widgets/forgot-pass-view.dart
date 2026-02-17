import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:job_finder_n/Core/Constants/app-colors.dart';
import 'package:job_finder_n/Core/Constants/app-spacing.dart';
import 'package:job_finder_n/Core/Constants/app-text-styles.dart';
import 'package:job_finder_n/Core/Extentions/responsive-extention.dart';
import 'package:job_finder_n/Features/Authentication/Utils/custom-button.dart';
import 'package:job_finder_n/Features/Authentication/Utils/custom-text-field.dart';
import 'package:job_finder_n/Features/Authentication/Utils/avatar.dart';
import 'package:job_finder_n/Features/Authentication/Utils/sub-title.dart';

class ForgotPasswordView extends StatelessWidget {
  const ForgotPasswordView({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.all(context.md),
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            SizedBox(height: context.md),
            Text(
              'Forgot Password ?',
              style: AppTextStyles.authHeading(context),
            ),
            SizedBox(height: context.sm),
            SubTitle(content: 'To reset your password, you need your '),
            SubTitle(content: 'email that can be authenticated'),
            SizedBox(height: context.xxl),
            Avatar(
              imagePath: 'assets/images/forgotPass.svg',
              height: !context.isPortrait
                  ? context.screenHeight * 0.35
                  : context.isMobile
                  ? context.screenHeight * 0.25
                  : context.isTablet
                  ? context.screenHeight * 0.15
                  : context.screenHeight * 0.15,
            ),

            SizedBox(height: context.xl),
            Form(
              child: Column(
                children: [
                  CustomTextFormField(labelName: 'Email'),
                  SizedBox(height: context.lg),
                  CustomButton(
                    btnName: 'RESET PASSWORD',
                    btnColor: AppColors.primaryColor,
                    btnNameColor: AppColors.secondaryColor,
                    onPressed: () {
                      
                      context.pushNamed('checkEmail');
                    },
                  ),
                  SizedBox(height: context.md),
                  CustomButton(
                    btnName: 'BACK TO LOGIN',
                    btnColor: AppColors.secondaryColor,
                    btnNameColor: AppColors.primaryColor,
                    onPressed: () {
                      Navigator.pop(context);
                    },
                  ),
                  SizedBox(height: context.md),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
