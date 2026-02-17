import 'package:flutter/material.dart';
import 'package:job_finder_n/Core/Constants/app-colors.dart';
import 'package:job_finder_n/Features/Authentication/Presentation/Widgets/Forgot%20pass%20widgets/forgot-pass-view.dart';

class ForgotPassword extends StatelessWidget {
  const ForgotPassword({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.authbackgroundColorScreens,
      body: ForgotPasswordView(),
    );
  }
}