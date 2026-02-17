import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:job_finder_n/Core/Constants/app-colors.dart';
import 'package:job_finder_n/Features/Authentication/Presentation/Cubits/Logo%20Cubits/logo-cubit.dart';
import 'package:job_finder_n/Features/Authentication/Presentation/Widgets/Logo%20/logo-view.dart';

class Logo extends StatelessWidget {
  const Logo({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.primaryColor,
      body: LogoView(),
    );
  }
}