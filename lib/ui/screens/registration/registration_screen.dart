import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:healthcare/services/auth_service.dart';
import 'package:healthcare/services/profile_service.dart';
import 'package:healthcare/ui/theme/app_text_styles.dart';
import 'package:healthcare/ui/widgets/auth_text_field.dart';

class RegistrationScreen extends StatefulWidget {
  const RegistrationScreen({super.key});

  @override
  State<RegistrationScreen> createState() => _RegistrationScreenState();
}

class _RegistrationScreenState extends State<RegistrationScreen> {
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  bool _agreedToTerms = false;
  bool _passwordVisible = false;
  bool _isSigningUp = false;
  String? _nameError;
  String? _emailError;
  String? _passwordError;

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  Future<void> _submitRegistration() async {
    setState(() {
      _nameError = null;
      _emailError = null;
      _passwordError = null;
    });

    final name = _nameController.text.trim();
    final email = _emailController.text.trim();
    final password = _passwordController.text;
    bool hasError = false;

    if (name.isEmpty) {
      _nameError = 'Please enter your name';
      hasError = true;
    }
    if (email.isEmpty) {
      _emailError = 'Please enter your email';
      hasError = true;
    } else if (!email.contains('@')) {
      _emailError = 'Enter a valid email address';
      hasError = true;
    }
    if (password.length < 6) {
      _passwordError = 'Password must be at least 6 characters';
      hasError = true;
    }
    if (!_agreedToTerms) {
      hasError = true;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please agree to Terms of Service and Privacy Policy'),
        ),
      );
    }

    if (hasError) {
      setState(() {});
      return;
    }

    setState(() {
      _isSigningUp = true;
    });

    await ProfileService.saveProfile(name: name, email: email);
    await AuthService.register(email: email, password: password);

    if (!mounted) return;

    setState(() {
      _isSigningUp = false;
    });

    Navigator.of(context).pushReplacementNamed('/home');
  }

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.dark.copyWith(
        statusBarColor: Colors.white,
        systemNavigationBarColor: Colors.white,
      ),
      child: Scaffold(
        backgroundColor: Colors.white,
        body: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 30),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const SizedBox(height: 31),
                const _RegistrationHeader(),
                const SizedBox(height: 41),
                AuthTextField(
                  controller: _nameController,
                  hintText: 'Enter your name',
                  icon: Icons.person_outline,
                  keyboardType: TextInputType.name,
                  errorText: _nameError,
                ),
                const SizedBox(height: 26),
                AuthTextField(
                  controller: _emailController,
                  hintText: 'Enter your email',
                  icon: Icons.mail_outline,
                  keyboardType: TextInputType.emailAddress,
                  errorText: _emailError,
                ),
                const SizedBox(height: 25),
                AuthTextField(
                  controller: _passwordController,
                  hintText: 'Enter your password',
                  icon: Icons.lock_outline,
                  obscureText: !_passwordVisible,
                  errorText: _passwordError,
                  trailing: IconButton(
                    onPressed: () {
                      setState(() => _passwordVisible = !_passwordVisible);
                    },
                    icon: Icon(
                      _passwordVisible
                          ? Icons.visibility_outlined
                          : Icons.visibility_off_outlined,
                      color: const Color(0xFFA6A6A6),
                      size: 23,
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                _TermsAgreement(
                  value: _agreedToTerms,
                  onChanged: (value) {
                    setState(() => _agreedToTerms = value);
                  },
                ),
                const Spacer(),
                SizedBox(
                  height: 57,
                  child: FilledButton(
                    onPressed: _isSigningUp ? null : _submitRegistration,
                    style: FilledButton.styleFrom(
                      backgroundColor: _agreedToTerms
                          ? const Color(0xFF3F82F6)
                          : const Color(0xFF9BB9F2),
                      foregroundColor: Colors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(29),
                      ),
                    ),
                    child: _isSigningUp
                        ? const SizedBox(
                            width: 20,
                            height: 20,
                            child: CircularProgressIndicator(
                              strokeWidth: 2,
                              valueColor: AlwaysStoppedAnimation(Colors.white),
                            ),
                          )
                        : const Text(
                            'Sign Up',
                            style: AppTextStyles.primaryButton,
                          ),
                  ),
                ),
                const SizedBox(height: 12),
                const _SignInFooter(),
                const SizedBox(height: 28),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _RegistrationHeader extends StatelessWidget {
  const _RegistrationHeader();

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 24,
      child: Stack(
        alignment: Alignment.center,
        children: [
          Positioned(
            left: 0,
            child: IconButton(
              onPressed: () => Navigator.of(context).maybePop(),
              padding: EdgeInsets.zero,
              constraints: const BoxConstraints.tightFor(width: 40, height: 40),
              icon: const Icon(
                Icons.arrow_back_ios_new,
                color: Color(0xFF18191E),
                size: 21,
              ),
            ),
          ),
          const Text('Sign Up', style: AppTextStyles.authTitle),
        ],
      ),
    );
  }
}

