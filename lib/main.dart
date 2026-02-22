import 'package:employee_app/router/app_router.dart';
import 'package:employee_app/screens/home/bloc/home_bloc.dart';
import 'package:employee_app/screens/home/home.dart';
import 'package:employee_app/services/employee_services.dart';
import 'package:employee_app/utils/colors.dart';
import 'package:employee_app/utils/route_names.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

void main() {
  runApp(
      MultiBlocProvider(
        providers: [
          BlocProvider(
              create: (_) => HomeBloc(EmployeeServices()),
            child: Home(),
          ),
        ],
        child: const MyApp(),
      )
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Zylu Employees',
      theme: ThemeData(
          brightness: Brightness.dark,
          colorScheme: .fromSeed(seedColor: MyColors.primaryColor, brightness: Brightness.dark),
      ),
    initialRoute: RouteNames.splashScreen,
    onGenerateRoute: AppRouter.generatedRoute,
    );
  }
}
