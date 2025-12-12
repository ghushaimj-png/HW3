// lib/widgets/input_field.dart
import 'package:flutter/material.dart';

class InputField extends StatelessWidget {
  final String title;
  final String hint;
  final TextEditingController controller;
  final bool? enabled;
  final TextInputType? keyboardType;
  final FormFieldValidator<String>? validator;

  const InputField({
    Key? key,
    required this.title,
    required this.hint,
    required this.controller,
    this.enabled,
    this.keyboardType,
    this.validator,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(title),
        const SizedBox(height: 8),
        TextFormField(
          controller: controller,
          enabled: enabled ?? true,
          keyboardType: keyboardType,
          validator: validator,
          decoration: InputDecoration(
            hintText: hint,
          ),
        ),
        const SizedBox(height: 12),
      ],
    );
  }
}
