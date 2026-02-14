import 'package:flutter/material.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../widgets/primary_button.dart';
import '../../../widgets/registration_split_layout.dart';

class HospitalInfrastructureScreen extends StatefulWidget {
  const HospitalInfrastructureScreen({super.key});

  @override
  State<HospitalInfrastructureScreen> createState() =>
      _HospitalInfrastructureScreenState();
}

class _HospitalInfrastructureScreenState
    extends State<HospitalInfrastructureScreen> {
  int _bedCapacity = 50;
  int _departments = 5;
  bool _hasEmergency = true;
  bool _hasAmbulance = true;
  bool _hasICU = true;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return RegistrationSplitLayout(
      roleType: 'hospital',
      title: 'Infrastructure',
      subtitle: 'Details about capacity and available facilities.',
      progressText: 'Step 2 of 3',
      progressValue: 0.66,
      formContent: _buildFormContent(context, isDark),
      bottomAction: PrimaryButton(
        text: 'Next Step',
        onPressed: () {
          Navigator.pushNamed(context, '/registration/hospital_admin');
        },
        icon: Icons.arrow_forward_rounded,
      ),
    );
  }

  Widget _buildFormContent(BuildContext context, bool isDark) {
    return Column(
      children: [
        // Bed Capacity
        _buildCounterRow(
          context,
          title: 'Total Bed Capacity',
          value: _bedCapacity,
          onChanged: (val) => setState(() => _bedCapacity = val),
        ),
        const SizedBox(height: 24),

        // Departments
        _buildCounterRow(
          context,
          title: 'Number of Departments',
          value: _departments,
          onChanged: (val) => setState(() => _departments = val),
        ),
        const SizedBox(height: 32),

        Divider(
          color: isDark
              ? AppColors.neutral800
              : AppColors.neutral200,
        ),
        const SizedBox(height: 24),

        // Services Toggles
        _buildToggleRow(
          context,
          title: 'Emergency Services (24/7)',
          icon: Icons.emergency_rounded,
          value: _hasEmergency,
          onChanged: (val) => setState(() => _hasEmergency = val),
        ),
        const SizedBox(height: 16),
        _buildToggleRow(
          context,
          title: 'Ambulance Service',
          icon: Icons.directions_car_filled_rounded,
          value: _hasAmbulance,
          onChanged: (val) => setState(() => _hasAmbulance = val),
        ),
        const SizedBox(height: 16),
        _buildToggleRow(
          context,
          title: 'ICU / Critical Care',
          icon: Icons.monitor_heart_rounded,
          value: _hasICU,
          onChanged: (val) => setState(() => _hasICU = val),
        ),
      ],
    );
  }

  Widget _buildCounterRow(
    BuildContext context, {
    required String title,
    required int value,
    required Function(int) onChanged,
  }) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: AppTextStyles.labelLarge.copyWith(
            color: isDark ? AppColors.neutral300 : AppColors.neutral700,
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 12),
        Container(
          decoration: BoxDecoration(
            color: isDark ? AppColors.surfaceDark : Colors.white,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(
              color: isDark ? AppColors.neutral700 : AppColors.neutral200,
            ),
          ),
          padding: const EdgeInsets.all(4),
          child: Row(
            children: [
              _buildIconButton(
                context,
                icon: Icons.remove,
                onTap: () {
                  if (value > 0) onChanged(value - 1);
                },
              ),
              Expanded(
                child: Text(
                  '$value',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: isDark ? Colors.white : AppColors.neutral900,
                  ),
                ),
              ),
              _buildIconButton(
                context,
                icon: Icons.add,
                onTap: () => onChanged(value + 1),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildIconButton(
    BuildContext context, {
    required IconData icon,
    required VoidCallback onTap,
  }) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Container(
        width: 48,
        height: 48,
        decoration: BoxDecoration(
          color: isDark ? AppColors.neutral800 : AppColors.neutral50,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Icon(icon, color: AppColors.neutral500, size: 24),
      ),
    );
  }

  Widget _buildToggleRow(
    BuildContext context, {
    required String title,
    required IconData icon,
    required bool value,
    required Function(bool) onChanged,
  }) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: isDark ? AppColors.surfaceDark : Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: isDark ? AppColors.neutral700 : AppColors.neutral200,
        ),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: AppColors.primary.withOpacity(0.1),
              shape: BoxShape.circle,
            ),
            child: Icon(icon, color: AppColors.primary, size: 20),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Text(
              title,
              style: TextStyle(
                fontWeight: FontWeight.w600,
                color: isDark ? Colors.white : AppColors.neutral900,
                fontSize: 15,
              ),
            ),
          ),
          Switch(
            value: value,
            onChanged: onChanged,
            activeColor: AppColors.primary,
          ),
        ],
      ),
    );
  }
}
