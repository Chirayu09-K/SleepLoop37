
import 'package:material_ui/material_ui.dart';

import '../widgets/custom_button.dart';
import '../widgets/input_field.dart';
import '../theme/theme_data.dart';

/// RegisterPage allows new users to create an account.
class RegisterPage extends StatefulWidget {
  const RegisterPage({super.key});

  @override
  State<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {
  final TextEditingController _firstNameController = TextEditingController();
  final TextEditingController _lastNameController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _phoneController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _confirmPasswordController =
      TextEditingController();
  String? _selectedGender;

  @override
  void dispose() {
    _firstNameController.dispose();
    _lastNameController.dispose();
    _emailController.dispose();
    _phoneController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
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

  void _handleRegister() {
    final firstName = _firstNameController.text.trim();
    final lastName = _lastNameController.text.trim();
    final email = _emailController.text.trim();
    final phoneNumber = _phoneController.text.trim();
    final password = _passwordController.text;
    final confirmPassword = _confirmPasswordController.text;
    final emailPattern = RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$');

    if (firstName.isEmpty) {
      _showValidationError('First Name cannot be empty.');
      return;
    }

    if (lastName.isEmpty) {
      _showValidationError('Last Name cannot be empty.');
      return;
    }

    if (email.isEmpty) {
      _showValidationError('Email cannot be empty.');
      return;
    }

    if (!emailPattern.hasMatch(email)) {
      _showValidationError('Please enter a valid email address.');
      return;
    }

    if (phoneNumber.isEmpty) {
      _showValidationError('Phone Number cannot be empty.');
      return;
    }

    if (_selectedGender == null) {
      _showValidationError('Please select a gender.');
      return;
    }

    if (password.length < 6) {
      _showValidationError('Password must contain at least 6 characters.');
      return;
    }

    if (confirmPassword != password) {
      _showValidationError('Confirm Password must match Password.');
      return;
    }

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Account successfully created!'),
        backgroundColor: AppTheme.successColor,
        duration: Duration(seconds: 2),
      ),
    );

    // Navigate back to Login page.
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.backgroundColor,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(
            horizontal: 24.0,
            vertical: 24.0,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              const SizedBox(height: 10),

              Image.asset(
                'assets/images/SleepLoop_logo.png',
                height: 80,
                width: 80,
              ),

              const SizedBox(height: 8),

              const Text(
                'SleepLoop',
                style: AppTheme.sectionTitleStyle,
              ),

              const SizedBox(height: 24),

              const Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  'Create your account',
                  style: AppTheme.registerTitleStyle,
                ),
              ),

              const SizedBox(height: 6),

              const Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  'Start understanding your sleep habits.',
                  style: TextStyle(
                    fontSize: 14,
                    color: Color(0xFF6B7280),
                  ),
                ),
              ),

              const SizedBox(height: 20),

              // First Name Input Field
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'First Name',
                    style: AppTheme.fieldLabelStyle,
                  ),
                  const SizedBox(height: 6),
                  CustomTextField(
                    hintText: 'Your First Name',
                    controller: _firstNameController,
                  ),
                ],
              ),

              const SizedBox(height: 16),

              // Last Name Input Field
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Last Name',
                    style: AppTheme.fieldLabelStyle,
                  ),
                  const SizedBox(height: 6),
                  CustomTextField(
                    hintText: 'Your Last Name',
                    controller: _lastNameController,
                  ),
                ],
              ),

              const SizedBox(height: 16),

              // Email Address Input Field
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Email Address',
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

              const SizedBox(height: 16),

              // Phone Number Input Field
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Phone Number',
                    style: AppTheme.fieldLabelStyle,
                  ),
                  const SizedBox(height: 6),
                  CustomTextField(
                    hintText: 'Your Phone Number',
                    controller: _phoneController,
                    keyboardType: TextInputType.phone,
                  ),
                ],
              ),

              const SizedBox(height: 16),

              // Gender Dropdown Field
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Gender',
                    style: AppTheme.fieldLabelStyle,
                  ),
                  const SizedBox(height: 6),
                  DropdownButtonFormField<String>(
                    initialValue: _selectedGender,
                    decoration: const InputDecoration(
                      hintText: 'Select Gender',
                    ),
                    items: const [
                      DropdownMenuItem(
                        value: 'Male',
                        child: Text('Male'),
                      ),
                      DropdownMenuItem(
                        value: 'Female',
                        child: Text('Female'),
                      ),
                      DropdownMenuItem(
                        value: 'Others',
                        child: Text('Others'),
                      ),
                    ],
                    onChanged: (value) {
                      setState(() {
                        _selectedGender = value;
                      });
                    },
                  ),
                ],
              ),

              const SizedBox(height: 16),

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
                    hintText: 'At least 6 characters',
                    controller: _passwordController,
                    obscureText: true,
                  ),
                ],
              ),

              const SizedBox(height: 16),

              // Confirm Password Input Field
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Confirm Password',
                    style: AppTheme.fieldLabelStyle,
                  ),
                  const SizedBox(height: 6),
                  CustomTextField(
                    hintText: 'Re-enter your password',
                    controller: _confirmPasswordController,
                    obscureText: true,
                  ),
                ],
              ),

              const SizedBox(height: 24),

              // Register Button
              CustomButton(
                text: 'Register',
                onPressed: _handleRegister,
              ),

              const SizedBox(height: 20),

              // Login Link
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text(
                    'Already have an account? ',
                    style: AppTheme.bodyStyle,
                  ),
                  GestureDetector(
                    onTap: () {
                      Navigator.pop(context);
                    },
                    child: const Text(
                      'Login',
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
