import 'package:flutter/material.dart';
import 'package:job_finder_n/Core/Constants/app-colors.dart';
import 'package:job_finder_n/Features/Authentication/Presentation/Widgets/Sign%20Up%20widgets/sign-up-view.dart';

class SignUp extends StatelessWidget {
  const SignUp({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.authbackgroundColorScreens,
      body: SignUpView(),
    );
  }
}