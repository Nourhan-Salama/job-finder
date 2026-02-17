import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:job_finder_n/Core/Constants/app-colors.dart';
import 'package:job_finder_n/Core/Extentions/responsive-extention.dart';

class ArrowButton extends StatelessWidget {
  const ArrowButton({super.key});

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.centerRight,
      child: Container(
        decoration: BoxDecoration(
          color: AppColors.primaryColor,
          borderRadius: BorderRadius.circular(context.space(50)),
        ),
        child: IconButton(
          onPressed: () {
            context.goNamed('login');
          },
          iconSize: context.space(24),
          icon: Icon(Icons.arrow_forward, color: AppColors.secondaryColor),
        ),
      ),
    );
  }
}
