class ValidatorsAuth {
  static String? email(String? value) {
    final v = value?.trim() ?? '';
    if (v.isEmpty) return 'البريد الإلكتروني مطلوب';
    final emailReg = RegExp(r'^[\w\.-]+@([\w-]+\.)+[\w-]{2,}$');
    if (!emailReg.hasMatch(v)) return 'صيغة البريد الإلكتروني غير صحيحة';
    return null;
  }

  static String? password(String? value) {
    final v = value ?? '';
    if (v.isEmpty) return 'كلمة المرور مطلوبة';
    if (v.length < 8) return 'يجب أن تكون 8 أحرف على الأقل';
    if (!RegExp(r'[A-Z]').hasMatch(v))
      return 'يجب أن تحتوي على حرف كبير واحد على الأقل';
    if (!RegExp(r'[a-z]').hasMatch(v))
      return 'يجب أن تحتوي على حرف صغير واحد على الأقل';
    if (!RegExp(r'\d').hasMatch(v))
      return 'يجب أن تحتوي على رقم واحد على الأقل';

    return null;
  }
}
