class ValidatorsAuth {
  static String? email(String? value) {
    final v = value?.trim() ?? '';
    if (v.isEmpty) return 'Email is required';
    final emailReg = RegExp(r'^[\w\.-]+@([\w-]+\.)+[\w-]{2,}$');
    if (!emailReg.hasMatch(v)) return 'Invalid email format';
    return null;
  }

  static String? password(String? value) {
    final v = value ?? '';
    if (v.isEmpty) return 'Password is required';
    if (v.length < 8) return 'Must be at least 8 characters';
    if (!RegExp(r'[A-Z]').hasMatch(v))
      return 'Must contain at least one uppercase letter';
    if (!RegExp(r'[a-z]').hasMatch(v))
      return 'Must contain at least one lowercase letter';
    if (!RegExp(r'\d').hasMatch(v))
      return 'Must contain at least one number';

    return null;
  }
}
