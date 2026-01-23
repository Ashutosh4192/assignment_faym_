class Validators {
  static String? notEmpty(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'This field is required';
    }
    return null;
  }

  static String? username(String? value) {
    if (value == null || value.length < 3) {
      return 'Minimum 3 characters required';
    }
    return null;
  }

  static String? age(DateTime? dob) {
    if (dob == null) return 'Please select date of birth';
    final age = DateTime.now().year - dob.year;
    if (age < 13) return 'User must be at least 13 years old';
    return null;
  }
}
