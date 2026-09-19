import 'package:flutter/material.dart';
import 'package:flutter_create_project/pages/OnBoarding%20Screen/get_started.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';

class OnBoard extends StatefulWidget {
  const OnBoard({super.key});

  @override
  State<OnBoard> createState() => _OnBoardState();
}

class _OnBoardState extends State<OnBoard> {
  int currentpage = 0;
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
  final PageController _pageController = PageController();
  @override
  Widget build(BuildContext context) {
    final titleLarge = Theme.of(context).textTheme.titleLarge;
    final titleMedium = Theme.of(context).textTheme.titleMedium;
    final titleSmall = Theme.of(context).textTheme.titleSmall;

    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.only(
            top: 50.h,
            right: 24.w,
            left: 24.w,
            bottom: 20.h,
          ),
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
                  controller: _pageController,
                  onPageChanged: (index) {
                    setState(() {
                      currentpage = index;
                    });
                  },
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
                          children: List.generate(
                            onBoardImg.length,
                            (index) => Container(
                              margin: EdgeInsets.symmetric(horizontal: 4.w),
                              width: 5.w,
                              height: 5.w,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                color: currentpage == index
                                    ? Color(0xFF108244)
                                    : Color(0xFFDFE1E7),
                              ),
                            ),
                          ),
                        ),
                        SizedBox(height: 20.h),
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
                    );
                  },
                ),
              ),

              SizedBox(height: 10.h),
              SizedBox(
                height: 52.h,
                width: 327.w,
                child: ElevatedButton(
                  onPressed: () {
                    if (currentpage < onBoardImg.length - 1) {
                      _pageController.nextPage(
                        duration: Duration(milliseconds: 300),
                        curve: Curves.easeInOut,
                      );
                    } else {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => GetStarted()),
                      );
                    }
                  },
                  child: Text(
                    currentpage == onBoardImg.length - 1
                        ? 'Get starded'
                        : 'Countinue',
                    style: titleMedium,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
