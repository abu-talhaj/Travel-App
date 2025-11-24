import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:travel/const/all_colors.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AllColors.bodyColor,
      appBar: AppBar(
        backgroundColor: AllColors.bodyColor,
        leading: Icon(Icons.arrow_back, color: Colors.white),
        title: Text(
          "Profile",
          style: TextStyle(
            fontSize: 18.sp,
            fontWeight: FontWeight.w700,
            color: Colors.white,
          ),
        ),
        centerTitle: true,
      ),
      body: Container(
        padding: EdgeInsets.only(left: 15.w, top: 25.h, right: 15.w),
        child: GestureDetector(
          child: ListView(
            children: [
              Center(
                child: Stack(
                  children: [
                    Container(
                      height: 120.h,
                      width: 120.w,
                      decoration: BoxDecoration(
                        border: Border.all(width: 6.w, color: Colors.white),
                        shape: BoxShape.circle,
                        image: DecorationImage(
                          image: AssetImage("assets/images/png/u.png"),
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(height: 13.h),
              Column(
                children: [
                  Text(
                    "Sophia Carter",
                    style: TextStyle(
                      fontSize: 18.sp,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                  Text(
                    "Travel Enthusiast",
                    style: TextStyle(
                      fontSize: 12.sp,
                      fontWeight: FontWeight.bold,
                      color: Colors.white24,
                    ),
                  ),
                  Text(
                    "Joined in 2025",
                    style: TextStyle(
                      fontSize: 12.sp,
                      fontWeight: FontWeight.bold,
                      color: Colors.white24,
                    ),
                  ),
                ],
              ),
              SizedBox(height: 20.h),
              Container(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "My Wishlists",
                      style: TextStyle(
                        fontSize: 14.sp,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                    ListTile(
                      leading: Container(
                        height: 40.h,
                        width: 40.w,
                        decoration: BoxDecoration(
                          color: AllColors.secondaryColor,
                          shape: BoxShape.circle,
                        ),
                        child: Center(
                          child: Icon(
                            Icons.favorite_border,
                            color: Colors.white,
                          ),
                        ),
                      ),
                      title: Text(
                        "Drem Destinations",
                        style: TextStyle(
                          fontSize: 12.sp,
                          color: Colors.white70,
                        ),
                      ),
                      subtitle: Text(
                        "12 Place",
                        style: TextStyle(fontSize: 10, color: Colors.white70),
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(height: 20.h),
              Container(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Account",
                      style: TextStyle(
                        fontSize: 14.sp,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                    ListTile(
                      leading: Container(
                        height: 40.h,
                        width: 40.w,
                        decoration: BoxDecoration(
                          color: AllColors.secondaryColor,
                          shape: BoxShape.circle,
                        ),
                        child: Center(
                          child: Icon(Icons.settings, color: Colors.white),
                        ),
                      ),
                      title: Text(
                        "Change password",
                        style: TextStyle(
                          fontSize: 12.sp,
                          color: Colors.white70,
                        ),
                      ),
                    ),
                    ListTile(
                      leading: Container(
                        height: 40.h,
                        width: 40.w,
                        decoration: BoxDecoration(
                          color: AllColors.secondaryColor,
                          shape: BoxShape.circle,
                        ),
                        child: Center(
                          child: Icon(Icons.safety_check, color: Colors.white),
                        ),
                      ),
                      title: Text(
                        "Privacy Policy",
                        style: TextStyle(
                          fontSize: 12.sp,
                          color: Colors.white70,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(height: 90.h),
              ElevatedButton(
                onPressed: () {},
                child: Text("Logout", style: TextStyle(color: Colors.white)),
                style: ElevatedButton.styleFrom(
                  backgroundColor: AllColors.secondaryColor,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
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
