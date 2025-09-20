import 'package:flutter/material.dart';
import 'package:medical_booking_app/screens/auth/login_screen.dart';
import 'package:medical_booking_app/screens/booking_screen2.dart';
import 'package:medical_booking_app/screens/home_screen.dart';
import 'package:medical_booking_app/screens/medication_screen.dart';
import 'package:medical_booking_app/screens/profile_screen.dart';
import 'package:medical_booking_app/screens/search_screen.dart';

import '../widgets/w_appbar.dart';
import '../widgets/w_bottom_nav_bar.dart';
// import 'package:flutter_study/widget/article/w_body_article.dart';
// import 'package:flutter_study/widget/favorite/w_body_fav.dart';
// import 'package:flutter_study/widget/upload/w_body_upload.dart';
// import 'package:flutter_study/widget/video/w_body_video.dart';
// import 'package:flutter_study/widget/w_appbar.dart';
// import 'package:flutter_study/widget/w_bottom_nav_bar.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int crSelected = 0;
  late PageController controller;

  List<Widget> pageview = [
    HomeScreen(),
    SearchScreen(),
     MedicationScreen(),
    BookingsScreen()
   // BookingsScreennnn()

   
  ];

  @override
  void initState() {
    super.initState();
    controller = PageController(initialPage: crSelected);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
   //   appBar: WidgetAppBar(title: "Medical Booking "),
      drawer: Drawer(),
      bottomNavigationBar: WidgetNavBar(
        currentSelected: crSelected,
        callBack: (newIndex) {
          crSelected = newIndex;
          controller.animateToPage(crSelected,
              duration: Duration(milliseconds: 400), curve: Curves.linear);
          setState(() {});
        },
      ),
      body: PageView(
        controller: controller,
        children: pageview,
        onPageChanged: (value) {
          crSelected = value;
        },
      ),
    );
  }
}
