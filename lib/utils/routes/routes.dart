import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:proivdercourse/utils/routes/routes_name.dart';
import 'package:proivdercourse/view/home_screen.dart';
import 'package:proivdercourse/view/login_screen.dart';
import 'package:proivdercourse/view/sign_up_screen.dart';
import 'package:proivdercourse/view/splash_view.dart';

class Routes{
  static Route<dynamic> generateRoute(RouteSettings settings){
    switch(settings.name){
      case RoutesName.home:
        return MaterialPageRoute(builder: (BuildContext context)=>HomeScreen());
      case RoutesName.login:
        return MaterialPageRoute(builder: (BuildContext context)=>LoginScreen());
      case RoutesName.signup:
        return MaterialPageRoute(builder: (BuildContext context)=>SignUpScreen());
      case RoutesName.splashView:
        return MaterialPageRoute(builder: (BuildContext context)=>SplashView());
      default:
        return MaterialPageRoute(builder: (_){
          return Scaffold(body: Center(child: Text("No Route Define"),),);
        });

    }
  }
}