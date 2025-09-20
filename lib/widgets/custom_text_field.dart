import 'package:flutter/material.dart';
import '../constants/colors.dart';

class CustomTextField extends StatelessWidget {
  final String label;
  final bool isPassword;
  final TextInputType? keyboardType;
  final IconData? prefixIcon;
  final void Function(String?)? onsaved ;
  // final TextEditingController? controller ;

  const CustomTextField({super.key, 
    required this.label,
    this.isPassword = false,
    this.keyboardType,
    this.prefixIcon,
    this.onsaved ,
    
  
  });

  @override
  Widget build(BuildContext context) {
    return TextFormField(
    //   controller: controller,
      obscureText: isPassword,
      keyboardType: keyboardType,
      decoration: InputDecoration(
        labelText: label,
        prefixIcon: prefixIcon != null ? Icon(prefixIcon) : null,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: BorderSide(color: AppColors.primary),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: BorderSide(color: AppColors.primary, width: 2),
        ),
      ),
    );
  }
}
