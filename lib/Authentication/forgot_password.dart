import 'package:flutter/material.dart';
import 'package:flutter_create_project/Authentication/verfication_code.dart';
import 'package:flutter_create_project/Custom%20Widget/my_textField.dart';
import 'package:flutter_create_project/models/forgot_password_request.dart';
import 'package:flutter_create_project/networks/api_services.dart';
import 'package:flutter_create_project/networks/network_client.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';

class ForgotPassword extends StatefulWidget {
  const ForgotPassword({super.key});

  @override
  State<ForgotPassword> createState() => _ForgotPasswordState();
}

class _ForgotPasswordState extends State<ForgotPassword> {
  final forgotPasswordController = TextEditingController();
  final api = ApiServices(NetworkClient());

  @override
  Widget build(BuildContext context) {
    final titleMedium = Theme.of(context).textTheme.titleMedium;
    final titleSmall = Theme.of(context).textTheme.titleSmall;
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          onPressed: () {
            Navigator.pop(context);
          },
          icon: Icon(Icons.arrow_back),
        ),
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
            MyTextfield(controller: forgotPasswordController, label: 'Email'),
            SizedBox(height: 20.h),
            SizedBox(
              height: 52,
              width: 327,
              child: ElevatedButton(
                onPressed: () async {
                  final forgotPassReq = ForgotPasswordRequest(
                    email: 'jasicaj570@gmail.com',
                  );
                  final response = await api.forgotPassword(
                    forgotPassReq.toJson(),
                  );
                  debugPrint("$response");
                  if (response.statusCode == 200) {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => VerficationCode(),
                      ),
                    );
                    forgotPasswordController.clear();
                  }
                },
                child: Text('Send OTP', style: titleMedium),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
