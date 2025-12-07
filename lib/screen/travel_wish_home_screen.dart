import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:travel/const/all_colors.dart';
import 'package:travel/screen/travel_details_screen.dart';

class TravelWishHomeScreen extends StatefulWidget {
  const TravelWishHomeScreen({super.key});

  @override
  State<TravelWishHomeScreen> createState() => _TravelWishHomeScreenState();
}

class _TravelWishHomeScreenState extends State<TravelWishHomeScreen> {
  TextEditingController searchClt = TextEditingController();
  List images = [
    "assets/images/png/0.png",
    "assets/images/png/t.png",
    "assets/images/png/tt.png",
    "assets/images/png/ttt.png",
    "assets/images/png/y.png",
    "assets/images/png/yy.png",
    "assets/images/png/yyy.png",
    "assets/images/png/u.png",
    "assets/images/png/uu.png",
  ];

  List text = ["All", "Beach", "Mountain", "City", "History"];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AllColors.bodyColor,
      appBar: AppBar(
        backgroundColor: AllColors.bodyColor,
        leading: Icon(Icons.tune, color: Colors.white),
        title: Text(
          "TravelWish",
          style: TextStyle(
            fontSize: 18.sp,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
        centerTitle: true,
        actions: [
          Icon(Icons.search, color: Colors.white),
          SizedBox(width: 8.w),
        ],
      ),
      body: Padding(
        padding: EdgeInsets.all(15),
        child: SingleChildScrollView(
          child: Column(
            children: [
              TextField(
                controller: searchClt,
                style: TextStyle(color: Colors.white),
                decoration: InputDecoration(
                  suffixIcon: Icon(Icons.cancel_outlined, color: Colors.white),
                  prefixIcon: Icon(Icons.search, color: Colors.white),
                  hintText: "Search",
                  filled: true,
                  fillColor: AllColors.secondaryColor,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: BorderSide.none,
                  ),
                ),
              ),
              SizedBox(height: 10.h),
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Container(
                  height: 30,
                  // color: AllColors.secondaryColor,
                  child: ListView.builder(
                    scrollDirection: Axis.horizontal,
                    itemCount: text.length,
                    itemBuilder: (context, index) {
                      final texts = text[index];
                      return Card(
                        color: AllColors.secondaryColor,
                        margin: EdgeInsets.symmetric(horizontal: 5),
                        child: Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Container(
                            width: 100,
                            alignment: Alignment.center,
                            child: Text(
                              texts,
                              style: TextStyle(color: Colors.white),
                              textAlign: TextAlign.center,
                            ),
                          ),
                        ),
                      );
                    },
                  ),
                ),
              ),
              SizedBox(height: 20.h),
              GridView.builder(
                shrinkWrap: true,
                physics: NeverScrollableScrollPhysics(),
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  mainAxisSpacing: 6,
                  crossAxisSpacing: 6,
                ),
                itemCount: images.length,
                itemBuilder: (context, index) {
                  final image = images[index];
                  return InkWell(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) =>
                              TravelDetailsScreen(images: image),
                        ),
                      );
                    },
                    child: Container(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(10),
                        image: DecorationImage(
                          image: AssetImage(image),
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
