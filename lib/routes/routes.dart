import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:hamro_bazar/dashboard/homepagesection/nav_bar.dart';
import 'package:hamro_bazar/dashboard/screen/add_screen.dart';
import 'package:hamro_bazar/dashboard/screen/home_page.dart';
import 'package:hamro_bazar/login/login_page.dart';
import 'package:hamro_bazar/dashboard/screen/splash_screen.dart';

final GoRouter goRouter = GoRouter(
  initialLocation: "/splash",
  routes: [
    GoRoute(path: '/', builder: (context, state) => NavBar()),
    GoRoute(path: ('/splash'), builder: (context, state) => SplashScreen()),
    GoRoute(path: ('/loginpage'), builder: (context, state) => LoginPage()),
    // GoRoute(
    // path: ('/savecategory'),
    // builder: (context, state) => AddExpenseScreen(),
    // ),
  ],
);
