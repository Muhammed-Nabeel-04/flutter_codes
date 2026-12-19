class ProfileValidation {
  String? nameValidator(String? value) {
    if (value == null || value.isEmpty) {
      return 'Please enter name';
    }
    return null;
  }

  String? rollValidation(String? value) {
    if (value == null || value.isEmpty) return 'Please enter roll number';
    if (int.tryParse(value.trim()) != 0) {
      return 'Please enter valid roll number';
    }
    return null;
  }
}
