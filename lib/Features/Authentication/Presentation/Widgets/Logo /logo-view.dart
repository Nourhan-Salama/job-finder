import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';
import 'package:job_finder_n/Core/Constants/app-text-styles.dart';
import 'package:job_finder_n/Core/Extentions/responsive-extention.dart';
import 'package:job_finder_n/Features/Authentication/Presentation/Cubits/Logo%20Cubits/logo-cubit.dart';
import 'package:job_finder_n/Features/Authentication/Presentation/Cubits/Logo%20Cubits/logo-state.dart';

class LogoView extends StatelessWidget {
  const LogoView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocListener<LogoCubit, LogoState>(
      listener: (context,state){
        if (state is LogoCompleted)
        {
           context.goNamed('splash');
        }
      },
      child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
             SvgPicture.asset(
             'assets/images/logo.svg',
             width: context.space(60),
             height: context.space(60),
            ),
            Text(
              'JobSpot',
            style: AppTextStyles.logoTextStyle(context),
            )
            ] 
          ),
        ),
    );
  }
}