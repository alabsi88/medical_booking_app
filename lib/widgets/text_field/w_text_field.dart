import 'package:flutter/material.dart';

class WidgetTextField extends StatelessWidget {
  const WidgetTextField({
    super.key,
    this.labelT,
    this.isPass = false,
    this.icon,
    this.onSaved,
  });

  final String? labelT;
  final bool isPass;
  final IconData? icon;
  final void Function(String?)? onSaved;
  @override
  Widget build(BuildContext context) {
    return TextFormField(
      cursorColor: Colors.red,
      obscureText: isPass,
      obscuringCharacter: '➕',
      onSaved: onSaved,
      decoration: InputDecoration(
          labelText: labelT,
          //  helperText: 'enter your username ',
          border: InputBorder.none,

          //
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(6),
            borderSide: BorderSide(color: Colors.black),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(6),
            borderSide: BorderSide(color: Colors.green),
          ),
          prefixIcon: Icon(icon)),
    );
  }
}
