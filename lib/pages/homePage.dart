import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:portfolio/constants/ColorConstants.dart';
import 'package:portfolio/constants/Dimensions.dart';
import 'package:portfolio/constants/StringConstans.dart';
import 'package:portfolio/pages/introPage.dart';
import 'package:portfolio/pages/projectPage.dart';
import 'package:svg_flutter/svg.dart';

class HomePageScreen extends StatefulWidget {
  const HomePageScreen({super.key});

  @override
  State<HomePageScreen> createState() => _HomePageScreenState();
}

class _HomePageScreenState extends State<HomePageScreen>
    with TickerProviderStateMixin {
  late AnimationController _controller;
  late AnimationController _jumpController;
  late Animation<double> _animation;
  late ScrollController _scrollController;

  final GlobalKey _homeKey = GlobalKey();
  final GlobalKey _projectKey = GlobalKey();

  int _activeTab = 1;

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

    _scrollController = ScrollController();
    _scrollController.addListener(_scrollListener);
  }

  void _scrollListener() {
    final offset = _scrollController.offset;
    const projectSectionOffset = 700;

    if (offset >= projectSectionOffset && _activeTab != 1) {
      setState(() => _activeTab = 1);
    } else if (offset < projectSectionOffset && _activeTab != 0) {
      setState(() => _activeTab = 0);
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    _jumpController.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(

      body: CustomScrollView(
        controller: _scrollController,
        slivers: [
          SliverPersistentHeader(
            pinned: true,
            delegate: _HeaderDelegate(
              activeTab: _activeTab,
              onHomeTap: () {
                Scrollable.ensureVisible(
                  _homeKey.currentContext!,
                  duration: const Duration(milliseconds: 600),
                  curve: Curves.easeInOut,
                );
              },
              onProjectTap: () {
                Scrollable.ensureVisible(
                  _projectKey.currentContext!,
                  duration: const Duration(milliseconds: 600),
                  curve: Curves.easeInOut,
                );
              },
            ),
          ),
          SliverToBoxAdapter(
            child: Column(
              children: [
                Container(key: _homeKey, child: const IntroPage()),
                SizedBox(height: 200.h),
                Container(
                  key: _projectKey,
                  child: const ProjectPage(),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/// HEADER
class _HeaderDelegate extends SliverPersistentHeaderDelegate {
  final int activeTab;
  final VoidCallback onHomeTap;
  final VoidCallback onProjectTap;

  _HeaderDelegate({
    required this.activeTab,
    required this.onHomeTap,
    required this.onProjectTap,
  });

  @override
  Widget build(BuildContext context, double shrinkOffset, bool overlaps) {
    return Container(
      color: Colors.white,
      padding: EdgeInsets.symmetric(horizontal: 60.w),
      child: Column(
        children: [
          Padding(
            padding:
                EdgeInsets.symmetric(horizontal: DimensionConstants.dimen30.w),
            child: Divider(color: Colors.black),
          ),
          Padding(
            padding: EdgeInsets.symmetric(
                horizontal: DimensionConstants.dimen30.w,
                vertical: DimensionConstants.dimen13.h),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                _tab("Home", 0, onHomeTap),
                SizedBox(width: 50.w),
                _tab("Projects", 1, onProjectTap),
              ],
            ),
          ),
          Padding(
            padding:
                EdgeInsets.symmetric(horizontal: DimensionConstants.dimen30.w),
            child: const Divider(color: Colors.black),
          ),
        ],
      ),
    );
  }

  Widget _tab(String text, int index, VoidCallback onTap) {
    return InkWell(
      onTap: onTap,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Stack(
            children: [
              if (activeTab == index)
                Positioned(
                  right: 0,
                  bottom: 3.h,
                  child: Container(
                    height: 16.h,
                    width: 60.w,
                    color: ColorConstants.BACKGROUND_BOX_COLOR,
                  ),
                ),
              Text(
                text,
                style: GoogleFonts.poppins(
                  fontSize: 24.sp,
                  fontWeight:
                      activeTab == index ? FontWeight.bold : FontWeight.normal,
                  color: ColorConstants.TEXT_COLOR,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  @override
  double get maxExtent => 70;

  @override
  double get minExtent => 70;

  @override
  bool shouldRebuild(covariant _HeaderDelegate oldDelegate) => true;
}
