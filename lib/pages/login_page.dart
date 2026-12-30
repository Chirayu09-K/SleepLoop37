import 'package:material_ui/material_ui.dart';

import '../widgets/custom_button.dart';
import '../widgets/input_field.dart';
import '../theme/theme_data.dart';
import 'dashboard_page.dart';
import 'register_page.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  bool _rememberMe = false;

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  void _showValidationError(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: AppTheme.errorColor,
        duration: const Duration(seconds: 2),
      ),
    );
  }

  void _handleLogin() {
    final email = _emailController.text.trim();
    final password = _passwordController.text;

    if (email.isEmpty) {
      _showValidationError('Email cannot be empty.');
      return;
    }

    if (!email.endsWith('@gmail.com')) {
      _showValidationError('Email must end with @gmail.com.');
      return;
    }

    if (password.isEmpty) {
      _showValidationError('Password cannot be empty.');
      return;
    }

    if (password.length < 6) {
      _showValidationError('Password must contain at least 6 characters.');
      return;
    }

    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (context) => const DashboardPage()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.backgroundColor,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 32.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              const SizedBox(height: 20),

              Image.asset(
                'assets/images/SleepLoop_logo.png',
                height: 90,
                width: 90,
              ),

              const SizedBox(height: 12),

              const Text(
                'SleepLoop',
                style: AppTheme.loginAppTitleStyle,
              ),

              const SizedBox(height: 32),

              const Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  'Welcome back',
                  style: AppTheme.sectionTitleStyle,
                ),
              ),

              const SizedBox(height: 8),

              const Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  'Keep building better sleep habits.',
                  style: AppTheme.bodyStyle,
                ),
              ),

              const SizedBox(height: 28),

              // Email Input Field
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Email',
                    style: AppTheme.fieldLabelStyle,
                  ),
                  const SizedBox(height: 6),
                  CustomTextField(
                    hintText: 'user@gmail.com',
                    controller: _emailController,
                    keyboardType: TextInputType.emailAddress,
                  ),
                ],
              ),

              const SizedBox(height: 20),

              // Password Input Field
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Password',
                    style: AppTheme.fieldLabelStyle,
                  ),
                  const SizedBox(height: 6),
                  CustomTextField(
                    hintText: 'Enter your password',
                    controller: _passwordController,
                    obscureText: true,
                  ),
                ],
              ),

              const SizedBox(height: 12),

              // Remember Me Checkbox
              Row(
                children: [
                  SizedBox(
                    height: 24,
                    width: 24,
                    child: Checkbox(
                      value: _rememberMe,
                      activeColor: AppTheme.primaryColor,
                      onChanged: (bool? newValue) {
                        setState(() {
                          _rememberMe = newValue ?? false;
                        });
                      },
                    ),
                  ),
                  const SizedBox(width: 8),
                  const Text(
                    'Remember me',
                    style: AppTheme.mutedBodyStyle,
                  ),
                ],
              ),

              const SizedBox(height: 28),

              // Login Button
              CustomButton(text: 'Login', onPressed: _handleLogin),

              const SizedBox(height: 24),

              // Register Link
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text(
                    'New to SleepLoop? ',
                    style: AppTheme.bodyStyle,
                  ),
                  GestureDetector(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const RegisterPage(),
                        ),
                      );
                    },
                    child: const Text(
                      'Register',
                      style: AppTheme.linkStyle,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
