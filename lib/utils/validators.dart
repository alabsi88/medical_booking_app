class FormValidator {
  static String? validateEmail(String? value) {
    if (value == null || value.isEmpty) return 'مطلوب إدخال البريد';
    if (!RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$').hasMatch(value)) {
      return 'البريد الإلكتروني غير صحيح';
    }
    return null;
  }

  static String? validatePassword(String? value) {
    if (value == null || value.isEmpty) return 'مطلوب إدخال كلمة المرور';
    if (value.length < 6) return 'يجب أن تكون 6 أحرف على الأقل';
    return null;
  }

  static String? validateName(String? value) {
    if (value == null || value.isEmpty) return 'مطلوب إدخال الاسم';
    return null;
  }

  static String? validatePhone(String? value) {
    if (value == null || value.isEmpty) return 'مطلوب إدخال الجوال';
    if (!RegExp(r'^[0-9]{10}$').hasMatch(value)) {
      return 'رقم الجوال غير صحيح';
    }
    return null;
  }
}