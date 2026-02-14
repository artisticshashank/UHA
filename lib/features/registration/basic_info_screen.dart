import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_text_styles.dart';
import '../../widgets/custom_text_field.dart';
import '../../widgets/primary_button.dart';
import '../../widgets/custom_dropdown.dart';
import '../../widgets/registration_split_layout.dart';

class BasicInfoScreen extends StatefulWidget {
  const BasicInfoScreen({super.key});

  @override
  State<BasicInfoScreen> createState() => _BasicInfoScreenState();
}

class _BasicInfoScreenState extends State<BasicInfoScreen> {
  String? _selectedGender = 'Male';

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return RegistrationSplitLayout(
      roleType: 'patient',
      title: 'Personal Details',
      subtitle: 'Please provide your basic information to set up your patient profile.',
      progressText: 'Step 1 of 3',
      progressValue: 0.33,
      formContent: _buildFormContent(isDark),
      bottomAction: PrimaryButton(
        text: 'Next Step',
        icon: Icons.arrow_forward_rounded,
        onPressed: () {
          Navigator.pushNamed(context, '/registration/verification');
        },
      ),
    );
  }

  Widget _buildFormContent(bool isDark) {
    return Column(
      children: [
        // Photo Upload
        Center(
          child: Stack(
            children: [
              Container(
                width: 100,
                height: 100,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: isDark ? AppColors.neutral800 : const Color(0xFFF9FAFB),
                  border: Border.all(
                    color: AppColors.primary,
                    width: 2,
                  ),
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Icon(
                      Icons.camera_alt_rounded,
                      color: AppColors.primary,
                      size: 32,
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'Add Photo',
                      style: AppTextStyles.labelSmall.copyWith(
                        color: AppColors.primary,
                        fontSize: 10,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ),
              Positioned(
                bottom: 4,
                right: 4,
                child: Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: AppColors.primary,
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: isDark ? AppColors.backgroundDark : Colors.white,
                      width: 3,
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.1),
                        blurRadius: 4,
                      ),
                    ],
                  ),
                  child: const Icon(
                    Icons.edit,
                    color: Colors.white,
                    size: 16,
                  ),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 32),

        const CustomTextField(
          label: 'Full Name',
          hint: 'Jane Doe',
          prefixIcon: Icons.person_outline_rounded,
        ),
        const SizedBox(height: 16),
        const CustomTextField(
          label: 'Date of Birth',
          hint: 'MM/DD/YYYY',
          prefixIcon: Icons.calendar_today_rounded,
          readOnly: true,
          suffixIcon: Icon(
            Icons.expand_more_rounded,
            color: AppColors.neutral400,
          ),
        ),
        const SizedBox(height: 16),

        // Gender
        Text(
          'Gender',
          style: AppTextStyles.labelLarge.copyWith(
            color: isDark ? AppColors.neutral300 : const Color(0xFF374151),
            fontWeight: FontWeight.w500,
          ),
        ),
        const SizedBox(height: 8),
        Row(
          children: [
            Expanded(
              child: _buildGenderOption('Male', Icons.male_rounded, isDark),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: _buildGenderOption('Female', Icons.female_rounded, isDark),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: _buildGenderOption('Other', Icons.transgender_rounded, isDark),
            ),
          ],
        ),
        const SizedBox(height: 16),

        // Phone Number with Country Code
        Row(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            SizedBox(
              width: 110,
              child: CustomDropdown<String>(
                label: 'Contact',
                items: const [
                  DropdownMenuItem(
                    value: '+1',
                    child: Text('🇺🇸 +1'),
                  ),
                  DropdownMenuItem(
                    value: '+44',
                    child: Text('🇬🇧 +44'),
                  ),
                  DropdownMenuItem(
                    value: '+91',
                    child: Text('🇮🇳 +91'),
                  ),
                ],
                value: '+1',
                onChanged: (val) {},
              ),
            ),
            const SizedBox(width: 12),
            const Expanded(
              child: CustomTextField(
                label: '',
                hint: '(555) 000-0000',
                keyboardType: TextInputType.phone,
                prefixIcon: null,
                suffixIcon: Icon(
                  Icons.phone_iphone_rounded,
                  color: AppColors.neutral400,
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildGenderOption(String label, IconData icon, bool isDark) {
    final isSelected = _selectedGender == label;

    return GestureDetector(
      onTap: () => setState(() => _selectedGender = label),
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 12),
        decoration: BoxDecoration(
          color: isSelected
              ? (isDark
                    ? AppColors.primary.withOpacity(0.2)
                    : const Color(0xFFE0F5EF))
              : (isDark ? AppColors.neutral800 : Colors.white),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: isSelected
                ? AppColors.primary
                : (isDark ? AppColors.neutral700 : AppColors.neutral200),
          ),
          boxShadow: isSelected
              ? [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.05),
                    blurRadius: 2,
                    offset: const Offset(0, 1),
                  ),
                ]
              : [],
        ),
        child: Stack(
          children: [
            Center(
              child: Column(
                children: [
                  Icon(
                    icon,
                    color: isSelected
                        ? AppColors.primary
                        : (isDark ? AppColors.neutral400 : AppColors.neutral500),
                    size: 24,
                  ),
                  const SizedBox(height: 4),
                  Text(
                    label,
                    style: AppTextStyles.labelMedium.copyWith(
                      color: isSelected
                          ? (isDark ? Colors.white : Colors.black)
                          : (isDark ? AppColors.neutral400 : AppColors.neutral500),
                      fontWeight: isSelected ? FontWeight.bold : FontWeight.w500,
                      fontSize: 12,
                    ),
                  ),
                ],
              ),
            ),
            if (isSelected)
              Positioned(
                top: 0,
                right: 0,
                child: Padding(
                  padding: const EdgeInsets.all(4.0),
                  child: Container(
                    width: 8,
                    height: 8,
                    decoration: const BoxDecoration(
                      color: AppColors.primary,
                      shape: BoxShape.circle,
                    ),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
