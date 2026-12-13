class AuthViewModel {
  String? validateName(String? value) =>
      value == null || value.trim().isEmpty ? 'Enter your name' : null;
  String? validateEmail(String? value) =>
      value == null || !value.contains('@') ? 'Enter a valid email' : null;
  String? validatePassword(String? value) =>
      value == null || value.length < 6 ? 'Min 6 characters' : null;
  String? validateConfirmPassword(String? value, String password) =>
      value != password ? 'Passwords do not match' : null;
}
