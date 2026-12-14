import 'package:firebase_auth/firebase_auth.dart';
import 'package:finalproject/model/profile/user_model.dart';
import 'package:finalproject/view/components/custom_button.dart';
import 'package:finalproject/view/components/custom_text_field.dart';
import 'package:finalproject/view/screens/auth/components/auth_footer.dart';
import 'package:finalproject/view/screens/auth/components/auth_header.dart';
import 'package:finalproject/view/screens/main_screen.dart';
import 'package:finalproject/view_model/auth/auth_view_model.dart';
import 'package:finalproject/view_model/utils/app_variables.dart';
import 'package:flutter/material.dart';

class SignUpScreen extends StatefulWidget {
  const SignUpScreen({super.key});
  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> {
  final _formKey = GlobalKey<FormState>();
  final _name = TextEditingController();
  final _email = TextEditingController();
  final _password = TextEditingController();
  final _confirm = TextEditingController();
  final _viewModel = AuthViewModel();
  bool _isLoading = false;

  @override
  void dispose() {
    _name.dispose();
    _email.dispose();
    _password.dispose();
    _confirm.dispose();
    super.dispose();
  }

  Future<void> _signUp() async {
    if (_formKey.currentState!.validate()) {
      setState(() => _isLoading = true);
      try {
        final credential = await FirebaseAuth.instance.createUserWithEmailAndPassword(
          email: _email.text.trim(),
          password: _password.text.trim(),
        );

        await credential.user?.updateDisplayName(_name.text.trim());

        AppVariables.currentUser.value = UserModel(
          name: _name.text.trim(),
          email: _email.text.trim(),
        );

        if (mounted) {
          Navigator.of(context).pushAndRemoveUntil(
            MaterialPageRoute(builder: (_) => const MainScreen()),
            (_) => false,
          );
        }
      } on FirebaseAuthException catch (e) {
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text(e.message ?? 'Sign up failed')),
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
    appBar: AppBar(backgroundColor: Colors.transparent, elevation: 0),
    body: SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              const AuthHeader(title: 'Create Account', subtitle: 'Join us and enjoy the best shopping experience!'),
              const SizedBox(height: 32),
              CustomTextField(hint: 'Full Name', icon: Icons.person_outline, controller: _name, validator: _viewModel.validateName),
              const SizedBox(height: 16),
              CustomTextField(hint: 'Email Address', icon: Icons.email_outlined, controller: _email, validator: _viewModel.validateEmail),
              const SizedBox(height: 16),
              CustomTextField(hint: 'Password', icon: Icons.lock_outline, controller: _password, isPassword: true, validator: _viewModel.validatePassword),
              const SizedBox(height: 16),
              CustomTextField(hint: 'Confirm Password', icon: Icons.lock_outline, controller: _confirm, isPassword: true, validator: (v) => _viewModel.validateConfirmPassword(v, _password.text)),
              const SizedBox(height: 24),
              _isLoading
                  ? const CircularProgressIndicator()
                  : CustomButton(text: 'Sign Up', onPressed: _signUp),
              const SizedBox(height: 24),
              AuthFooter(text: 'Already have an account? ', linkText: 'Login', onTap: () => Navigator.pop(context)),
            ],
          ),
        ),
      ),
    ),
  );
}
