import 'package:firebase_auth/firebase_auth.dart';
import 'package:finalproject/model/profile/user_model.dart';
import 'package:finalproject/view/screens/auth/components/auth_footer.dart';
import 'package:finalproject/view/screens/auth/components/auth_header.dart';
import 'package:finalproject/view/screens/auth/components/social_button.dart';
import 'package:finalproject/view/screens/auth/signup_screen.dart';
import 'package:finalproject/view/screens/main_screen.dart';
import 'package:finalproject/view/components/custom_button.dart';
import 'package:finalproject/view/components/custom_text_field.dart';
import 'package:finalproject/view_model/auth/auth_view_model.dart';
import 'package:finalproject/view_model/utils/app_variables.dart';
import 'package:flutter/material.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});
  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _formKey = GlobalKey<FormState>();
  final _email = TextEditingController();
  final _password = TextEditingController();
  final _viewModel = AuthViewModel();
  bool _isLoading = false;

  @override
  void dispose() {
    _email.dispose();
    _password.dispose();
    super.dispose();
  }

  Future<void> _login() async {
    if (_formKey.currentState!.validate()) {
      setState(() => _isLoading = true);
      try {
        final credential = await FirebaseAuth.instance.signInWithEmailAndPassword(
          email: _email.text.trim(),
          password: _password.text.trim(),
        );
        final firebaseUser = credential.user;
        final emailText = firebaseUser?.email ?? _email.text.trim();
        final displayName = firebaseUser?.displayName ?? emailText.split('@').first;
        final formattedName = displayName.isNotEmpty
            ? displayName[0].toUpperCase() + displayName.substring(1)
            : 'User';

        AppVariables.currentUser.value = UserModel(
          name: formattedName,
          email: emailText,
        );

        if (mounted) {
          Navigator.of(context).pushReplacement(
            MaterialPageRoute(builder: (_) => const MainScreen()),
          );
        }
      } on FirebaseAuthException catch (e) {
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text(e.message ?? 'Login failed')),
          );
        }
      } catch (e) {
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text('Error: $e')),
          );
        }
      } finally {
        if (mounted) setState(() => _isLoading = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    body: SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              const AuthHeader(title: 'Welcome Back!', subtitle: 'Login to your account'),
              const SizedBox(height: 32),
              CustomTextField(hint: 'Email Address', icon: Icons.email_outlined, controller: _email, validator: _viewModel.validateEmail),
              const SizedBox(height: 16),
              CustomTextField(hint: 'Password', icon: Icons.lock_outline, controller: _password, isPassword: true, validator: _viewModel.validatePassword),
              const SizedBox(height: 24),
              _isLoading
                  ? const CircularProgressIndicator()
                  : CustomButton(text: 'Login', onPressed: _login),
              const SizedBox(height: 16),
              const Text('OR'),
              const SizedBox(height: 16),
              SocialButton(text: 'Continue with Google', icon: Icons.g_mobiledata, onPressed: () {
                AppVariables.currentUser.value = const UserModel(
                  name: 'Google User',
                  email: 'google.user@gmail.com',
                );
                Navigator.of(context).pushReplacement(
                  MaterialPageRoute(builder: (_) => const MainScreen()),
                );
              }),
              const SizedBox(height: 24),
              AuthFooter(text: "Don't have an account? ", linkText: 'Sign Up', onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const SignUpScreen()))),
            ],
          ),
        ),
      ),
    ),
  );
}
