import 'package:employee_app/utils/images.dart';
import 'package:flutter/material.dart';

import '../../utils/colors.dart';
import '../../utils/route_names.dart';

class Splash extends StatefulWidget {
  const Splash({super.key});

  @override
  State<Splash> createState() => _SplashState();
}

class _SplashState extends State<Splash> {
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    Future.delayed(Duration(seconds: 2), (){
      if(!mounted) return;
      Navigator.pushReplacementNamed(context, RouteNames.homeScreen);
    });
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: MyColors.primaryColor,
      body: Center(
        child: Image.asset(
            AppImages.appLogo,
          height: 150,
          width: 200,
        )
      ),
    );
  }
}
