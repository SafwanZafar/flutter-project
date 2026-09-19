import 'package:flutter/material.dart';
import 'package:flutter_create_project/Authentication/sign_in.dart';
import 'package:flutter_create_project/Custom%20Widget/my_textfield.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';

class CreateNewPassword extends StatefulWidget {
  const CreateNewPassword({super.key});

  @override
  State<CreateNewPassword> createState() => _CreateNewPasswordState();
}

class _CreateNewPasswordState extends State<CreateNewPassword> {
  final newPasswordController = TextEditingController();
  final confirmPasswordController = TextEditingController();
  bool isvisible = false;

  @override
  Widget build(BuildContext context) {
    final titleMedium = Theme.of(context).textTheme.titleMedium;
    final titleSmall = Theme.of(context).textTheme.titleSmall;
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(onPressed: () {}, icon: Icon(Icons.arrow_back)),
      ),
      body: Padding(
        padding: const EdgeInsets.only(top: 20, left: 24, right: 24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              textAlign: TextAlign.start,
              'Forgot Password',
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
            MyTextfield(
              controller: newPasswordController,
              label: 'New Password',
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
            SizedBox(height: 20.h),
            MyTextfield(
              controller: confirmPasswordController,
              label: 'Confirm Password',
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
            SizedBox(height: 20.h),
            SizedBox(
              height: 52,
              width: 327,
              child: ElevatedButton(
                onPressed: () {
                  showDialog(
                    context: context,
                    builder: (context) {
                      return AlertDialog(
                        content: SizedBox(
                          height: 356.h,
                          width: 300.w,
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              SizedBox(height: 30.h),
                              Icon(Icons.check, size: 20),
                              SizedBox(height: 20.h),
                              Text(
                                'Password Reset Successfully!',
                                style: TextStyle(
                                  fontSize: 18.sp,
                                  fontWeight: FontWeight.w700,
                                  color: Color(0xff0D0D12),
                                ),
                              ),
                              SizedBox(height: 20.h),
                              Text(
                                'Your password has been successfully reset. You can now log in with your new password.',
                                style: titleSmall,
                              ),
                              SizedBox(height: 20.h),
                              ElevatedButton(
                                onPressed: () {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) => SignIn(),
                                    ),
                                  );
                                },
                                child: Text('Login Now', style: titleMedium),
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  );
                },
                child: Text('Create New Password', style: titleMedium),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
