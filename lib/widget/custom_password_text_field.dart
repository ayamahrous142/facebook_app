import 'package:flutter/material.dart';

class CustomPasswordTextField extends StatelessWidget {
  const CustomPasswordTextField({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: TextFormField(
        keyboardType: TextInputType.visiblePassword,
        onFieldSubmitted: (value) {},
        validator: (value) {
          if (value == null || value.isEmpty) {
            return 'Email cannot be empty';
          }

          final emailRegex = RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$');
          if (!emailRegex.hasMatch(value)) {
            return 'Please enter a valid email address';
          }
          return null;
        },
        decoration: InputDecoration(
          suffixIcon: Icon(Icons.visibility_off, color: Color(0xff898F9C)),
          hintText: ' Password',
          hintStyle: TextStyle(color: Color(0xff909090), fontSize: 16),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(16),
            borderSide: BorderSide(color: Color(0xff909090)),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(16),
            borderSide: BorderSide(color: Color(0xff909090)),
          ),
        ),
      ),
    );
  }
}
