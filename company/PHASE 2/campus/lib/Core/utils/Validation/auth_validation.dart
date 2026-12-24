class AuthValidation {
  String? emailValidation(String? value) {
    if (value == null || value.isEmpty) {
      return 'Enter Email';
    }
    final reg = RegExp(r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$');
    if (!reg.hasMatch(value.trim())) {
      return 'Enter valid email';
    }
    return null;
  }

  String? passwValidationSignUp(String? value) {
    if (value == null || value.isEmpty) {
      return 'Enter Password';
    }
    if (value.trim().length < 6) {
      return 'must be above 6';
    }
    return null;
  }

  String? passwValidation(String? value) {
    if (value == null || value.isEmpty) {
      return 'Enter Password';
    }
    return null;
  }

  String? confirmPasswValidation(String? value, String password) {
    if (value == null || value.isEmpty) {
      return 'Confirm Password';
    }
    if (value.trim().length < 6) {
      return 'must be above 6 digits';
    }
    if (value.trim() != password) {
      return 'password do not match';
    }
    return null;
  }

  String? userNameValidation(String? value) {
    if (value == null || value.isEmpty) {
      return 'Enter Username';
    }
    if (value.trim().length < 6) {
      return 'must be above 6';
    }
    return null;
  }

  String? studentIdValidation(String? value) {
    if (value == null || value.isEmpty) {
      return 'Enter Student Id';
    }
    return null;
  }


  String? subjectValidation(String? value) {
    if (value == null || value.isEmpty) {
      return 'Enter Student Id';
    }
    return null;
  }

  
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



