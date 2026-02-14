import 'package:flutter/material.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../widgets/custom_text_field.dart';
import '../../../widgets/primary_button.dart';
import '../../../widgets/registration_split_layout.dart';

class HospitalProfileScreen extends StatefulWidget {
  const HospitalProfileScreen({super.key});

  @override
  State<HospitalProfileScreen> createState() => _HospitalProfileScreenState();
}

class _HospitalProfileScreenState extends State<HospitalProfileScreen> {
  final _formKey = GlobalKey<FormState>();
  String? _selectedType;

  final List<String> _institutionTypes = [
    'General Hospital',
    'Specialty Clinic',
    'Medical Center',
    'Nursing Home',
    'Diagnostic Center',
  ];

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return RegistrationSplitLayout(
      roleType: 'hospital',
      title: 'Institution Profile',
      subtitle: 'Basic details about your healthcare facility.',
      progressText: 'Step 1 of 3',
      progressValue: 0.33,
      formContent: _buildFormContent(isDark),
      bottomAction: PrimaryButton(
        text: 'Next Step',
        onPressed: () {
          Navigator.pushNamed(
            context,
            '/registration/hospital_infrastructure',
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
          // Institution Logo Upload
          Center(
            child: Stack(
              children: [
                Container(
                  width: 100,
                  height: 100,
                  decoration: BoxDecoration(
                    color: isDark ? AppColors.surfaceDark : Colors.white,
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: isDark
                          ? AppColors.neutral700
                          : AppColors.neutral300,
                      width: 2,
                    ),
                  ),
                  child: Icon(
                    Icons.domain_rounded,
                    size: 32,
                    color: isDark ? AppColors.neutral400 : AppColors.neutral400,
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
          const CustomTextField(
            label: 'Institution Name',
            hint: 'City General Hospital',
            prefixIcon: Icons.business_outlined,
          ),
          const SizedBox(height: 20),
          _buildTypeDropdown(isDark),
          const SizedBox(height: 20),
          const CustomTextField(
            label: 'Contact Number',
            hint: '+1 (555) 000-0000',
            prefixIcon: Icons.phone_outlined,
            keyboardType: TextInputType.phone,
          ),
          const SizedBox(height: 20),
          const CustomTextField(
            label: 'Official Email',
            hint: 'admin@hospital.com',
            prefixIcon: Icons.email_outlined,
            keyboardType: TextInputType.emailAddress,
          ),
        ],
      ),
    );
  }

  Widget _buildTypeDropdown(bool isDark) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(left: 4, bottom: 8),
          child: Text(
            'Institution Type',
            style: AppTextStyles.labelMedium.copyWith(
              color: isDark ? AppColors.neutral300 : AppColors.neutral700,
            ),
          ),
        ),
        Container(
          decoration: BoxDecoration(
            color: isDark ? AppColors.surfaceDark : Colors.white,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
              color: isDark ? AppColors.neutral700 : AppColors.neutral200,
            ),
          ),
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: DropdownButtonHideUnderline(
            child: DropdownButton<String>(
              value: _selectedType,
              hint: Text(
                'Select type',
                style: TextStyle(
                  color: isDark ? AppColors.neutral500 : AppColors.neutral400,
                  fontSize: 14,
                ),
              ),
              isExpanded: true,
              icon: Icon(
                Icons.expand_more_rounded,
                color: isDark ? AppColors.neutral400 : AppColors.neutral400,
              ),
              dropdownColor: isDark ? AppColors.surfaceDark : Colors.white,
              items: _institutionTypes.map((String value) {
                return DropdownMenuItem<String>(
                  value: value,
                  child: Text(
                    value,
                    style: TextStyle(
                      color: isDark ? Colors.white : AppColors.neutral900,
                    ),
                  ),
                );
              }).toList(),
              onChanged: (newValue) {
                setState(() {
                  _selectedType = newValue;
                });
              },
            ),
          ),
        ),
      ],
    );
  }
}
