import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:medical_booking_app/constants/colors.dart';
import 'package:water_drop_nav_bar/water_drop_nav_bar.dart';

class WidgetNavBar extends StatelessWidget {
  const WidgetNavBar({
    super.key,
    required this.callBack,
    required this.currentSelected,
  });

  final int currentSelected;
  final Function(int) callBack;
  @override
  Widget build(BuildContext context) {
    return WaterDropNavBar(
      waterDropColor: AppColors.background,
      backgroundColor: AppColors.primary,
      selectedIndex: currentSelected,
      onItemSelected: callBack,
      barItems: [
        BarItem(
            filledIcon: Icons.home_rounded, outlinedIcon: Icons.home_outlined),
        BarItem(
            filledIcon: Icons.search_outlined,
            outlinedIcon: Icons.search_rounded),
        BarItem(
            filledIcon: Icons.medication_liquid_outlined,
            outlinedIcon: Icons.medication_liquid_sharp),
       BarItem(
            filledIcon: Icons.book_rounded ,
            outlinedIcon:Icons.book_outlined), 

      //   BarItem(
      //       filledIcon: CupertinoIcons.profile_circled,
      //       outlinedIcon: CupertinoIcons.profile_circled),
      
      ],
    );
  }
}
