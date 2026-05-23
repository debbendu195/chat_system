import 'package:get/get.dart';
import '../../view/screens/auth/view/forgot_password_screen.dart';
import '../../view/screens/auth/view/login_screen.dart';
import '../../view/screens/auth/view/register_screen.dart';
import '../../view/screens/chat/view/chat_screen.dart';
import '../../view/screens/friends/view/friend_request_screen.dart';
import '../../view/screens/friends/view/friend_screen.dart';
import '../../view/screens/profile/view/change_password_screen.dart';
import '../../view/screens/profile/view/edit_profile_screen.dart';
import '../../view/screens/profile/view/profile_screen.dart';
import '../../view/screens/splash/splash_screen.dart';

class AppRoutes {
  ///=========================== Student Part ===============
  static const String splashScreen = "/SplashScreen";
  static const String friendScreen = "/FriendScreen";
  static const String registerScreen = "/RegisterScreen";
  static const String loginScreen = "/LoginScreen";
  static const String forgotPasswordScreen = "/ForgotPasswordScreen";
  static const String profileScreen = "/ProfileScreen";
  static const String chatScreen = "/ChatScreen";
  static const String editProfileScreen = "/EditProfileScreen";
  static const String changePasswordScreen = "/ChangePasswordScreen";
  static const String friendRequestScreen = "/FriendRequestScreen";


  static List<GetPage> routes = [
    ///=========================== Student Part ==============
    GetPage(name: splashScreen, page: () => SplashScreen()),
    GetPage(name: friendScreen, page: () => FriendScreen()),
    GetPage(name: registerScreen, page: () => RegisterScreen()),
    GetPage(name: loginScreen, page: () => LoginScreen()),
    GetPage(name: forgotPasswordScreen, page: () => ForgotPasswordScreen()),
    GetPage(name: profileScreen, page: () => ProfileScreen()),
    GetPage(name: chatScreen, page: () => ChatScreen()),
    GetPage(name: editProfileScreen, page: () => EditProfileScreen()),
    GetPage(name: changePasswordScreen, page: () => ChangePasswordScreen()),
    GetPage(name: friendRequestScreen, page: () => FriendRequestScreen()),



  ];
}

