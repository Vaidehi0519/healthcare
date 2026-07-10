import 'package:flutter/material.dart';
import 'package:healthcare/ui/theme/app_text_styles.dart';

class AuthTextField extends StatelessWidget {
  const AuthTextField({
    super.key,
    required this.hintText,
    required this.icon,
    this.keyboardType,
    this.controller,
    this.errorText,
    this.obscureText = false,
    this.trailing,
  });

  final String hintText;
  final IconData icon;
  final TextInputType? keyboardType;
  final TextEditingController? controller;
  final String? errorText;
  final bool obscureText;
  final Widget? trailing;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 55,
      child: TextField(
        cursorColor: const Color(0xFF3F82F6),
        keyboardType: keyboardType,
        obscureText: obscureText,
        style: AppTextStyles.authInput,
        controller: controller,
        decoration: InputDecoration(
          filled: true,
          fillColor: const Color(0xFFFBFCFE),
          hintText: hintText,
          hintStyle: AppTextStyles.authHint,
          errorText: errorText,
          prefixIcon: Padding(
            padding: const EdgeInsets.only(left: 19, right: 14),
            child: Icon(icon, color: const Color(0xFFA6A6A6), size: 24),
          ),
          prefixIconConstraints: const BoxConstraints(
            minWidth: 64,
            minHeight: 55,
          ),
          suffixIcon: trailing,
          contentPadding: const EdgeInsets.symmetric(vertical: 17),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(5),
            borderSide: const BorderSide(color: Color(0xFFE0E0E0)),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(5),
            borderSide: const BorderSide(color: Color(0xFF3F82F6)),
          ),
        ),
      ),
    );
  }
}
