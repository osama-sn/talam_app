import 'package:auto_route/auto_route.dart';
import 'package:talam_app/features/auth/persentation/view/forgot_password_page.dart';
import 'app_router.gr.dart';

@AutoRouterConfig(replaceInRouteName: 'Page,Route')
class AppRouter extends RootStackRouter {
  @override
  List<AutoRoute> get routes => [
    // Auth Flow
    AutoRoute(page: SplashRoute.page, initial: true),
    AutoRoute(page: LoginRoute.page),
    AutoRoute(page: SignUpRoute.page),
    AutoRoute(page: OTPVerificationRoute.page),
    //forgot password
    AutoRoute(page: ForgotPasswordRoute.page),
    AutoRoute(page: ForgotPasswordOtpRoute.page),
    AutoRoute(page: ResetPasswordRoute.page),


    // Core App
    AutoRoute(page: StudenHomeRoute.page),
    AutoRoute(page: InstractorHomeRoute.page),

  ];
}
