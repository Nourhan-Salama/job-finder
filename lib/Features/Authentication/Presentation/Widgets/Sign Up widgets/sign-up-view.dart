import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:job_finder_n/Core/Constants/app-colors.dart';
import 'package:job_finder_n/Core/Constants/app-spacing.dart';
import 'package:job_finder_n/Core/Constants/app-text-styles.dart';
import 'package:job_finder_n/Features/Authentication/Utils/custom-button.dart';
import 'package:job_finder_n/Features/Authentication/Utils/custom-text-field.dart';
import 'package:job_finder_n/Features/Authentication/Utils/auth-check.dart';
import 'package:job_finder_n/Features/Authentication/Utils/sub-title.dart';

class SignUpView extends StatelessWidget {
  const SignUpView({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding:  EdgeInsets.all(context.md),
      child: SingleChildScrollView(
        child: Column(
       crossAxisAlignment: CrossAxisAlignment.center,
          children: [
             SizedBox(height: context.md),
             Text('Create an Account ',
             style: AppTextStyles.authHeading(context),),
             SizedBox(height: context.xs,),
             SubTitle(content: 'Sign up to start your journey',),
            SubTitle(content: 'Join us today!',),
            
           
            SizedBox(height: context.xl),
            Form(child: Column(
              children: [
                CustomTextFormField(labelName:'Full Name'),
                SizedBox(height: context.sm),
                CustomTextFormField(labelName: 'Email'),
                 SizedBox(height: context.sm),
                CustomTextFormField(labelName: 'Password',suffixIcon:  Icon(Icons.visibility_off),obscureText: true,),
                  SizedBox(height: context.lg),
                CustomButton(btnName: 'SIGN UP', btnColor: AppColors.primaryColor,btnNameColor: AppColors.secondaryColor,
                onPressed: () {
                  // Handle sign up action
                },
                ),
                SizedBox(height: context.xs,),
                AuthCheck(text: 'you already have an account?',textButt: 'Login',onTap: () {
                  context.pushNamed('login');
                },)
               
              ],
            )),
          ],
        ),
      ),
    );
  }
}