import 'package:flutter/material.dart';
import 'package:job_finder_n/Core/Constants/app-colors.dart';
import 'package:job_finder_n/Core/Constants/app-spacing.dart';
import 'package:job_finder_n/Core/Constants/app-text-styles.dart';

class CustomTextFormField extends StatelessWidget {
  final String labelName;
  final Icon? suffixIcon;
  final bool? obscureText;
  const CustomTextFormField({super.key, required this.labelName,this.suffixIcon,this.obscureText});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(labelName, style: AppTextStyles.labelTextStyle(context)),
        SizedBox(height: context.xs),
        TextFormField(
          obscureText: obscureText ?? false,
          decoration: InputDecoration(
            suffixIcon: suffixIcon,
            filled: true,
            fillColor: AppColors.secondaryColor,
            focusColor: AppColors.secondaryColor,
            border: OutlineInputBorder(
              borderRadius: BorderRadius.all(Radius.circular(context.md)),
              borderSide: BorderSide.none,
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(context.xs),
              borderSide: BorderSide.none,
            ),

            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(context.xs),
              borderSide: BorderSide.none,
            ),
          ),
        ),
      ],
    );
  }
}
