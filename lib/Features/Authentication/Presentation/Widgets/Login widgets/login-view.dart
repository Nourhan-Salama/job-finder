import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:job_finder_n/Core/Constants/app-colors.dart';
import 'package:job_finder_n/Core/Constants/app-spacing.dart';
import 'package:job_finder_n/Core/Constants/app-text-styles.dart';
import 'package:job_finder_n/Features/Authentication/Utils/custom-button.dart';
import 'package:job_finder_n/Features/Authentication/Utils/custom-text-field.dart';
import 'package:job_finder_n/Features/Authentication/Utils/auth-check.dart';
import 'package:job_finder_n/Features/Authentication/Presentation/Widgets/Login%20widgets/forget-pass-remeber-me.dart';
import 'package:job_finder_n/Features/Authentication/Utils/sub-title.dart';

class LoginView extends StatelessWidget {
  const LoginView({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding:  EdgeInsets.all(context.md),
      child: SingleChildScrollView(
        child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
          children: [
             SizedBox(height: context.md),
             Text('Welcome Back ',
             style: AppTextStyles.authHeading(context),),
             SizedBox(height: context.xs,),
            SubTitle(content: 'Sign in to continue exploring the best job opportunities for you',),
           
            SizedBox(height: context.xl),
            Form(child: Column(
              children: [
                CustomTextFormField(labelName:'Email'),
                 SizedBox(height: context.sm),
                CustomTextFormField(labelName: 'Password',suffixIcon:  Icon(Icons.visibility_off),),
                SizedBox(height: context.sm),
                ForgetPassAndRememberMe(),
                  SizedBox(height: context.lg),
                CustomButton(btnName: 'LOGIN', btnColor: AppColors.primaryColor,btnNameColor: AppColors.secondaryColor,onPressed: () {
                  
                },),
                SizedBox(height: context.md,),
                CustomButton(btnIcon: 'assets/images/google.svg',btnName: 'Login With Google', btnColor: AppColors.secondaryColor,btnNameColor: AppColors.primaryColor,onPressed: (){},),
                SizedBox(height: context.xs,),
                AuthCheck(text: "you don't have an account? ",textButt: 'Sign Up',onTap: () {
                  context.pushNamed('signUp');
                },)
              ],
            )),
          ],
        ),
      ),
    );
  }
}