import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:notes_taking_app/color/app_color.dart';
import 'package:notes_taking_app/widgets/buttons/alert_message.dart';
import 'package:notes_taking_app/widgets/form/form_field.dart';
import 'package:notes_taking_app/widgets/form/password_field.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class SignInScreen extends StatefulWidget {
  const SignInScreen({super.key});

  @override
  State<SignInScreen> createState() => _SignInScreenState();
}

class _SignInScreenState extends State<SignInScreen> {
  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  bool isLoading = false;

  Future<void> userSignIn(String email, String password) async {
    try {
      setState(() {
        isLoading = true;
      });
      if (email.isEmpty || password.isEmpty) {
        AlertMessage(
          icon: Icon(Icons.warning),
          text: "Please Enter Valid Email or Password!",
        );
        return;
      }
      AuthResponse res = await Supabase.instance.client.auth.signInWithPassword(
        email: email,
        password: password,
      );
      Session session = res.session!;
      User user = res.user!;
      if (res.session != null) {
        Navigator.pushNamed(context, "form");
      } else{
        AlertMessage(
          icon: Icon(Icons.warning),
          text: "Please Enter Correct Email or Password",
        );
      }
    } catch (e) {
      print(e);
    } finally {
      setState(() {
        isLoading = false;
      });
      emailController.clear();
      passwordController.clear();
    }
  }

  bool _obscure = true;
  bool _agreed = false;
  String _password = '';

  int get _strength {
    if (_password.isEmpty) return 0;
    if (_password.length < 6) return 1;
    if (_password.length < 10) return 2;
    return 3;
  }

  Color _barColor(int index) {
    if (_strength == 0) return AppColor.kSurfaceContainerHigh;
    if (index < _strength) {
      switch (_strength) {
        case 1:
          return AppColor.kError;
        case 2:
          return const Color(0xFFF5A623);
        case 3:
          return const Color(0xFF4CAF50);
      }
    }
    return AppColor.kSurfaceContainerHigh;
  }

