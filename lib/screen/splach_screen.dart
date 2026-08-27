import 'dart:async';

import 'package:facebook_app/screen/login_screen.dart';
import 'package:flutter/material.dart';

class SplachScreen extends StatefulWidget {
  static const String routeName = 'splachScreen';
  const SplachScreen({super.key});

  @override
  State<SplachScreen> createState() => _SplachScreenState();
}

class _SplachScreenState extends State<SplachScreen> {
  @override
  void initState() {
    Timer(const Duration(seconds: 3), () {
      Navigator.of(context).popAndPushNamed(LoginScreen.routeName);
      // Navigator.pushReplacement(
      //   context,
      //   MaterialPageRoute(builder: (context) => Login),
      // );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Spacer(),
            Container(
              decoration: const BoxDecoration(
                //color: Color(0xFF1877F2),
                shape: BoxShape.circle,
              ),
              child: const Center(
                child: Icon(
                  Icons.facebook,
                  size: 100,
                  color: Color(0xff1877F2),
                ),
              ),
            ),

            Spacer(),
            Align(
              alignment: Alignment.center,
              child: const Text(
                'From',
                style: TextStyle(color: Colors.grey, fontSize: 28),
              ),
            ),
            //center
            Center(
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Image.asset('asset/Vector.png'),
                  Align(
                    alignment: Alignment.center,
                    child: const Text(
                      'Meta',
                      style: TextStyle(
                        color: Color(0xFF1877F2),
                        fontSize: 24,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
