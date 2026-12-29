class Validators {
  static String? validateEmail(String? email) {
    final trimmed = email?.trim() ?? '';
    if (trimmed.isEmpty) {
      return 'Enter email';
    }
    final emailRegex = RegExp(
      r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$',
    );
    if (!emailRegex.hasMatch(trimmed)) {
      return 'Enter valid email';
    }
    return null;
  }

  static String? validatePassword(String? password) {
    final trimmed = password?.trim() ?? '';
    if (trimmed.isEmpty) {
      return 'Enter password';
    }
    if (trimmed.length < 6) {
      return 'Password must be at least 6 characters';
    }
    return null;
  }

  static String? validateName(String? name) {
    final trimmed = name?.trim() ?? '';
    if (trimmed.isEmpty) {
      return 'Enter name';
    }
    if (trimmed.length < 3) {
      return 'Name must be at least 3 characters';
    }
    return null;
  }

  static String? mobile(String? value) {
    final input = value?.trim() ?? '';
    if (input.isEmpty) {
      return 'Mobile number is required';
    }

    final normalized = input.replaceAll(RegExp(r'[\s\-()]'), '');

    final egyptMobile = RegExp(r'^(?:\+20|0020|0)?1[0125][0-9]{8}$');
    if (!egyptMobile.hasMatch(normalized)) {
      return 'Enter a valid mobile number';
    }

    return null;
  }

  static String? validateDateOfBirth(String? date) {
    final trimmed = date?.trim() ?? '';
    if (trimmed.isEmpty) {
      return 'Enter date of birth';
    }
    return null;
  }

  static String? validateEmpty(String? value) {
    final trimmed = value?.trim() ?? '';
    if (trimmed.isEmpty) {
      return 'Enter value';
    }
    return null;
  }
}
