import 'package:flutter/material.dart';
import 'package:flutter_create_project/Authentication/create_new_password.dart';
import 'package:flutter_create_project/models/otp_request.dart';
import 'package:flutter_create_project/networks/api_services.dart';
import 'package:flutter_create_project/networks/network_client.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';
import 'package:pinput/pinput.dart';

class VerficationCode extends StatefulWidget {
  const VerficationCode({super.key});

  @override
  State<VerficationCode> createState() => _VerficationCodeState();
}

class _VerficationCodeState extends State<VerficationCode> {
  late final String resetToken;
  final api = ApiServices(NetworkClient());
  final otpController = TextEditingController();
  @override
  Widget build(BuildContext context) {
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
        padding: const EdgeInsets.only(top: 10, left: 24, right: 24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              textAlign: TextAlign.start,
              'Enter Verification Code',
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
            SizedBox(height: 20.h),
            Pinput(
              length: 6,
              controller: otpController,
              onCompleted: (otp) async {
                final otpReq = OtpRequst(
                  email: 'jasicaj570@gmail.com',
                  code: otp,
                );

                try {
                  final response = await api.otpVerify(otpReq.toJson());
                  debugPrint("STATUS: ${response.statusCode}");
                  debugPrint("DATA: ${response.data}");
                  if (response.statusCode == 200) {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => CreateNewPassword(),
                      ),
                    );
                  }
                } catch (e) {
                  debugPrint('$e');
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text(
                        'Something Went wrong :::::::::::::::::::::::::::::::::::::::::::::::::::::::::::',
                      ),
                    ),
                  );
                }
              },
              defaultPinTheme: PinTheme(
                width: 50,
                height: 50,
                decoration: BoxDecoration(
                  border: Border.all(width: 1, color: Color(0xFFDFE1E7)),
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
              focusedPinTheme: PinTheme(
                width: 50,
                height: 50,
                decoration: BoxDecoration(
                  border: Border.all(width: 1, color: Color(0xFF409B69)),
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
            ),
            SizedBox(height: 10.h),
          ],
        ),
      ),
    );
  }
}
