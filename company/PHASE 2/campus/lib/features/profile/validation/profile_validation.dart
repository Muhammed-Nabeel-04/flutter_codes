class ProfileValidation {
  String? nameValidator(String? value) {
    if (value == null || value.isEmpty) {
      return 'Please enter name';
    }
    return null;
  }

  String? rollValidation(String? value) {
    if (value == null || value.isEmpty) return 'Please enter roll number';
    if (int.tryParse(value.trim()) == null) {
      return 'Please enter valid roll number';
    }
    return null;
  }

  String? classValidation(String? value){
        if (value == null || value.isEmpty) return 'Please enter Class';
        return null;

  }

  String? phoneValidation(String? value){
        if (value == null || value.isEmpty) return 'Please enter phone';
        // log(int.tryParse(value.trim()).toString());
        if (int.tryParse(value.trim()) == null) return 'Enter a valid phone number';
        if (value.length < 10) return 'Not a valid phone number';
        return null;

  }
}
