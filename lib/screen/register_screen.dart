import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:travel/const/all_colors.dart';
import 'package:travel/screen/login_screen.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  TextEditingController nameClt = TextEditingController();
  TextEditingController emailClt = TextEditingController();
  TextEditingController passwordClt = TextEditingController();
  TextEditingController confirmpassClt = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AllColors.bodyColor,
      appBar: AppBar(
        backgroundColor: AllColors.bodyColor,
        leading: IconButton(
          onPressed: () {
            Navigator.pop(context);
          },
          icon: Icon(Icons.arrow_back, color: Colors.white),
        ),
        title: Text(
          "Sin Up",
          style: TextStyle(
            fontSize: 20.sp,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 16.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: 20.h),
              Text(
                "Name",
                style: TextStyle(
                  fontSize: 12.sp,
                  fontWeight: FontWeight.bold,
                  color: Colors.grey,
                ),
              ),
              SizedBox(height: 4.h),

              TextField(
                controller: nameClt,
                style: TextStyle(color: Colors.white),
                decoration: InputDecoration(
                  filled: true,
                  fillColor: AllColors.secondaryColor,
                  suffixIcon: Icon(
                    Icons.text_snippet_outlined,
                    color: Colors.white24,
                  ),
                  hintText: "Name",
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: BorderSide.none,
                  ),
                ),
              ),
              SizedBox(height: 20.h),
              Text(
                "Email",
                style: TextStyle(
                  fontSize: 12.sp,
                  fontWeight: FontWeight.bold,
                  color: Colors.grey,
                ),
              ),
              SizedBox(height: 4.h),

              TextField(
                style: TextStyle(color: Colors.white),
                controller: emailClt,
                decoration: InputDecoration(
                  suffixIcon: Icon(Icons.email, color: Colors.white24),
                  hintText: "email",
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: BorderSide.none,
                  ),
                  filled: true,
                  fillColor: AllColors.secondaryColor,
                ),
              ),
              SizedBox(height: 20.h),
              Text(
                "Password",
                style: TextStyle(
                  fontSize: 12.sp,
                  fontWeight: FontWeight.bold,
                  color: Colors.grey,
                ),
              ),
              SizedBox(height: 4.h),
              TextField(
                style: TextStyle(color: Colors.white),
                controller: passwordClt,
                decoration: InputDecoration(
                  suffixIcon: Icon(Icons.visibility_off, color: Colors.white24),
                  hintText: "Password",
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: BorderSide.none,
                  ),
                  filled: true,
                  fillColor: AllColors.secondaryColor,
                ),
              ),
              SizedBox(height: 20.h),
              Text(
                "Confirm password",
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  color: Colors.grey,
                  fontSize: 12.sp,
                ),
              ),
              SizedBox(height: 4.h),
              TextField(
                style: TextStyle(color: Colors.white),
                controller: confirmpassClt,
                decoration: InputDecoration(
                  suffixIcon: Icon(Icons.visibility_off, color: Colors.white24),
                  hintText: "Confirm Password",
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: BorderSide.none,
                  ),
                  filled: true,
                  fillColor: AllColors.secondaryColor,
                ),
              ),
              SizedBox(height: 30.h),
              Row(
                children: [
                  Icon(Icons.check_box_outline_blank, color: Colors.white),

                  SizedBox(width: 10.w),
                  Text(
                    "I agree to the Terms & Conditions",
                    style: TextStyle(color: Colors.white),
                  ),
                ],
              ),
              SizedBox(height: 60.h),
              Center(
                child: ElevatedButton(
                  onPressed: () {},
                  child: Text(
                    "Sigin",
                    style: TextStyle(
                      fontSize: 12.sp,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Color(0xff2B8CED),
                    padding: EdgeInsets.symmetric(
                      horizontal: 150.h,
                      vertical: 8.w,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                ),
              ),
              SizedBox(height: 60.h),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    "Already have an account?",
                    style: TextStyle(
                      fontSize: 14.sp,
                      fontWeight: FontWeight.w600,
                      color: Colors.grey,
                    ),
                  ),
                  SizedBox(width: 4.w),
                  TextButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => LoginScreen()),
                      );
                    },
                    child: Text(
                      "Login",
                      style: TextStyle(
                        fontSize: 14.sp,
                        fontWeight: FontWeight.w600,
                        color: Colors.grey,
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
