import 'package:flutter/material.dart';

class MyField extends StatelessWidget {
  final String label;
  final TextInputAction? action;
  final IconData? icon;
  

  const new({required this.label, required this.action, this.icon, super.key});

  @override
  Widget build(BuildContext context) {
    GlobalKey<FormState> formKey = GlobalKey<FormState>();
    GlobalKey<FormState> formKey2 = GlobalKey<FormState>();
    return Form(
      key: formKey,
      child: TextFormField(
        validator: (value) {
          if (value == null || value.isEmpty) {
            return '$label is required';
          }
          return null;
        },
        textInputAction: action,
        decoration: InputDecoration(
          border: OutlineInputBorder(
            borderSide: BorderSide(
              color: const Color.fromARGB(123, 158, 158, 158),
            ),
            borderRadius: BorderRadius.circular(8),
          ),
          enabledBorder: OutlineInputBorder(
            borderSide: BorderSide(
              color: const Color.fromARGB(123, 158, 158, 158),
            ),
            borderRadius: BorderRadius.circular(8),
          ),
          focusedBorder: OutlineInputBorder(
            borderSide: BorderSide(
              color: const Color.fromARGB(123, 158, 158, 158),
            ),
            borderRadius: BorderRadius.circular(8),
          ),
          fillColor: Colors.grey,
          label: Text(label),
          hintText: label,

          suffixIcon: Icon(icon),
        ),
      ),
    );
  }
}
