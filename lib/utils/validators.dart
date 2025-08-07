class Validators {
  Validators._(); // Prevent instantiation

  static String? isEmpty(String? value, {String fieldName = 'Field'}) {
    if (value == null || value.trim().isEmpty) {
      return '$fieldName cannot be empty';
    }
    return null;
  }

  static String? isEmail(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Email cannot be empty';
    }
    final emailRegex = RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$');
    if (!emailRegex.hasMatch(value.trim())) {
      return 'Enter a valid email address';
    }
    return null;
  }

  static String? isPassword(String? value, {int minLength = 6}) {
    if (value == null || value.isEmpty) {
      return 'Password cannot be empty';
    }
    if (value.length < minLength) {
      return 'Password must be at least $minLength characters long';
    }
    return null;
  }

  static String? isPhone(String? value) {
    if (value == null || value.isEmpty) {
      return 'Phone number cannot be empty';
    }
    final phoneRegex = RegExp(r'^[0-9]{10}$');
    if (!phoneRegex.hasMatch(value)) {
      return 'Enter a valid 10-digit phone number';
    }
    return null;
  }

  static String? isName(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Name cannot be empty';
    }
    if (value.trim().length < 2) {
      return 'Enter a valid name';
    }
    return null;
  }

  static String? isFiled(String? value,{String? text}) {
    if (value == null || value.trim().isEmpty) {
      return '$text cannot be empty';
    }

    return null;
  }

  static String? isMobile(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Mobile number cannot be empty';
    }
    final pattern = RegExp(r'^\d{10}$'); // basic 10-digit number check
    if (!pattern.hasMatch(value.trim())) {
      return 'Enter a valid 10-digit mobile number';
    }
    return null;
  }

  static String? isAmount(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Amount cannot be empty';
    }
    final number = double.tryParse(value);
    if (number == null || number <= 0) {
      return 'Enter a valid amount greater than zero';
    }
    return null;
  }
}
