import 'package:flutter/material.dart';
import 'package:flutter/gestures.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_text_styles.dart';
import '../../widgets/custom_text_field.dart';
import '../../widgets/primary_button.dart';
import '../../widgets/registration_split_layout.dart';

class UniversalLoginScreen extends StatelessWidget {
  const UniversalLoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return RegistrationSplitLayout(
      title: 'Welcome Back',
      subtitle: 'Secure access to your health records',
      roleType: 'login',
      onBack: () => Navigator.pop(context),
      formContent: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const CustomTextField(
            label: 'Email or UHID Number',
            hint: 'Enter your ID or email',
            prefixIcon: Icons.person_outline_rounded,
          ),
          const SizedBox(height: 20),
          const CustomTextField(
            label: 'Password',
            hint: 'Enter your password',
            prefixIcon: Icons.lock_outline_rounded,
            obscureText: true,
            suffixIcon: Icon(
              Icons.visibility_off_outlined,
              color: AppColors.neutral400,
            ),
          ),
          Align(
            alignment: Alignment.centerRight,
            child: TextButton(
              onPressed: () {},
              style: TextButton.styleFrom(
                padding: EdgeInsets.zero,
              ),
              child: Text(
                'Forgot Password?',
                style: AppTextStyles.labelMedium.copyWith(
                  color: AppColors.primary,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ),
          const SizedBox(height: 8),
          PrimaryButton(
            text: 'Secure Login',
            icon: Icons.arrow_forward_rounded,
            onPressed: () {
              // Login Logic
            },
          ),
          const SizedBox(height: 32),
          Row(
            children: [
              Expanded(
                child: Divider(
                  color: isDark ? AppColors.neutral700 : AppColors.neutral200,
                ),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: isDark ? const Color(0xFF1F2937) : Colors.white,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    'Or continue with',
                    style: AppTextStyles.bodySmall.copyWith(
                      color: isDark ? AppColors.neutral400 : AppColors.neutral500,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
              ),
              Expanded(
                child: Divider(
                  color: isDark ? AppColors.neutral700 : AppColors.neutral200,
                ),
              ),
            ],
          ),
          const SizedBox(height: 32),
          ElevatedButton(
            onPressed: () {},
            style: ElevatedButton.styleFrom(
              backgroundColor: isDark ? const Color(0xFF1F2937) : Colors.white,
              foregroundColor: isDark ? const Color(0xFFE5E7EB) : const Color(0xFF374151),
              elevation: 0,
              side: BorderSide(
                color: isDark ? const Color(0xFF374151) : const Color(0xFFE5E7EB),
              ),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              padding: const EdgeInsets.symmetric(vertical: 16),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  width: 20,
                  height: 20,
                  decoration: const BoxDecoration(
                    image: DecorationImage(
                      image: NetworkImage(
                        'https://www.gstatic.com/firebasejs/ui/2.0.0/images/auth/google.svg',
                      ),
                      fit: BoxFit.contain,
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Text(
                  'Continue with Google',
                  style: AppTextStyles.labelLarge.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 32),
          Center(
            child: Text.rich(
              TextSpan(
                text: "Don't have an account? ",
                style: AppTextStyles.bodyMedium.copyWith(
                  color: isDark ? AppColors.neutral400 : AppColors.neutral500,
                ),
                children: [
                  TextSpan(
                    text: 'Register',
                    style: const TextStyle(
                      color: AppColors.primary,
                      fontWeight: FontWeight.bold,
                    ),
                    recognizer: TapGestureRecognizer()
                      ..onTap = () {
                        Navigator.pushNamed(
                          context,
                          '/registration/basic',
                        );
                      },
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
