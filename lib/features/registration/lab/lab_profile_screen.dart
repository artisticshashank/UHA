import 'package:flutter/material.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../widgets/custom_text_field.dart';
import '../../../widgets/primary_button.dart';
import '../../../widgets/registration_split_layout.dart';

class LabProfileScreen extends StatefulWidget {
  const LabProfileScreen({super.key});

  @override
  State<LabProfileScreen> createState() => _LabProfileScreenState();
}

class _LabProfileScreenState extends State<LabProfileScreen> {
  final _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return RegistrationSplitLayout(
      roleType: 'lab',
      title: 'Facility Details',
      subtitle: 'Basic information about your diagnostic center.',
      progressText: 'Step 1 of 3',
      progressValue: 0.33,
      formContent: _buildFormContent(isDark),
      bottomAction: PrimaryButton(
        text: 'Next Step',
        onPressed: () {
          Navigator.pushNamed(
            context,
            '/registration/lab_certifications',
          );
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
          // Lab Logo Upload
          Center(
            child: Stack(
              children: [
                Container(
                  width: 100,
                  height: 100,
                  decoration: BoxDecoration(
                    color: isDark
                        ? AppColors.surfaceDark
                        : Colors.white,
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: isDark
                          ? AppColors.neutral700
                          : AppColors.neutral300,
                      width: 2,
                    ),
                  ),
                  child: Icon(
                    Icons.biotech_rounded,
                    size: 32,
                    color: isDark
                        ? AppColors.neutral400
                        : AppColors.neutral400,
                  ),
                ),
                Positioned(
                  bottom: 0,
                  right: 0,
                  child: Container(
                    padding: const EdgeInsets.all(6),
                    decoration: const BoxDecoration(
                      color: AppColors.primary,
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(
                      Icons.edit,
                      size: 14,
                      color: Colors.white,
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 32),

          // Lab Name
          const CustomTextField(
            label: 'Lab / Diagnostic Center Name',
            hint: 'City Diagnostics',
            prefixIcon: Icons.science_outlined,
          ),
          const SizedBox(height: 20),

          // License Number
          const CustomTextField(
            label: 'License Number',
            hint: 'LAB-12345678',
            prefixIcon: Icons.badge_outlined,
            textCapitalization: TextCapitalization.characters,
          ),
          const SizedBox(height: 20),

          // Address
          const CustomTextField(
            label: 'Facility Address',
            hint: '123 Health Street',
            prefixIcon: Icons.location_on_outlined,
          ),
          const SizedBox(height: 20),

          // Contact Number
          const CustomTextField(
            label: 'Contact Number',
            hint: '+1 (555) 000-0000',
            prefixIcon: Icons.phone_outlined,
            keyboardType: TextInputType.phone,
          ),
        ],
      ),
    );
  }
}
