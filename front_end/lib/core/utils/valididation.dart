String? validateEmail(String? value) {
  if (value == null || value.trim().isEmpty) {
    return 'البريد الإلكتروني مطلوب';
  }

  // Regex بسيط لفحص صيغة الإيميل
  final emailRegex = RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$');
  if (!emailRegex.hasMatch(value.trim())) {
    return 'صيغة البريد الإلكتروني غير صحيحة';
  }

  return null;
}

String? validateBio(String? value) {
  if (value!.length < 10) {
    return 'يرجى كتابة نبذة لا تقل عن 10 أحرف';
  }
  return null;
}

String? validatePassword(String? value) {
  //  final passwordRegExp = RegExp(r'([a-z])*([A-Z])*$');
  //(?=.*[@$!%*?&])[A-Za-z\d@$!%*?&]{8,}
  if (value == null || value.isEmpty) {
    return 'كلمة المرور مطلوبة';
  }
  // if (!passwordRegExp.hasMatch(value)) {
  //   return 'يجب أن تحتوي على أحرف كبيرة وصغيرة وأرقام ورموز خاصة';
  // }
  // if (!passwordRegex.hasMatch(value.trim())) {
  //   return 'كلمة السر يجب ان تضم أحرف صغيرة وكبيرة وأرقام ورموز خاصة';
  // }

  if (value.length < 8) {
    return 'كلمة المرور يجب أن تكون 8 أحرف على الأقل';
  }

  return null;
}

String? validateName(String? value) {
  if (value == null || value.trim().isEmpty) {
    return 'الاسم مطلوب';
  }

  if (value.trim().length <= 2) {
    return 'الاسم يجب أن يحتوي على حرفين على الأقل';
  }

  return null;
}
