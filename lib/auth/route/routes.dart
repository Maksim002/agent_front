import 'package:agent_flutter/auth/io/password/view/password_screen.dart';
import 'package:agent_flutter/auth/io/phone/view/phone_screen.dart';
import 'package:agent_flutter/auth/io/pin/view/pin_screen.dart';
import 'package:agent_flutter/auth/io/registration/view/registration_screen.dart';
import 'package:agent_flutter/auth/route/routes_names.dart';
import 'package:flutter/material.dart';
import '../../navigation/main_screen.dart';

class Routes {
  static Route<dynamic> generateRoutes(RouteSettings settings) {
    switch (settings.name) {
      case (RouteNames.phone):
        return MaterialPageRoute(
             builder: (BuildContext context) => const PhoneScreen());
       case (RouteNames.password):
         return MaterialPageRoute(
             builder: (BuildContext context) => const PasswordScreen());
      case (RouteNames.pin):
        return MaterialPageRoute(
            builder: (BuildContext context) => const PinScreen());
      case (RouteNames.bottomNavigation):
        return MaterialPageRoute(
            builder: (BuildContext context) => const MainScreen());
      case (RouteNames.registrationScreen):
        return MaterialPageRoute(
            builder: (BuildContext context) => const RegistrationScreen());
      // case (RouteNames.signupScreen):
      //   return MaterialPageRoute(
      //       builder: (BuildContext context) => const SignUpScreen());
      // case (RouteNames.splashScreen):
      //   return MaterialPageRoute(
      //       builder: (BuildContext context) => const SplashScreen());
      
      default:
        return MaterialPageRoute(
          builder: (_) => const Scaffold(
            body: Center(
              child: Text("No route is configured"),
            ),
          ),
        );
    }
  }
}
