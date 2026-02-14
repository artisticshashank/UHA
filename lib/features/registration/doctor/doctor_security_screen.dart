import 'package:flutter/material.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../widgets/custom_text_field.dart';
import '../../../widgets/primary_button.dart';
import '../../../widgets/registration_split_layout.dart';

class DoctorSecurityScreen extends StatefulWidget {
  const DoctorSecurityScreen({super.key});

  @override
  State<DoctorSecurityScreen> createState() => _DoctorSecurityScreenState();
}

class _DoctorSecurityScreenState extends State<DoctorSecurityScreen> {
  final _formKey = GlobalKey<FormState>();
  bool _obscurePassword = true;
  bool _obscureConfirmPassword = true;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return RegistrationSplitLayout(
      roleType: 'doctor',
      title: 'Security & Access',
      subtitle: 'Set up your login details to secure your account.',
      progressText: 'Step 3 of 3',
      progressValue: 1.0,
      formContent: _buildFormContent(isDark),
      bottomAction: PrimaryButton(
        text: 'Complete Registration',
        onPressed: () {
          Navigator.pushNamedAndRemoveUntil(
            context,
            '/registration/verification_pending',
            (route) => false,
          );
        },
        icon: Icons.check_circle_outline_rounded,
      ),
    );
  }

  Widget _buildFormContent(bool isDark) {
    return Form(
      key: _formKey,
      child: Column(
        children: [
          // Email Address
          const CustomTextField(
            label: 'Email Address',
            hint: 'doctor@hospital.com',
            prefixIcon: Icons.email_outlined,
            keyboardType: TextInputType.emailAddress,
          ),
          const SizedBox(height: 20),

          // Mobile Number
          const CustomTextField(
            label: 'Mobile Number',
            hint: '+1 (555) 000-0000',
            prefixIcon: Icons.phone_android_rounded,
            keyboardType: TextInputType.phone,
          ),
          const SizedBox(height: 20),

          // Password
          CustomTextField(
            label: 'Password',
            hint: '••••••••',
            prefixIcon: Icons.lock_outline_rounded,
            obscureText: _obscurePassword,
            suffixIcon: IconButton(
              icon: Icon(
                _obscurePassword
                    ? Icons.visibility_outlined
                    : Icons.visibility_off_outlined,
                color: isDark
                    ? AppColors.neutral500
                    : AppColors.neutral400,
              ),
              onPressed: () {
                setState(() {
                  _obscurePassword = !_obscurePassword;
                });
              },
            ),
          ),
          const SizedBox(height: 20),

          // Confirm Password
          CustomTextField(
            label: 'Confirm Password',
            hint: '••••••••',
            prefixIcon: Icons.lock_outline_rounded,
            obscureText: _obscureConfirmPassword,
            suffixIcon: IconButton(
              icon: Icon(
                _obscureConfirmPassword
                    ? Icons.visibility_outlined
                    : Icons.visibility_off_outlined,
                color: isDark
                    ? AppColors.neutral500
                    : AppColors.neutral400,
              ),
              onPressed: () {
                setState(() {
                  _obscureConfirmPassword =
                      !_obscureConfirmPassword;
                });
              },
            ),
          ),
        ],
      ),
    );
  }
}
