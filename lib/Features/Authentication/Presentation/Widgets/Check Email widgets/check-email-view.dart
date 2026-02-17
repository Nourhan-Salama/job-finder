import 'package:flutter/material.dart';
import 'package:job_finder_n/Core/Constants/app-spacing.dart';
import 'package:job_finder_n/Core/Constants/app-text-styles.dart';
import 'package:job_finder_n/Core/Extentions/responsive-extention.dart';
import 'package:job_finder_n/Features/Authentication/Utils/avatar.dart';
import 'package:job_finder_n/Features/Authentication/Utils/sub-title.dart';

class CheckEmailView extends StatelessWidget {
  const CheckEmailView({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding:  EdgeInsets.all(context.md),
      child: SingleChildScrollView(
        child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
          children: [
             SizedBox(height: context.md),
             Text('Check Your Email',
             style: AppTextStyles.authHeading(context),),
             SizedBox(height: context.xs,),
            SubTitle(content: 'We have sent the reset password ',),
            SubTitle(content: 'to the email address'),
            SubTitle(content: 'email@email.com'),
           
            SizedBox(height: context.xxl),
            Avatar(imagePath: 'assets/images/checkEmail.svg', height:  !context.isPortrait
                  ? context.screenHeight * 0.35
                  : context.isMobile
                  ? context.screenHeight * 0.25
                  : context.isTablet
                  ? context.screenHeight * 0.15
                  : context.screenHeight * 0.15,),
                  SizedBox(height: context.xl),
           
          ],
        ),
      ),
    );
  }
}