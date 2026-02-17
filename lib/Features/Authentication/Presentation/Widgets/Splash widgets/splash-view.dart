import 'package:flutter/material.dart';
import 'package:job_finder_n/Core/Constants/app-spacing.dart';
import 'package:job_finder_n/Core/Extentions/responsive-extention.dart';
import 'package:job_finder_n/Features/Authentication/Presentation/Widgets/Splash%20widgets/arrow-button.dart';
import 'package:job_finder_n/Features/Authentication/Presentation/Widgets/Splash%20widgets/primary-title.dart';
import 'package:job_finder_n/Features/Authentication/Utils/avatar.dart';
import 'package:job_finder_n/Features/Authentication/Utils/sub-title.dart';
import 'package:job_finder_n/Features/Authentication/Presentation/Widgets/Splash%20widgets/title.dart';

class SplashView extends StatelessWidget {
  const SplashView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric( 
            horizontal: context.lg, 
            vertical: context.md, ),
          child: SingleChildScrollView(
            child: Column(
              children: [
                SizedBox(height: context.xs),
                // JobSpot title aligned to the right
                SplashPrimaryTitle(),

                  SizedBox(height: context.xl),

                // Centered image
                Avatar(imagePath: 'assets/images/splash.svg',height: context.isMobile
                    ? context.screenHeight * 0.35  // 35% on mobile
                    : context.isTablet
                        ? context.screenHeight * 0.30  // 30% on tablet
                        : context.screenHeight * 0.25, ),// 25% on desktop,),

                SizedBox(height: context.xl),

                SplashTitle(),

                SizedBox(height: context.md),

                SubTitle(content: 'Explore all the most exciting job roles based\non your interest and study major.',),

                
                SizedBox(height: context.sm),

                // Button aligned to the right
                ArrowButton(),
                SizedBox(height: context.lg),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
