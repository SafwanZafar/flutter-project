import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_create_project/Authentication/forgot_password.dart';
import 'package:flutter_create_project/Authentication/sign_up.dart';
import 'package:flutter_create_project/Custom%20Widget/my_textField.dart';
import 'package:flutter_create_project/models/sign_in_request.dart';
import 'package:flutter_create_project/models/sign_in_response.dart';
import 'package:flutter_create_project/networks/api_services.dart';
import 'package:flutter_create_project/networks/network_client.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';
import 'package:flutter_svg/svg.dart';

class SignIn extends StatefulWidget {
  const SignIn({super.key});

  @override
  State<SignIn> createState() => _SignInState();
}

class _SignInState extends State<SignIn> {
  final passwordController = TextEditingController();
  final nameController = TextEditingController();
  bool isvisible = false;
  final api = ApiServices(NetworkClient());
  @override
  Widget build(BuildContext context) {
    final titleMedium = Theme.of(context).textTheme.titleMedium;
    final titleSmall = Theme.of(context).textTheme.titleSmall;
    return Scaffold(
      body: Padding(
        padding: EdgeInsets.only(top: 50.h, left: 24.w, right: 24.w),
        child: Column(
          children: [
            Text(
              'Welcome Back!',
              style: TextStyle(
                fontWeight: FontWeight.w700,
                fontSize: 24,
                color: Color(0xFF0D0D12),
              ),
            ),
            SizedBox(height: 10.h),
            Text(
              'Lorem Ipsum is simply dummy text of the printing and typesetting industry.',
              style: titleSmall,
            ),
            SizedBox(height: 30.h),
            MyTextfield(controller: nameController, label: 'Full Name'),
            SizedBox(height: 20.h),
            MyTextfield(
              controller: passwordController,
              label: "Password",
              obscure: !isvisible,
              suffixIcon: IconButton(
                onPressed: () {
                  setState(() {
                    isvisible = !isvisible;
                  });
                },
                icon: Icon(isvisible ? Icons.visibility : Icons.visibility_off),
              ),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                TextButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => ForgotPassword()),
                    );
                  },
                  child: Text(
                    'Forgot Password?',
                    style: TextStyle(
                      color: Color(0xFFDF1C41),
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(height: 20.h),
            SizedBox(
              height: 52.h,
              width: 327.w,
              child: ElevatedButton(
                onPressed: () async {
                  final signInReq = SignInRequest(
                    email: 'zafarsafwan9@gmail.com',
                    password: '12345678',
                  );
                  final response = await api.logIn(signInReq.toJson());
                  debugPrint('$response');
                  final result = SignInResponse.fromJson(
                    response.data as Map<String, dynamic>,
                  );
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text('Result ::::::::::::: ${result.token}'),
                    ),
                  );
                },
                child: Text('Sign In', style: titleMedium),
              ),
            ),
            SizedBox(height: 20.h),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                SvgPicture.asset(
                  'assets/images/goole.svg',
                  width: 24.w,
                  height: 24.h,
                ),
                SizedBox(width: 10.w),
                SvgPicture.asset(
                  'assets/images/apple.svg',
                  width: 24.w,
                  height: 24.h,
                ),
                SizedBox(width: 10.w),

                SvgPicture.asset(
                  'assets/images/facebook.svg',
                  width: 24.w,
                  height: 24.h,
                ),
              ],
            ),
            SizedBox(height: 20.h),
            Row(
              children: [
                Container(height: 1, width: 109, color: Color(0xFFDFE1E7)),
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
                Container(height: 1, width: 109, color: Color(0xFFDFE1E7)),
              ],
            ),
            SizedBox(height: 180.h),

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
    );
  }
}
