import 'package:flutter/material.dart';
import 'package:medical_booking_app/constants/colors.dart';

class RatingChart extends StatelessWidget {
  final double rating;

  const RatingChart({super.key, required this.rating});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'التقييم العام',
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
        SizedBox(height: 10),
        Row(
          children: [
            Text(
              rating.toString(),
              style: TextStyle(
                fontSize: 32,
                fontWeight: FontWeight.bold,
                color: AppColors.secondary,
              ),
            ),
            SizedBox(width: 10),
            Icon(Icons.star, color: AppColors.secondary),
          ],
        ),
        LinearProgressIndicator(
          value: rating / 5,
          backgroundColor: Colors.grey[300],
          valueColor: AlwaysStoppedAnimation<Color>(AppColors.secondary),
        ),
      ],
    );
  }
}
