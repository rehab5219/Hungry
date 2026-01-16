import 'package:flutter/material.dart';
import 'package:hungry/core/constants/styles.dart';
import 'package:iconsax/iconsax.dart';

class CustomTextfield extends StatefulWidget {
  const CustomTextfield({
    super.key,
    required this.hint,
    required this.isPassword,
    required this.controller,
  });

  final String hint;
  final bool isPassword;
  final TextEditingController controller;

  @override
  State<CustomTextfield> createState() => _CustomTextfieldState();
}

class _CustomTextfieldState extends State<CustomTextfield> {
  late bool _obscureText;

  @override
  void initState() {
    super.initState();
    _obscureText = widget.isPassword;
  }

  void _togglePassword() {
    setState(() {
      _obscureText = !_obscureText;
    });
  }

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: widget.controller,
      cursorColor: Colors.white,
      style: getSmallTextStyle(color: Colors.white),
      cursorHeight: 20,
      validator: (v) {
        if (v == null || v.isEmpty) {
          return 'Please enter the ${widget.hint}';
        }
        return null;
      },
      obscureText: _obscureText,
      decoration: InputDecoration(
        suffixIcon:
            widget.isPassword
                ? GestureDetector(
                  onTap: _togglePassword,
                  child: Icon(
                    _obscureText ? Iconsax.eye : Iconsax.eye_slash,
                    color: Colors.white,
                  ),
                )
                : null,
        enabledBorder: const OutlineInputBorder(
          borderRadius: BorderRadius.all(Radius.circular(15)),
          borderSide: BorderSide(color: Colors.white),
        ),
        focusedBorder: const OutlineInputBorder(
          borderRadius: BorderRadius.all(Radius.circular(15)),
          borderSide: BorderSide(color: Colors.white),
        ),
        errorBorder: const OutlineInputBorder(
          borderRadius: BorderRadius.all(Radius.circular(15)),
          borderSide: BorderSide(color: Colors.red),
        ),
        focusedErrorBorder: const OutlineInputBorder(
          borderRadius: BorderRadius.all(Radius.circular(15)),
          borderSide: BorderSide(color: Colors.red),
        ),
        hintText: widget.hint,
        hintStyle: getSmallTextStyle(color: Colors.white),
        fillColor: Colors.transparent,
        filled: true,
      ),
    );
  }
}
