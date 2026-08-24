import 'package:flutter/material.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';

class OnBoard extends StatefulWidget {
  const OnBoard({super.key});

  @override
  State<OnBoard> createState() => _OnBoardState();
}

class _OnBoardState extends State<OnBoard> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: EdgeInsets.only(top: 64.h, right: 24.w, left: 24.w),
        child: Column(
          children: [
            Row(
              children: [
                Spacer(),
                TextButton(
                  onPressed: () {},
                  child: Text(
                    'Skip',
                    style: TextStyle(
                      color: Color(0xff108244),
                      fontSize: 14.sp,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ],
            ),
            Padding(
              padding: EdgeInsetsGeometry.only(
                top: 298.h,
                left: 24.w,
                right: 24.w,
              ),
              child: SizedBox(
                height: 154.h,
                width: 327.w,
                child: Column(
                  children: [
                    Text(
                      textAlign: TextAlign.center,
                      'Find your perfect rental on \n Redfin',
                      style: TextStyle(
                        fontWeight: FontWeight.w700,
                        fontSize: 20.sp,
                        color: Color(0xff0D0D12),
                      ),
                    ),
                    SizedBox(height: 16.h),
                    Text(
                      textAlign: TextAlign.center,
                      'Lorem ipsum dolor sit amet, consectetur adipiscing  elit sed do eiusmod tempor incididunt ut labore et  dolore magna aliqua.',
                      style: TextStyle(
                        fontSize: 14.sp,
                        fontWeight: FontWeight.w400,
                        color: Color(0xff818898),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            SizedBox(height: 40.sp),
            SizedBox(
              height: 52.h,
              width: 327.w,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Color(0xff108244),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                onPressed: () {},
                child: Text(
                  'Continue',
                  style: TextStyle(
                    fontWeight: FontWeight.w600,
                    fontSize: 16,
                    color: Color(0xffffffff),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
