import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:svg_flutter/svg.dart';

import '../constants/ColorConstants.dart';
import '../constants/Dimensions.dart';
import '../constants/StringConstans.dart';

class IntroPage extends StatefulWidget {
  const IntroPage({super.key});

  @override
  State<IntroPage> createState() => _IntroPageState();
}

class _IntroPageState extends State<IntroPage> with TickerProviderStateMixin {
  late AnimationController _controller;
  late AnimationController _jumpController;
  late Animation<double> _animation;


  final List<String> socialIcons = [
    'assets/linkedin.svg',
    'assets/dribbble.svg',
    'assets/instagram.svg',
  ];

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    )..repeat(reverse: true);

    _animation = Tween<double>(
      begin: -80,
      end: 0,
    ).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeInOut),
    );

    _jumpController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1200),
    )..repeat();

  }

  @override
  void dispose() {
    _controller.dispose();
    _jumpController.dispose();

    super.dispose();
  }


  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SizedBox(height: DimensionConstants.dimen150.h),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            SizedBox(
              height: DimensionConstants.dimen550.h,
              child: Image.asset('assets/sakshiImage.png'),
            ),
            SizedBox(width: DimensionConstants.dimen100.w),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Stack(
                  children: [
                    AnimatedBuilder(
                      animation: _animation,
                      builder: (_, __) {
                        return Positioned(
                          right: _animation.value,
                          bottom: 5.h,
                          child: Container(
                            height: 24.h,
                            width: 250.w,
                            color: ColorConstants.BACKGROUND_BOX_COLOR
                                .withOpacity(1),
                          ),
                        );
                      },
                    ),
                    Text(
                      StringConstants.name_of_user,
                      style: GoogleFonts.poppins(
                        fontSize: 40.sp,
                        fontWeight: FontWeight.w600,
                        color: ColorConstants.TEXT_COLOR,
                      ),
                    ),
                  ],
                ),
                SizedBox(
                  height: DimensionConstants.dimen120.h,
                  child: Image.asset('assets/uiLogo.png'),
                ),
                SizedBox(height: 20.h),
                Text(
                  StringConstants.user_head_line,
                  style: GoogleFonts.nunitoSans(
                    fontSize: 22.sp,
                  ),
                ),
                SizedBox(height: 40.h),

                /// 🔥 Jumping Social Icons
                Wrap(
                  spacing: 10.w,
                  children: List.generate(socialIcons.length, (index) {
                    final jumpAnimation = Tween<double>(
                      begin: 0,
                      end: -12,
                    ).animate(
                      CurvedAnimation(
                        parent: _jumpController,
                        curve: Interval(
                          index * 0.2,
                          index * 0.2 + 0.6,
                          curve: Curves.easeInOut,
                        ),
                      ),
                    );

                    return AnimatedBuilder(
                      animation: jumpAnimation,
                      builder: (_, child) {
                        return Transform.translate(
                          offset: Offset(0, jumpAnimation.value),
                          child: child,
                        );
                      },
                      child: SizedBox(
                        height: 55.h,
                        width: 55.w,
                        child: SvgPicture.asset(
                          socialIcons[index],
                          fit: BoxFit.contain,
                        ),
                      ),
                    );
                  }),
                ),
              ],
            ),
          ],
        ),
      ],
    );
  }
}
