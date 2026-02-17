import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:job_finder_n/Core/Constants/app-spacing.dart';
import 'package:job_finder_n/Core/Constants/app-text-styles.dart';

class CustomButton extends StatelessWidget {
  final String btnName;
  final Color btnColor;
  final Color btnNameColor;
  final String? btnIcon;
  final VoidCallback? onPressed;
  const CustomButton({super.key, required this.btnName, required this.btnColor, this.btnIcon,required this.btnNameColor,required this.onPressed});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding:EdgeInsets.symmetric(horizontal: context.sm),
      child: ElevatedButton(
        style:ElevatedButton.styleFrom(
       shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(context.xs)),
       backgroundColor: btnColor,
          ),
       
      onPressed: onPressed,
       child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
         children: [
          if(btnIcon != null) SvgPicture.asset(btnIcon!,
          width: context.lg,
          height: context.lg,),
          SizedBox(width: context.sm,),
           Padding(
             padding: EdgeInsets.symmetric(vertical: context.md),
             child: Text(btnName,
             style: AppTextStyles.buttonTextStyle(context,btnNameColor ),
            
             ),
           ),
         ],
       )
       ),
    );
  }
}