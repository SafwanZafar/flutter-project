// ignore: file_names
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_create_project/Authentication/sign_in.dart';
import 'package:flutter_create_project/Custom%20Widget/my_textField.dart';
import 'package:flutter_create_project/models/sign_up_request.dart';
import 'package:flutter_create_project/networks/api_services.dart';
import 'package:flutter_create_project/networks/network_client.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';

class SignUp extends StatefulWidget {
  const SignUp({super.key});

  @override
  State<SignUp> createState() => _SignUpState();
}

class _SignUpState extends State<SignUp> {
  final nameController = TextEditingController();
  final passwordController = TextEditingController();
  final emailController = TextEditingController();
  final phoneNumberController = TextEditingController();
  final api = ApiServices(NetworkClient());
  bool isvisible = false;
  @override
  Widget build(BuildContext context) {
    final titleMedium = Theme.of(context).textTheme.titleMedium;
    final titleSmall = Theme.of(context).textTheme.titleSmall;

    return Scaffold(
      body: Padding(
        padding: EdgeInsets.only(top: 50.0.h, left: 24, right: 24),
        child: SingleChildScrollView(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Text(
                textAlign: TextAlign.start,
                'Create Your Account',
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
              MyTextfield(controller: nameController, label: "Full Name"),
              SizedBox(height: 20.h),
              MyTextfield(
                controller: phoneNumberController,
                label: "Phone Number",
              ),
              SizedBox(height: 20.h),
              MyTextfield(controller: emailController, label: "Email"),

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
                  icon: Icon(
                    isvisible ? Icons.visibility : Icons.visibility_off,
                  ),
                ),
              ),

              SizedBox(height: 20.h),
              SizedBox(
                height: 52.h,
                width: 327.w,
                child: ElevatedButton(
                  onPressed: () async {
                    final signUpReq = SignUpRequest(
                      fullName: 'jasica jones',
                      phoneNumber: '+92305817261',
                      email: 'jasicaj570@gmail.com',
                      password: '12345678',
                    );
                    await api.signUp(signUpReq.toJson());
                  },
                  child: Text('Sign Up', style: titleMedium),
                ),
              ),
              SizedBox(height: 20.h),
              RichText(
                textAlign: TextAlign.center,
                text: TextSpan(
                  children: [
                    TextSpan(
                      text: 'By registering you agree to',
                      style: titleSmall,
                    ),
                    TextSpan(
                      text: 'Terms & Conditions',
                      style: TextStyle(
                        fontSize: 14.sp,
                        fontWeight: FontWeight.w600,
                        color: Color(0xFF108244),
                      ),
                    ),
                    TextSpan(text: 'and', style: titleSmall),
                    TextSpan(
                      text: 'Privacy Policy',
                      style: TextStyle(
                        fontSize: 14.sp,
                        fontWeight: FontWeight.w600,
                        color: Color(0xFF108244),
                      ),
                    ),
                  ],
                ),
              ),

              SizedBox(height: 20.h),
              RichText(
                textAlign: TextAlign.center,
                text: TextSpan(
                  text: 'Already have an account?',
                  style: titleSmall,
                  children: [
                    TextSpan(
                      text: 'Sign In',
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
                              builder: (context) => const SignIn(),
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
    );
  }
}
