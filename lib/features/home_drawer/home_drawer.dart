import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:news_app/core/resources/colors_manager.dart';
import 'package:provider/provider.dart';

import '../../providers/home_provider.dart';

class HomeDrawer extends StatelessWidget {
  const HomeDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    var homeProvider = Provider.of<HomeProvider>(context);
    return Drawer(
      backgroundColor: ColorsManager.black,
      child: Column(
        children: [
          Container(
            width: double.infinity,
            height: 166.h,
            color: ColorsManager.white,
            alignment: Alignment.center,
            child: Text(
              "News App",
              style: GoogleFonts.inter(
                color: ColorsManager.black,
                fontSize: 24.sp,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          SizedBox(height: 16.h),
          GestureDetector(
            onTap: (){
              homeProvider.goToCategoriesView(context);
            },
            child: Row(
              children: [
                Icon(Icons.home_outlined, color: ColorsManager.white),
                SizedBox(width: 10.w),
                Text(
                  "Go To Home",
                  style: GoogleFonts.inter(
                    color: ColorsManager.white,
                    fontSize: 20.sp,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
