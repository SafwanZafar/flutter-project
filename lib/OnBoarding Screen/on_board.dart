import 'package:flutter/material.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';

class OnBoard extends StatefulWidget {
  const OnBoard({super.key});

  @override
  State<OnBoard> createState() => _OnBoardState();
}

class _OnBoardState extends State<OnBoard> {
  List<String> onBoardImg = [
    'assets/images/onboard_img1.jpg',
    'assets/images/onboard_img2.jpg',
    'assets/images/onboard_img3.jpg',
  ];

  List<String> onBoardTittle = [
    'Find your perfect rental on Redfin',
    'Sell for top dollar and save thousands on fees',
    'Local expertise for luxury homes',
  ];

  List<String> onBoardDescription = [
    'Lorem ipsum dolor sit amet, consectetur adipiscing elit sed do eiusmod tempor incididunt ut labore et dolore magna aliqua.',
    'Lorem ipsum dolor sit amet, consectetur adipiscing elit sed do eiusmod tempor incididunt ut labore et dolore magna aliqua.',
    'Lorem ipsum dolor sit amet, consectetur adipiscing elit sed do eiusmod tempor incididunt ut labore et dolore magna aliqua.',
  ];

  @override
  Widget build(BuildContext context) {
    final titleLarge = Theme.of(context).textTheme.titleLarge;
    final titleMedium = Theme.of(context).textTheme.titleMedium;
    final titleSmall = Theme.of(context).textTheme.titleSmall;

    return Scaffold(
      body: Padding(
        padding: EdgeInsets.only(top: 50.h, right: 24.w, left: 24.w),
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

            Expanded(
              child: PageView.builder(
                itemCount: onBoardImg.length,
                itemBuilder: (context, index) {
                  return Column(
                    children: [
                      Padding(
                        padding: EdgeInsets.only(
                          top: 10.h,
                          left: 40.w,
                          right: 40.w,
                        ),
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(40.r),
                          child: Image(
                            fit: BoxFit.cover,
                            height: 280.h,
                            width: 264.w,
                            image: AssetImage(onBoardImg[index]),
                          ),
                        ),
                      ),

                      SizedBox(height: 10.h),

                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Container(
                            width: 8.w,
                            height: 8.w,
                            decoration: BoxDecoration(
                              color: Color(0xFF108244),
                              shape: BoxShape.circle,
                            ),
                          ),
                          Container(
                            width: 8.w,
                            height: 8.w,
                            decoration: BoxDecoration(
                              color: Color(0xFF108244),
                              shape: BoxShape.circle,
                            ),
                          ),
                          Container(
                            width: 8.w,
                            height: 8.w,
                            decoration: BoxDecoration(
                              color: Color(0xFF108244),
                              shape: BoxShape.circle,
                            ),
                          ),
                        ],
                      ),

                      SizedBox(height: 20.h),

                      SizedBox(
                        height: 154.h,
                        width: 327.w,
                        child: Column(
                          children: [
                            Text(
                              textAlign: TextAlign.center,
                              onBoardTittle[index],
                              style: titleLarge,
                            ),
                            SizedBox(height: 10.h),
                            Text(
                              textAlign: TextAlign.center,
                              onBoardDescription[index],
                              style: titleSmall,
                            ),
                          ],
                        ),
                      ),
                    ],
                  );
                },
              ),
            ),

            SizedBox(height: 10.h),

            SizedBox(
              height: 52.h,
              width: 327.w,
              child: ElevatedButton(
                onPressed: () {},
                child: Text('Continue', style: titleMedium),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
