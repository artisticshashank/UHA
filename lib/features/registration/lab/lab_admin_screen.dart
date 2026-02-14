import 'package:flutter/material.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../widgets/custom_text_field.dart';
import '../../../widgets/primary_button.dart';
import '../../../widgets/registration_split_layout.dart';

class LabAdminScreen extends StatefulWidget {
  const LabAdminScreen({super.key});

  @override
  State<LabAdminScreen> createState() => _LabAdminScreenState();
}

class _LabAdminScreenState extends State<LabAdminScreen> {
  final _formKey = GlobalKey<FormState>();
  bool _obscurePassword = true;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return RegistrationSplitLayout(
      roleType: 'lab',
      title: 'Admin & Bank Details',
      subtitle: 'Setup admin access and payout details.',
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
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Administrator Name
          const CustomTextField(
            label: 'Administrator Name',
            hint: 'Full Name',
            prefixIcon: Icons.person_outline_rounded,
          ),
          const SizedBox(height: 20),

          // Email
          const CustomTextField(
            label: 'Admin Email',
            hint: 'admin@lab.com',
            prefixIcon: Icons.email_outlined,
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

          const SizedBox(height: 32),
          Divider(
            color: isDark
                ? AppColors.neutral800
                : AppColors.neutral200,
          ),
          const SizedBox(height: 24),

          // Bank Details Header
          Text(
            'Bank Details',
            style: AppTextStyles.titleMedium.copyWith(
              color: isDark
                  ? Colors.white
                  : AppColors.neutral900,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 16),

          // Bank Name
          const CustomTextField(
            label: 'Bank Name',
            hint: 'Example Bank Ltd.',
            prefixIcon: Icons.account_balance_rounded,
          ),
          const SizedBox(height: 20),

          // Account Number
          const CustomTextField(
            label: 'Account Number',
            hint: '123456789012',
            prefixIcon: Icons.credit_card_rounded,
            keyboardType: TextInputType.number,
          ),
          const SizedBox(height: 20),

          // IFSC Code
          const CustomTextField(
            label: 'IFSC Code',
            hint: 'EXBK0001234',
            prefixIcon: Icons.qr_code_rounded,
            textCapitalization: TextCapitalization.characters,
          ),
        ],
      ),
    );
  }
}