class _TermsAgreement extends StatelessWidget {
  const _TermsAgreement({required this.value, required this.onChanged});

  final bool value;
  final ValueChanged<bool> onChanged;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(
          width: 24,
          height: 24,
          child: Checkbox(
            value: value,
            onChanged: (checked) => onChanged(checked ?? false),
            activeColor: const Color(0xFF3F82F6),
            checkColor: Colors.white,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(7),
            ),
            side: const BorderSide(color: Color(0xFFA6A6A6), width: 1.4),
            materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
            visualDensity: VisualDensity.compact,
          ),
        ),
        const SizedBox(width: 15),
        Expanded(
          child: RichText(
            text: TextSpan(
              style: AppTextStyles.authLegal,
              children: [
                const TextSpan(text: 'I agree to the healthcare '),
                TextSpan(
                  text: 'Terms of\nService',
                  style: AppTextStyles.authLegalLink,
                  recognizer: TapGestureRecognizer()
                    ..onTap = () => _showPolicySheet(
                      context,
                      'Terms of Service',
                      'Use this app to manage appointments, pharmacy orders, '
                          'reports, and profile information responsibly.',
                    ),
                ),
                const TextSpan(text: ' and '),
                TextSpan(
                  text: 'Privacy Policy',
                  style: AppTextStyles.authLegalLink,
                  recognizer: TapGestureRecognizer()
                    ..onTap = () => _showPolicySheet(
                      context,
                      'Privacy Policy',
                      'Your profile, appointment, and cart information is saved '
                          'locally on this device for this demo app.',
                    ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  void _showPolicySheet(BuildContext context, String title, String body) {
    showModalBottomSheet<void>(
      context: context,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) {
        return Padding(
          padding: EdgeInsets.fromLTRB(
            28,
            24,
            28,
            MediaQuery.of(context).padding.bottom + 24,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(title, style: AppTextStyles.pharmacyDetailSection),
              const SizedBox(height: 12),
              Text(body, style: AppTextStyles.detailBody),
              const SizedBox(height: 20),
              SizedBox(
                height: 50,
                child: FilledButton(
                  onPressed: () => Navigator.of(context).pop(),
                  style: FilledButton.styleFrom(
                    backgroundColor: const Color(0xFF3F82F6),
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(9),
                    ),
                  ),
                  child: const Text(
                    'Got it',
                    style: AppTextStyles.primaryButton,
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

class _SignInFooter extends StatelessWidget {
  const _SignInFooter();

  @override
  Widget build(BuildContext context) {
    return Center(
      child: RichText(
        text: TextSpan(
          style: AppTextStyles.authFooter,
          children: [
            const TextSpan(text: 'Already have an account?  '),
            TextSpan(
              text: 'Sign In',
              style: AppTextStyles.authFooterLink,
              recognizer: TapGestureRecognizer()
                ..onTap = () {
                  Navigator.of(context).pushReplacementNamed('/sign-in');
                },
            ),
          ],
        ),
      ),
    );
  }
}
