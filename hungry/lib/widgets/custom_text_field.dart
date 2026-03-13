import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:hungry/core/constants/app_colors.dart';

class CustomTextField extends StatefulWidget {
  const CustomTextField({
    super.key,
    required this.hint,
    required this.isPassowrd,
    required this.controller,
  });
  final TextEditingController controller;
  final String hint;
  final bool isPassowrd;

  @override
  State<CustomTextField> createState() => _CustomTextFieldState();
}

class _CustomTextFieldState extends State<CustomTextField> {
  late bool _obscureText;
  @override
  void initState() {
    _obscureText = widget.isPassowrd;
    super.initState();
  }

  void _toggelPassword() {
    setState(() {
      _obscureText = !_obscureText;
    });
  }

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: widget.controller,
      cursorHeight: 20,
      cursorColor: AppColors.primaryColor,
      validator: (value) {
        if (value == null || value.isEmpty) {
          return 'Please fill the ${widget.hint}';
        }
        null;
      },
      obscureText: _obscureText,

      decoration: InputDecoration(
        suffixIcon: widget.isPassowrd
            ? GestureDetector(
                onTap: () => _toggelPassword(),
                child: Icon(CupertinoIcons.eye_fill),
              )
            : null,
        enabledBorder: OutlineInputBorder(
          borderSide: BorderSide(color: Colors.white),
        ),
        focusedBorder: OutlineInputBorder(
          borderSide: BorderSide(color: Colors.white),
        ),
        hintText: widget.hint,
        filled: true,
      ),
    );
  }
}
