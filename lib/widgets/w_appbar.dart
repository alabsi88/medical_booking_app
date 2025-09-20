import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:medical_booking_app/constants/colors.dart';

class WidgetAppBar extends StatelessWidget implements PreferredSizeWidget {
  final String title;

  const WidgetAppBar({super.key,
   required this.title
   });

 
  @override
  Widget build(BuildContext context) {
    return AppBar(
      iconTheme: IconThemeData(size: 35, color: Colors.white),
      backgroundColor: AppColors.primary,
      title: Text(title , style: GoogleFonts.blackOpsOne(fontSize: 33)),
      centerTitle: true,
      actions: [
        Padding(
          padding: const EdgeInsets.all(8.0),
          child: Badge(
            label: Text('11'),
            child: Icon(CupertinoIcons.bell_solid),
          ),
        )
      ],
    );
  }

  @override
  Size get preferredSize => Size.fromHeight(AppBar().preferredSize.height);
}
