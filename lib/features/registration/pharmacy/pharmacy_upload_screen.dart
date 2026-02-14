import 'package:flutter/material.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../widgets/custom_text_field.dart';
import '../../../widgets/primary_button.dart';
import '../../../widgets/registration_split_layout.dart';

class PharmacyUploadScreen extends StatefulWidget {
  const PharmacyUploadScreen({super.key});

  @override
  State<PharmacyUploadScreen> createState() => _PharmacyUploadScreenState();
}

class _PharmacyUploadScreenState extends State<PharmacyUploadScreen> {
  final _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return RegistrationSplitLayout(
      roleType: 'pharmacy',
      title: 'Pharmacy Registration',
      subtitle: 'Upload your drug license to proceed.',
      formContent: _buildFormContent(isDark),
      bottomAction: PrimaryButton(
        text: 'Submit for Verification',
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
          const CustomTextField(
            label: 'Pharmacy Name',
            hint: 'City Pharmacy',
            prefixIcon: Icons.local_pharmacy_outlined,
          ),
          const SizedBox(height: 32),
          Container(
            height: 200,
            width: double.infinity,
            decoration: BoxDecoration(
              color: isDark ? AppColors.surfaceDark : Colors.white,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(
                color: isDark ? AppColors.neutral700 : AppColors.neutral300,
                width: 2,
              ),
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: AppColors.primary.withOpacity(0.1),
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(
                    Icons.upload_file_rounded,
                    size: 32,
                    color: AppColors.primary,
                  ),
                ),
                const SizedBox(height: 16),
                Text(
                  'Upload Drug License',
                  style: AppTextStyles.titleMedium.copyWith(
                    color: isDark ? Colors.white : AppColors.neutral900,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  'PDF, JPG, or PNG (Max 5MB)',
                  style: AppTextStyles.bodySmall.copyWith(
                    color: isDark ? AppColors.neutral400 : AppColors.neutral500,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
