import 'package:flutter/material.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../widgets/custom_text_field.dart';
import '../../../widgets/primary_button.dart';
import '../../../widgets/registration_split_layout.dart';

class HospitalAdminScreen extends StatefulWidget {
  const HospitalAdminScreen({super.key});

  @override
  State<HospitalAdminScreen> createState() => _HospitalAdminScreenState();
}

class _HospitalAdminScreenState extends State<HospitalAdminScreen> {
  final _formKey = GlobalKey<FormState>();
  bool _obscurePassword = true;
  bool _obscureConfirmPassword = true;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return RegistrationSplitLayout(
      roleType: 'hospital',
      title: 'Admin Configuration',
      subtitle: 'Set up the administrator account for this institution.',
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
          // Administrator Name
          const CustomTextField(
            label: 'Administrator Name',
            hint: 'Full Name',
            prefixIcon: Icons.person_outline_rounded,
          ),
          const SizedBox(height: 20),

          // Admin Access ID
          const CustomTextField(
            label: 'Admin Access ID / Email',
            hint: 'admin@hospital.com',
            prefixIcon: Icons.badge_outlined,
            keyboardType: TextInputType.emailAddress,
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
