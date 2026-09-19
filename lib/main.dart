import 'package:flutter/material.dart';
import 'package:flutter_create_project/Authentication/create_new_password.dart';
import 'package:flutter_create_project/Authentication/forgot_password.dart';
import 'package:flutter_create_project/Authentication/sign_in.dart';
import 'package:flutter_create_project/Authentication/sign_up.dart';
import 'package:flutter_create_project/Authentication/verfication_code.dart';
import 'package:flutter_create_project/pages/OnBoarding%20Screen/get_started.dart';
import 'package:flutter_create_project/pages/OnBoarding%20Screen/on_board.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return ScreenUtilPlusInit(
      designSize: const Size(360, 690),
      minTextAdapt: true,
      splitScreenMode: true,
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'Flutter Demo',
        theme: ThemeData(
          fontFamily: 'Playfair SemiBold',
          primaryColor: Color(0xff108244),
          elevatedButtonTheme: ElevatedButtonThemeData(
            style: ElevatedButton.styleFrom(
              minimumSize: Size.zero,
              fixedSize: Size(327.w, 52.h),
              padding: EdgeInsets.zero,
              backgroundColor: Color(0xff108244),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
          ),
          textTheme: TextTheme(
            titleLarge: TextStyle(
              fontWeight: FontWeight.w700,
              fontSize: 20.sp,
              color: Color(0xff0D0D12),
            ),
            titleMedium: TextStyle(
              fontWeight: FontWeight.w600,
              fontSize: 16.sp,
              color: Color(0xffffffff),
            ),
            titleSmall: TextStyle(
              fontSize: 14.sp,
              fontWeight: FontWeight.w400,
              color: Color(0xff818898),
            ),
          ),
        ),
        home: SignIn(),
        // initialRoute: '/SignIn',
        // routes: {
        //   '/SignIn':(context)=>SignIn(),
        //   '/SignUp':(context) => SignUp(),
        //   '/forgotPassword':(context)=>ForgotPassword(),
        //   '/VerficationCode':(context)=>VerficationCode(),
        //    '/CreateNewPassword':(context)=>CreateNewPassword()
        // },
      ),
    );
  }
}
