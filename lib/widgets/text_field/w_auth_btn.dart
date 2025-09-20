import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class WidgetAuthBtn extends StatelessWidget {
  const WidgetAuthBtn({
    super.key,
    this.onTap,
    required this.nameBtn,
  });
  final void Function()? onTap;
  final String nameBtn;
  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Container(
        height: 45.5,
        width: double.infinity,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          gradient: LinearGradient(colors: [Colors.red, Colors.blue]),
          borderRadius: BorderRadius.circular(7),
        ),
        child: Text(
          nameBtn,
          style: TextStyle(
            fontSize: 22,
            color: Colors.white,
          ),
        ),
      ),
    );
  }
}
