import 'package:flutter/material.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../widgets/primary_button.dart';
import '../../../widgets/registration_split_layout.dart';

class LabCertificationsScreen extends StatefulWidget {
  const LabCertificationsScreen({super.key});

  @override
  State<LabCertificationsScreen> createState() =>
      _LabCertificationsScreenState();
}

class _LabCertificationsScreenState extends State<LabCertificationsScreen> {
  bool _isNABL = false;
  bool _isISO = false;

  // Services
  bool _hasPathology = true;
  bool _hasRadiology = false;
  bool _hasMicrobiology = false;
  bool _hasBiochemistry = true;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return RegistrationSplitLayout(
      roleType: 'lab',
      title: 'Certifications',
      subtitle: 'Verify your accreditations and services offered.',
      progressText: 'Step 2 of 3',
      progressValue: 0.66,
      formContent: _buildFormContent(context, isDark),
      bottomAction: PrimaryButton(
        text: 'Next Step',
        onPressed: () {
          Navigator.pushNamed(context, '/registration/lab_admin');
        },
        icon: Icons.arrow_forward_rounded,
      ),
    );
  }

  Widget _buildFormContent(BuildContext context, bool isDark) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Accreditations Section
        Text(
          'Accreditations',
          style: AppTextStyles.titleMedium.copyWith(
            color: isDark ? Colors.white : AppColors.neutral900,
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 16),
        _buildToggleRow(
          context,
          title: 'NABL Accredited',
          subtitle:
              'National Accreditation Board for Testing and Calibration Laboratories',
          value: _isNABL,
          onChanged: (val) => setState(() => _isNABL = val),
        ),
        const SizedBox(height: 16),
        _buildToggleRow(
          context,
          title: 'ISO Certified',
          subtitle:
              'International Organization for Standardization',
          value: _isISO,
          onChanged: (val) => setState(() => _isISO = val),
        ),

        const SizedBox(height: 32),
        Divider(
          color: isDark
              ? AppColors.neutral800
              : AppColors.neutral200,
        ),
        const SizedBox(height: 24),

        // Services Section
        Text(
          'Services Offered',
          style: AppTextStyles.titleMedium.copyWith(
            color: isDark ? Colors.white : AppColors.neutral900,
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 16),

        _buildCheckboxRow(
          context,
          'Pathology',
          _hasPathology,
          (v) => setState(() => _hasPathology = v!),
        ),
        _buildCheckboxRow(
          context,
          'Radiology (X-Ray, CT, MRI)',
          _hasRadiology,
          (v) => setState(() => _hasRadiology = v!),
        ),
        _buildCheckboxRow(
          context,
          'Microbiology',
          _hasMicrobiology,
          (v) => setState(() => _hasMicrobiology = v!),
        ),
        _buildCheckboxRow(
          context,
          'Biochemistry',
          _hasBiochemistry,
          (v) => setState(() => _hasBiochemistry = v!),
        ),
      ],
    );
  }

  Widget _buildToggleRow(
    BuildContext context, {
    required String title,
    String? subtitle,
    required bool value,
    required Function(bool) onChanged,
  }) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: isDark ? AppColors.surfaceDark : Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: isDark ? AppColors.neutral700 : AppColors.neutral200,
        ),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: TextStyle(
                    fontWeight: FontWeight.w600,
                    color: isDark ? Colors.white : AppColors.neutral900,
                    fontSize: 16,
                  ),
                ),
                if (subtitle != null) ...[
                  const SizedBox(height: 4),
                  Text(
                    subtitle,
                    style: TextStyle(
                      color: isDark
                          ? AppColors.neutral400
                          : AppColors.neutral500,
                      fontSize: 12,
                    ),
                  ),
                ],
              ],
            ),
          ),
          const SizedBox(width: 16),
          Switch(
            value: value,
            onChanged: onChanged,
            activeColor: AppColors.primary,
          ),
        ],
      ),
    );
  }

  Widget _buildCheckboxRow(
    BuildContext context,
    String title,
    bool value,
    Function(bool?) onChanged,
  ) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Container(
        decoration: BoxDecoration(
          color: isDark ? AppColors.surfaceDark : Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: value
                ? AppColors.primary
                : (isDark ? AppColors.neutral700 : AppColors.neutral200),
          ),
        ),
        child: CheckboxListTile(
          value: value,
          onChanged: onChanged,
          title: Text(
            title,
            style: TextStyle(
              color: isDark ? Colors.white : AppColors.neutral900,
              fontSize: 14,
              fontWeight: FontWeight.w500,
            ),
          ),
          activeColor: AppColors.primary,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          contentPadding: const EdgeInsets.symmetric(horizontal: 12),
        ),
      ),
    );
  }
}
