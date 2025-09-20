
import 'package:flutter/material.dart';
import '../constants/colors.dart';

class SpecialtyChips extends StatelessWidget {
  final List<Map<String, dynamic>> categories = [
    {'icon': Icons.favorite, 'label': 'قلب', 'color': Colors.red},
    {'icon': Icons.density_small_sharp, 'label': 'أسنان', 'color': Colors.blue},
    {'icon': Icons.visibility, 'label': 'عيون', 'color': Colors.green},
    {'icon': Icons.healing, 'label': 'عظام', 'color': Colors.orange},
  ];

   SpecialtyChips({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 100,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: categories.length,
        itemBuilder: (context, index) {
          return Container(
            margin: EdgeInsets.symmetric(horizontal: 8),
            child: Column(
              children: [
                Container(
                  decoration: BoxDecoration(
                    color: categories[index]['color'].withOpacity(0.1),
                    borderRadius: BorderRadius.circular(15),
                  ),
                  padding: EdgeInsets.all(15),
                  child: Icon(
                    categories[index]['icon'],
                    size: 30,
                    color: categories[index]['color'],
                  ),
                ),
                SizedBox(height: 5),
                Text(
                  categories[index]['label'],
                  style: TextStyle(
                    color: AppColors.textDark,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
