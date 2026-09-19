import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_create_project/Authentication/sign_up.dart';
import 'package:flutter_create_project/Custom%20Widget/social_button.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';
import 'package:flutter_svg/flutter_svg.dart';

class GetStarted extends StatelessWidget {
  const GetStarted({super.key});

  @override
  Widget build(BuildContext context) {
    final titleMedium = Theme.of(context).textTheme.titleMedium;
    final titleSmall = Theme.of(context).textTheme.titleSmall;
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 40.h),
            child: Column(
              children: [
                SvgPicture.asset(
                  'assets/images/forest.svg',
                  height: 50.h,
                  width: 50.w,
                ),
                SizedBox(height: 10.h),
                Text(
                  'Get Started',
                  style: TextStyle(
                    color: Color(0xFF0D0D12),
                    fontSize: 24.sp,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                SizedBox(height: 10.h),
                Text(
                  '''Welcome! Let's dive in into account.''',
                  style: titleSmall,
                ),
                SizedBox(height: 50.h),
                SocialButton(
                  text: 'Sign in with Google',
                  assetIcon: 'assets/images/goole.svg',
                  onPressed: () {},
                ),
                SizedBox(height: 10.h),
                SocialButton(
                  text: 'Sign in with Apple',
                  assetIcon: 'assets/images/apple.svg',
                  onPressed: () {},
                ),
                SizedBox(height: 10.h),
                SocialButton(
                  text: 'Sign in with Facebook',
                  assetIcon: 'assets/images/facebook.svg',
                  onPressed: () {},
                ),
                SizedBox(height: 10.h),
                Row(
                  children: [
                    Container(
                      height: 1,
                      width: 100.w,
                      color: Color(0xFFDFE1E7),
                    ),
                    SizedBox(width: 5.w),
                    Text(
                      'Or continue with',
                      style: TextStyle(
                        fontSize: 12.sp,
                        fontWeight: FontWeight.w400,
                        color: Color(0xFF818898),
                      ),
                    ),
                    SizedBox(width: 5.w),
                    Container(height: 1, width: 100, color: Color(0xFFDFE1E7)),
                  ],
                ),
                SizedBox(height: 20.h),
                ElevatedButton(
                  onPressed: () {},
                  child: Text('Sign in with Email', style: titleMedium),
                ),
                SizedBox(height: 140.h),

                RichText(
                  textAlign: TextAlign.center,
                  text: TextSpan(
                    text: 'Don’t have an account?',
                    style: titleSmall,
                    children: [
                      TextSpan(
                        text: 'Sign Up',
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                          color: Color(0xFF108244),
                        ),
                        recognizer: TapGestureRecognizer()
                          ..onTap = () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => const SignUp(),
                              ),
                            );
                          },
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
