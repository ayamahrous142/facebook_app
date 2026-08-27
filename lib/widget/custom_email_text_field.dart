import 'package:flutter/material.dart';

class CustomEmailTextField extends StatefulWidget {
  @override
  State<CustomEmailTextField> createState() => _CustomEmailTextFieldState();
}

class _CustomEmailTextFieldState extends State<CustomEmailTextField> {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: TextFormField(
        keyboardType: TextInputType.emailAddress,
        onFieldSubmitted: (value) {
          print("User submitted email: $value");
        },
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
          fillColor: const Color(0xff898F9C),
          hintText: ' Mobile Number or Email Address',
          hintStyle: TextStyle(color: Color(0xff898F9C), fontSize: 16),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(16),
            borderSide: BorderSide(color: Color(0xff898F9C)),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(16),
            borderSide: BorderSide(color: Color(0xff898F9C)),
          ),
        ),
      ),
    );
  }
}
