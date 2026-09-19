// ignore: file_names
import 'package:flutter/material.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';

class MyTextfield extends StatelessWidget {
  final TextEditingController _controller;
  final String label;
  final IconButton? suffixIcon;
  final bool obscure;
  const MyTextfield({
    super.key,
    required this._controller,
    required this.label,
    this.suffixIcon,
    this.obscure = false,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 48.h,
      width: 327.w,
      child: TextFormField(
        controller: _controller,
        obscureText: obscure,
        decoration: InputDecoration(
          suffixIcon: suffixIcon,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10),
            borderSide: BorderSide(width: 1, color: Color(0xFFDFE1E7)),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10),
            borderSide: BorderSide(color: Color(0xFF409B69), width: 1),
          ),
          label: Text(
            label,
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w500,
              color: Color(0xff0D0D12),
            ),
          ),
        ),
      ),
    );
  }
}
