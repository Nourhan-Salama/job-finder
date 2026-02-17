import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:job_finder_n/Features/Authentication/Presentation/Cubits/Logo%20Cubits/logo-cubit.dart';
import 'package:job_finder_n/Features/Authentication/Presentation/Screens/Forgot%20Password%20screen/forgot-pass.dart';
import 'package:job_finder_n/Features/Authentication/Presentation/Screens/Login%20Screen/login.dart';
import 'package:job_finder_n/Features/Authentication/Presentation/Screens/Logo%20screen/logo.dart';
import 'package:job_finder_n/Features/Authentication/Presentation/Screens/OTP%20verifiy/otp-verifiy.dart';
import 'package:job_finder_n/Features/Authentication/Presentation/Screens/Sign%20Up%20Screen.dart';
import 'package:job_finder_n/Features/Authentication/Presentation/Screens/Splash%20Screen/splash.dart';


class AppRouter {
  static final GoRouter router = GoRouter(
    initialLocation: '/logo',
    routes: [
      GoRoute(path: '/logo', name: 'logo', builder: (context, state) {
        return BlocProvider(
          create: (context)=> LogoCubit()..startLogoTimer(),
          child: Logo());
      }),

      GoRoute(
        path: '/splash',
        name: 'splash',
        builder: (context, state) => Splash(),
      ),
      GoRoute(
        path: '/login',
        name: 'login',
        builder: (context, state) => Login(),
      ),
      GoRoute(
        path: '/signUp',
        name: 'signUp',
        builder: (context, state) => SignUp(),
      ),
      GoRoute(
        path: '/forgotPassword',
        name: 'forgotPassword',
        builder: (context, state) => ForgotPassword(),
      ),
      GoRoute(
        path: '/checkEmail',
        name: 'checkEmail',
        builder: (context, state) => CheckEmail(),
      ),
    ],
  );
}
