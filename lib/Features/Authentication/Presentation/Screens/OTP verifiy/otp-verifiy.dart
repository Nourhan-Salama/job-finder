import 'package:flutter/material.dart';
import 'package:job_finder_n/Core/Constants/app-colors.dart';
import 'package:job_finder_n/Features/Authentication/Presentation/Widgets/Check%20Email%20widgets/check-email-view.dart';

class CheckEmail extends StatelessWidget {
  const CheckEmail({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.authbackgroundColorScreens,
      body: CheckEmailView(),
    );
  }
}