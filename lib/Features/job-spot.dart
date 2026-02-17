import 'package:flutter/material.dart';
import 'package:job_finder_n/Core/App%20Router/app_router.dart';





class JobSpot extends StatelessWidget {
  const JobSpot({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      debugShowCheckedModeBanner: false,
      routerConfig: AppRouter.router,
    );
  }
}