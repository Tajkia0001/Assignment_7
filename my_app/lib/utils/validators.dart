bool isValidEmail(String email) {
  final regex = RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$');
  return regex.hasMatch(email);
}

String? emailValidator(String? value) {
  if (value == null || value.isEmpty) return 'Email cannot be empty';
  return isValidEmail(value) ? null : 'Enter a valid email';
}

String? passwordValidator(String? value) {
  if (value == null || value.isEmpty) return 'Password cannot be empty';
  if (value.length < 6) return 'Password must be at least 6 characters';
  return null;
}
