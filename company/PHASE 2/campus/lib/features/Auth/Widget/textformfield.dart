import 'package:material_ui/material_ui.dart';

class Textformfield extends StatelessWidget {
  final TextEditingController controller;
  final String label;
  final String hint;
  final String? Function(String? value)? validator;

  const new({
    super.key,
    required this.controller,
    this.validator,
    required this.label,
    required this.hint,
  });

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      decoration: InputDecoration(
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(16)),
        label: Text(label),
        hint: Text(hint),
      ),
      validator: validator,
    );
  }
}
