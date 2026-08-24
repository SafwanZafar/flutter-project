import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_create_project/pages/OnBoarding%20Screen/on_board.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    Timer((Duration(seconds: 2)), () {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => OnBoard()),
      );
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).primaryColor,
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Center(
            child: Text(
              'Luxeyline',
              style: TextStyle(
                fontSize: 40.sp,
                fontWeight: FontWeight.w600,
                fontFamily: 'Playfair SemiBold',
                color: Color(0xffFFFFFF),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
