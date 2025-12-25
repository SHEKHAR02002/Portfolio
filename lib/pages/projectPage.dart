import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:page_transition/page_transition.dart';
import 'package:portfolio/constants/Dimensions.dart';
import 'package:portfolio/pages/projectDetailsPage.dart';

class ProjectPage extends StatefulWidget {
  const ProjectPage({super.key});

  @override
  State<ProjectPage> createState() => _ProjectPageState();
}

class _ProjectPageState extends State<ProjectPage>
    with TickerProviderStateMixin {
  late AnimationController _jumpController;
  late List<AnimationController> _itemControllers;

  List projectList = [
    {
      'title': 'Petaraa',
      'discription':
          'Petaraa is a social platform for pet owners to share experiences and resources. It also connects users with NGOs, facilitates pet adoption, and offers a marketplace for pet supplies.',
      'type': 'Pet Care platform',
      'time': 'Jan 2023 - Aug 2023',
      'which_project': 'Freelance Project',
      'color_code': 0xfffff0b9,
      'color_border_code': 0xffebcd5b,
      'project_img': 'assets/petaraa.png'
    },
    {
      'title': 'Boppo Tech',
      'discription':
          'Boppo Tech develops responsive websites, mobile apps, and custom software. They serve industries like E-commerce, Fintech. delivering innovative digital solutions for business growth.',
      'type': 'Corporate Web Design',
      'time': 'Jan 2024 - Aug 2024',
      'which_project': 'Website responsive',
      'color_code': 0xffc4eaff,
      'color_border_code': 0xff64b7e5,
      'project_img': 'assets/boppoTech.png'
    },
    {
      'title': 'HearBetter',
      'discription':
          'HearBetter is a social platform for hearing aid professionals to share knowledge and insights, fostering community growth by allowing experts to post content and others to engage.',
      'type': 'Professional social platform app',
      'time': 'Jun 2024-July 2024',
      'which_project': 'Application UI',
      'color_code': 0xffffb9c1,
      'color_border_code': 0xfff88f9b,
      'project_img': 'assets/heartBetter.png'
    }
  ];

  @override
  void initState() {
    super.initState();

    /// Jump animation (badge)
    _jumpController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 900),
    )..repeat(reverse: true);

    /// List entry animations
    _itemControllers = List.generate(
      projectList.length,
      (index) => AnimationController(
        vsync: this,
        duration: const Duration(milliseconds: 700),
      ),
    );

    /// Stagger animation
    for (int i = 0; i < _itemControllers.length; i++) {
      Future.delayed(Duration(milliseconds: 150 * i), () {
        if (mounted) _itemControllers[i].forward();
      });
    }
  }

  @override
  void dispose() {
    _jumpController.dispose();
    for (final c in _itemControllers) {
      c.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Container(
        color: Colors.transparent, // Make sure the background is transparent
        child: Column(
          children: [
            Container(
              decoration: const BoxDecoration(color: Color(0xffffc9f0)),
              child: Padding(
                padding: EdgeInsets.symmetric(
                    horizontal: DimensionConstants.dimen20.w,
                    vertical: DimensionConstants.dimen10.h),
                child: Text(
                  'Recent Projects',
                  style: GoogleFonts.poppins(
                    textStyle: TextStyle(
                      fontSize: 28.sp,
                      fontWeight: FontWeight.bold,
                      color: Colors.black,
                      letterSpacing: .5,
                    ),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 30),
            ListView.separated(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: projectList.length,
              separatorBuilder: (context, index) => const SizedBox(height: 30),
              itemBuilder: (index, item) {
                final slideAnimation = Tween<Offset>(
                  begin: const Offset(0, 0.2),
                  end: Offset.zero,
                ).animate(
                  CurvedAnimation(
                    parent: _itemControllers[item],
                    curve: Curves.bounceInOut,
                  ),
                );

                final fadeAnimation = Tween<double>(
                  begin: 0,
                  end: 1,
                ).animate(_itemControllers[item]);

                return FadeTransition(
                  opacity: fadeAnimation,
                  child: SlideTransition(
                    position: slideAnimation,
                    child: Stack(
                      children: [
                        SizedBox(
                          height: DimensionConstants.dimen560.h,
                          child: Container(
                            margin: EdgeInsets.symmetric(
                                vertical: DimensionConstants.dimen40.h,
                                horizontal: DimensionConstants.dimen80.w),
                            height: DimensionConstants.dimen500.h,
                            decoration: BoxDecoration(
                              color: Color(projectList[item]['color_code']),
                              borderRadius: BorderRadius.circular(
                                  DimensionConstants.dimen24.h),
                              border: Border.all(
                                color: Color(
                                    projectList[item]['color_border_code']),
                                width: 5,
                              ),
                            ),
                            child: Align(
                              alignment: Alignment.centerRight,
                              child: Padding(
                                padding: EdgeInsets.only(
                                    right: DimensionConstants.dimen100.w),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Text(
                                      projectList[item]['title'],
                                      style: GoogleFonts.poppins(
                                        textStyle: TextStyle(
                                          fontSize: 30.sp,
                                          fontWeight: FontWeight.bold,
                                          color: Colors.black,
                                          letterSpacing: .5,
                                        ),
                                      ),
                                    ),
                                    SizedBox(
                                        height: DimensionConstants.dimen20.h),
                                    SizedBox(
                                      width:
                                          MediaQuery.of(context).size.width / 2,
                                      child: Text(
                                        projectList[item]['discription'],
                                        overflow: TextOverflow.clip,
                                        style: GoogleFonts.poppins(
                                          textStyle: const TextStyle(
                                            fontSize: 14,
                                            fontWeight: FontWeight.normal,
                                            color: Colors.black,
                                            letterSpacing: .5,
                                          ),
                                        ),
                                      ),
                                    ),
                                    const SizedBox(height: 10),
                                    RichText(
                                      text: TextSpan(
                                        text: 'Type of Project: ',
                                        style: GoogleFonts.poppins(
                                          textStyle: const TextStyle(
                                            fontSize: 14,
                                            fontWeight: FontWeight.bold,
                                            color: Colors.black,
                                            letterSpacing: .5,
                                          ),
                                        ),
                                        children: <TextSpan>[
                                          TextSpan(
                                            text: projectList[item]['type'],
                                            style: GoogleFonts.poppins(
                                              textStyle: const TextStyle(
                                                fontSize: 14,
                                                fontWeight: FontWeight.normal,
                                                color: Colors.black,
                                                letterSpacing: .5,
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                    RichText(
                                      text: TextSpan(
                                        text: 'Time Line :',
                                        style: GoogleFonts.poppins(
                                          textStyle: const TextStyle(
                                            fontSize: 14,
                                            fontWeight: FontWeight.bold,
                                            color: Colors.black,
                                            letterSpacing: .5,
                                          ),
                                        ),
                                        children: <TextSpan>[
                                          TextSpan(
                                            text: projectList[item]['time'],
                                            style: GoogleFonts.poppins(
                                              textStyle: const TextStyle(
                                                fontSize: 14,
                                                fontWeight: FontWeight.normal,
                                                color: Colors.black,
                                                letterSpacing: .5,
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        ),
                        Positioned(
                          top: 35.h,
                          bottom: 0,
                          left: 120.w,
                          child: Image.asset(
                            projectList[item]['project_img'],
                          ),
                        ),
                        Positioned(
                          bottom: 10.h,
                          right: 150.w,
                          child: AnimatedBuilder(
                            animation: _jumpController,
                            builder: (_, child) {
                              return Transform.translate(
                                offset: Offset(0, -8 * _jumpController.value),
                                child: child,
                              );
                            },
                            child: Container(
                              decoration: BoxDecoration(
                                color: Color(projectList[item]['color_code']),
                                borderRadius: BorderRadius.only(
                                  topLeft: const Radius.circular(0),
                                  topRight: Radius.circular(
                                      DimensionConstants.dimen50.h),
                                  bottomLeft: Radius.circular(
                                      DimensionConstants.dimen50.h),
                                  bottomRight: Radius.circular(
                                      DimensionConstants.dimen50.h),
                                ),
                                border: Border.all(
                                  color: Color(
                                      projectList[item]['color_border_code']),
                                  width: 2,
                                ),
                              ),
                              height: DimensionConstants.dimen60.h,
                              width: DimensionConstants.dimen220.w,
                              child: Center(
                                child: Text(
                                  "Freelance Project",
                                  style: GoogleFonts.poppins(
                                    textStyle: TextStyle(
                                      fontSize: 18.sp,
                                      fontWeight: FontWeight.bold,
                                      color: Colors.black,
                                      letterSpacing: .5,
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
            const SizedBox(height: 30),
          ],
        ),
      ),
    );
  }
}