  String get _strengthLabel {
    switch (_strength) {
      case 1:
        return 'Weak';
      case 2:
        return 'Fair';
      case 3:
        return 'Strong';
      default:
        return '';
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColor.kBackground,
      body: Stack(
        children: [
          // gradient background
          Positioned.fill(
            child: DecoratedBox(
              decoration: BoxDecoration(
                gradient: RadialGradient(
                  center: Alignment.topCenter,
                  radius: 1.2,
                  colors: [const Color(0xFF1C2024), AppColor.kBackground],
                ),
              ),
            ),
          ),
          // Atmospheric blob
          Positioned(
            top: -100,
            right: -200,
            child: Container(
              width: 600,
              height: 600,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: RadialGradient(
                  colors: [
                    AppColor.kPrimaryContainer.withValues(alpha: 0.05),
                    Colors.transparent,
                  ],
                ),
              ),
            ),
          ),

          SafeArea(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 16),

                  const SizedBox(height: 48),

                  // Glass card
                  Container(
                    decoration: BoxDecoration(
                      color: const Color(0xFF272A2E).withValues(alpha: 0.4),
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(
                        color: Colors.white.withValues(alpha: 0.05),
                      ),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withValues(alpha: 0.4),
                          blurRadius: 32,
                          offset: const Offset(0, 8),
                        ),
                      ],
                    ),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(12),
                      child: Stack(
                        children: [
                          // Glow accent top-right
                          Positioned(
                            top: -40,
                            right: -40,
                            child: Container(
                              width: 128,
                              height: 128,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                gradient: RadialGradient(
                                  colors: [
                                    AppColor.kPrimaryContainer.withValues(
                                      alpha: 0.1,
                                    ),
                                    Colors.transparent,
                                  ],
                                ),
                              ),
                            ),
                          ),

                          Padding(
                            padding: const EdgeInsets.all(32),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                // Header
                                Text(
                                  'Sign In Here',
                                  style: TextStyle(
                                    fontFamily: 'serif',
                                    fontSize: 44,
                                    fontWeight: FontWeight.w700,
                                    color: AppColor.kOnSurface,
                                    letterSpacing: -0.8,
                                    height: 1.2,
                                  ),
                                ),
                                const SizedBox(height: 8),
                                Text(
                                  'Make your notes now.',
                                  style: TextStyle(
                                    fontFamily: 'Manrope',
                                    fontSize: 16,
                                    color: AppColor.kOnSurfaceVariant,
                                  ),
                                ),

                                const SizedBox(height: 32),

                                // Email
                                FormFields(
                                  label: 'EMAIL ADDRESS',
                                  hint: 'aurelius@rome.gov',
                                  keyboardType: TextInputType.emailAddress,
                                  controller: emailController,
                                ),

                                const SizedBox(height: 24),

                                // Password
                                PasswordField(
                                  controller: passwordController,
                                  obscure: _obscure,
                                  onToggle: () =>
                                      setState(() => _obscure = !_obscure),
                                  onChanged: (v) =>
                                      setState(() => _password = v),
                                ),

                                // Strength meter
                                if (_password.isNotEmpty) ...[
                                  const SizedBox(height: 8),
                                  Row(
                                    children: List.generate(
                                      3,
                                      (i) => Expanded(
                                        child: Container(
                                          margin: EdgeInsets.only(
                                            right: i < 2 ? 4 : 0,
                                          ),
                                          height: 4,
                                          decoration: BoxDecoration(
                                            color: _barColor(i),
                                            borderRadius: BorderRadius.circular(
                                              9999,
                                            ),
                                          ),
                                        ),
                                      ),
                                    ),
                                  ),
                                  const SizedBox(height: 4),
                                  Align(
                                    alignment: Alignment.centerRight,
                                    child: Text(
                                      _strengthLabel,
                                      style: TextStyle(
                                        fontFamily: 'Manrope',
                                        fontSize: 10,
                                        letterSpacing: 1.2,
                                        color: _strength == 1
                                            ? AppColor.kError
                                            : _strength == 2
                                            ? AppColor.kPrimaryContainer
                                            : Colors.green,
                                      ),
                                    ),
                                  ),
                                ],

                                const SizedBox(height: 30),

                                // CTA Button
                                SizedBox(
                                  width: double.infinity,
                                  child: ElevatedButton(
                                    onPressed: () {
                                      userSignIn(
                                        emailController.text.trim(),
                                        passwordController.text.trim(),
                                      );
                                    },
                                    style: ElevatedButton.styleFrom(
                                      backgroundColor:
                                          AppColor.kPrimaryContainer,
                                      foregroundColor: const Color(0xFF101417),
                                      padding: const EdgeInsets.symmetric(
                                        vertical: 18,
                                      ),
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(8),
                                      ),
                                      elevation: 0,
                                    ),
                                    child: Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.center,
                                      children: [
                                        isLoading
                                            ? const CircularProgressIndicator(
                                                color: Color(0xFF101417),
                                              )
                                            : const Text(
                                                'Sign In Your Account',
                                                style: TextStyle(
                                                  fontFamily: 'Manrope',
                                                  fontSize: 18,
                                                  fontWeight: FontWeight.w600,
                                                ),
                                              ),
                                        const SizedBox(width: 8),
                                        const Icon(
                                          Icons.arrow_forward,
                                          size: 20,
                                        ),
                                      ],
                                    ),
                                  ),
                                ),

                                const SizedBox(height: 24),

                                // Sign in link
                                Divider(
                                  color: Colors.white.withValues(alpha: 0.05),
                                  thickness: 1,
                                ),
                                const SizedBox(height: 16),
                                Center(
                                  child: RichText(
                                    text: TextSpan(
                                      style: TextStyle(
                                        fontFamily: 'Manrope',
                                        fontSize: 16,
                                        color: AppColor.kOnSurfaceVariant,
                                      ),
                                      children: [
                                        const TextSpan(
                                          text: 'Don\'t have an account? ',
                                        ),
                                        TextSpan(
                                          text: 'Sign up',
                                          style: TextStyle(
                                            color: AppColor.kPrimary,
                                            fontWeight: FontWeight.w600,
                                          ),
                                          recognizer: TapGestureRecognizer()
                                            ..onTap = () {
                                              Navigator.pushNamed(
                                                context,
                                                "signup",
                                              );
                                            },
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),

                  const SizedBox(height: 40),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  @override
  void dispose() {
    super.dispose();
    emailController.dispose();
    passwordController.dispose();
  }
}
