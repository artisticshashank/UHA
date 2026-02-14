import 'package:flutter/material.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../widgets/custom_text_field.dart';
import '../../../widgets/primary_button.dart';
import '../../../widgets/registration_split_layout.dart';

class DoctorCredentialsScreen extends StatefulWidget {
  const DoctorCredentialsScreen({super.key});

  @override
  State<DoctorCredentialsScreen> createState() =>
      _DoctorCredentialsScreenState();
}

class _DoctorCredentialsScreenState extends State<DoctorCredentialsScreen> {
  final _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return RegistrationSplitLayout(
      roleType: 'doctor',
      title: 'Credentials & Clinic',
      subtitle: 'Details about your practice and affiliation.',
      progressText: 'Step 2 of 3',
      progressValue: 0.66,
      formContent: _buildFormContent(isDark),
      bottomAction: PrimaryButton(
        text: 'Next Step',
        onPressed: () {
          Navigator.pushNamed(context, '/registration/doctor_security');
        },
        icon: Icons.arrow_forward_rounded,
      ),
    );
  }

  Widget _buildFormContent(bool isDark) {
    return Form(
      key: _formKey,
      child: Column(
        children: [
          // Hospital/Clinic Name
          const CustomTextField(
            label: 'Hospital / Clinic Name',
            hint: 'City General Hospital',
            prefixIcon: Icons.local_hospital_outlined,
          ),
          const SizedBox(height: 20),

          // Clinic Address
          const CustomTextField(
            label: 'Clinic Address',
            hint: '123 Medical Center Dr.',
            prefixIcon: Icons.location_on_outlined,
          ),
          const SizedBox(height: 20),

          // Work Phone Number
          const CustomTextField(
            label: 'Work Phone Number',
            hint: '+1 (555) 000-0000',
            prefixIcon: Icons.phone_outlined,
            keyboardType: TextInputType.phone,
          ),
          const SizedBox(height: 32),

          // Document Upload
          Container(
            width: double.infinity,
            height: 200,
            decoration: BoxDecoration(
              color: isDark ? AppColors.surfaceDark : Colors.white,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(
                color: isDark ? AppColors.neutral700 : AppColors.neutral300,
                width: 2,
                strokeAlign: BorderSide.strokeAlignInside,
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
                    color: AppColors.primary,
                    size: 28,
                  ),
                ),
                const SizedBox(height: 16),
                Text(
                  'Upload Medical ID / Proof',
                  style: TextStyle(
                    color: isDark ? Colors.white : AppColors.neutral900,
                    fontWeight: FontWeight.w600,
                    fontSize: 16,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  'PDF, JPG or PNG (Max 5MB)',
                  style: TextStyle(
                    color: isDark ? AppColors.neutral400 : AppColors.neutral500,
                    fontSize: 12,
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
