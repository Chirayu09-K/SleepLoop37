/// UserModel represents user information and contains validation logic.
class UserModel {
  final String name;
  final String email;
  final String password;

  const UserModel({
    required this.name,
    required this.email,
    required this.password,
  });

  /// Validates login credentials (Email must end with @gmail.com and password must be >= 6 chars).
  static String? validateLogin({
    required String email,
    required String password,
  }) {
    if (!email.trim().toLowerCase().endsWith('@gmail.com')) {
      return 'Email is incorrect.';
    }
    if (password.length < 6) {
      return 'Password must contain at least 6 characters.';
    }
    return null;
  }

  /// Validates registration fields (Full Name, Email, and Password must not be empty).
  static String? validateRegister({
    required String fullName,
    required String email,
    required String password,
  }) {
    if (fullName.trim().isEmpty || email.trim().isEmpty || password.isEmpty) {
      return 'All fields are required.';
    }
    return null;
  }
}
