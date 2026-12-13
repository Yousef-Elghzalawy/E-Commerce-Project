import 'package:flutter/foundation.dart';
import 'package:finalproject/model/profile/user_model.dart';
import 'package:finalproject/view_model/utils/app_variables.dart';

class ProfileViewModel extends ChangeNotifier {
  ProfileViewModel() {
    AppVariables.currentUser.addListener(_onUserChanged);
  }

  void _onUserChanged() {
    notifyListeners();
  }

  @override
  void dispose() {
    AppVariables.currentUser.removeListener(_onUserChanged);
    super.dispose();
  }

  UserModel get user => AppVariables.currentUser.value ?? const UserModel(name: 'Guest User', email: 'guest@example.com');
  bool get isLoggedIn => AppVariables.currentUser.value != null;
  bool _isDarkTheme = true;
  String _language = 'English';

  bool get isDarkTheme => _isDarkTheme;
  String get language => _language;

  void toggleTheme(bool value) {
    _isDarkTheme = value;
    notifyListeners();
  }

  void toggleLanguage() {
    _language = _language == 'English' ? 'Arabic' : 'English';
    notifyListeners();
  }

  void logout() {
    AppVariables.currentUser.value = null;
    notifyListeners();
  }
}
