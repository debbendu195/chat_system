import 'package:get/get.dart';
import '../../view/screens/auth/view/forgot_password_screen.dart';
import '../../view/screens/auth/view/login_screen.dart';
import '../../view/screens/auth/view/register_screen.dart';
import '../../view/screens/home/home_screen.dart';
import '../../view/screens/splash/splash_screen.dart';

class AppRoutes {
  ///=========================== Student Part ===============
  static const String splashScreen = "/SplashScreen";
  static const String homeScreen = "/HomeScreen";
  static const String registerScreen = "/RegisterScreen";
  static const String loginScreen = "/LoginScreen";
  static const String forgotPasswordScreen = "/ForgotPasswordScreen";


  static List<GetPage> routes = [
    ///=========================== Student Part ==============
    GetPage(name: splashScreen, page: () => SplashScreen()),
    GetPage(name: homeScreen, page: () => HomeScreen()),
    GetPage(name: registerScreen, page: () => RegisterScreen()),
    GetPage(name: loginScreen, page: () => LoginScreen()),
    GetPage(name: forgotPasswordScreen, page: () => ForgotPasswordScreen()),



  ];
}
