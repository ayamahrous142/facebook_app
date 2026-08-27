import 'package:facebook_app/screen/home_screen.dart';
import 'package:facebook_app/screen/login_screen.dart';
import 'package:facebook_app/screen/splach_screen.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(
    MaterialApp(
      debugShowCheckedModeBanner: false,
      routes: {
        SplachScreen.routeName: (context) => SplachScreen(),
        LoginScreen.routeName: (context) => LoginScreen(),
        HomeScreen.routeName: (context) => HomeScreen(),
      },
      initialRoute: HomeScreen.routeName,
    ),
  );
}
