import 'package:flutter/material.dart';
import 'package:job_finder_n/Core/Constants/app-colors.dart';
import 'package:job_finder_n/Features/Authentication/Presentation/Widgets/Login%20widgets/login-view.dart';

class Login extends StatelessWidget {
  const Login({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.authbackgroundColorScreens,
      body: LoginView(),
    );
  }
}