import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
class CustomButton extends StatelessWidget {
  final String label;
  final Function()? onTap;
  const CustomButton({Key? key, required this.label, required this.onTap}) : super(key: key);
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
          width: 120,
          height: 55,
          decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(20),
              color: Color(
                  0xFF4A86A1)
          ),
          child: Center(
            child: Text(
                label,
                style: TextStyle (
                  color: Colors.grey[200],
                  fontWeight: FontWeight.w600,
                  fontSize: 18
                )
            ),
          )
      ),);}}
