import 'package:employee_app/screens/home/home.dart';
import 'package:flutter/material.dart';

import '../screens/404.dart';
import '../screens/splash/splash.dart';
import '../utils/route_names.dart';

class AppRouter {
  static Route generatedRoute(RouteSettings settings) {
    switch(settings.name){
      case RouteNames.splashScreen:
        return MaterialPageRoute(builder: (_) => const Splash());
      case RouteNames.homeScreen:
        return MaterialPageRoute(builder: (_) => const Home());
      default:
        return MaterialPageRoute(builder: (_) => const PageNotFound());
    }
  }
}