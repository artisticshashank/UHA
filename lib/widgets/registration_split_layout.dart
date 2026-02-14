import 'package:flutter/material.dart';
import 'package:flutter/foundation.dart' show kIsWeb;
import '../core/theme/app_colors.dart';
import '../core/theme/app_text_styles.dart';
import '../core/utils/responsive.dart';

/// Reusable split-screen layout for registration flows
/// Mobile: Stacked layout
/// Desktop/Tablet: Split screen with branding left, form right
class RegistrationSplitLayout extends StatelessWidget {
  final String title;
  final String subtitle;
  final Widget formContent;
  final VoidCallback? onBack;
  final String? progressText;
  final double? progressValue;
  final Widget? bottomAction;
  final String roleType;

  const RegistrationSplitLayout({
    super.key,
    required this.title,
    required this.subtitle,
    required this.formContent,
    required this.roleType,
    this.onBack,
    this.progressText,
    this.progressValue,
    this.bottomAction,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      backgroundColor: isDark ? AppColors.backgroundDark : AppColors.backgroundLight,
      body: SafeArea(
        child: (kIsWeb || context.isDesktop || context.isTablet)
            ? _buildSplitLayout(context, isDark)
            : _buildMobileLayout(context, isDark),
      ),
    );
  }

  Widget _buildMobileLayout(BuildContext context, bool isDark) {
    return Column(
      children: [
        _buildMobileHeader(context, isDark),
        if (progressText != null && progressValue != null)
          _buildProgressBar(context, isDark),
        Expanded(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: AppTextStyles.displayMedium.copyWith(
                    color: isDark ? Colors.white : AppColors.neutral900,
                    fontSize: 28,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  subtitle,
                  style: AppTextStyles.bodyMedium.copyWith(
                    color: isDark ? AppColors.neutral400 : AppColors.neutral500,
                  ),
                ),
                const SizedBox(height: 32),
                formContent,
              ],
            ),
          ),
        ),
        if (bottomAction != null)
          Padding(
            padding: const EdgeInsets.all(24),
            child: bottomAction!,
          ),
      ],
    );
  }

  Widget _buildSplitLayout(BuildContext context, bool isDark) {
    return Row(
      children: [
        // Left Panel - Branding
        Expanded(
          flex: 5,
          child: _buildBrandingPanel(context, isDark),
        ),
        // Right Panel - Form
        Expanded(
          flex: 6,
          child: _buildFormPanel(context, isDark),
        ),
      ],
    );
  }

  Widget _buildBrandingPanel(BuildContext context, bool isDark) {
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: isDark
              ? [
                  AppColors.primary.withOpacity(0.1),
                  AppColors.backgroundDark,
                ]
              : [
                  const Color(0xFFE0F2F1),
                  AppColors.backgroundLight,
                ],
        ),
      ),
      child: Stack(
        children: [
          // Decorative circles
          Positioned(
            top: -100,
            left: -100,
            child: Container(
              width: 300,
              height: 300,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: AppColors.primary.withOpacity(0.05),
              ),
            ),
          ),
          Positioned(
            bottom: -80,
            right: -80,
            child: Container(
              width: 250,
              height: 250,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: AppColors.primary.withOpacity(0.05),
              ),
            ),
          ),
          // Content
          Center(
            child: Padding(
              padding: const EdgeInsets.all(48),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  _buildRoleIcon(isDark),
                  const SizedBox(height: 32),
                  Text(
                    _getBrandingTitle(),
                    style: AppTextStyles.displayLarge.copyWith(
                      color: isDark ? Colors.white : AppColors.neutral900,
                      fontSize: 36,
                      fontWeight: FontWeight.bold,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 16),
                  Text(
                    _getBrandingSubtitle(),
                    textAlign: TextAlign.center,
                    style: AppTextStyles.bodyLarge.copyWith(
                      color: isDark ? AppColors.neutral400 : AppColors.neutral600,
                      fontSize: 16,
                      height: 1.6,
                    ),
                  ),
                  const SizedBox(height: 48),
                  ..._getFeatures(isDark),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFormPanel(BuildContext context, bool isDark) {
    return Container(
      color: isDark ? AppColors.backgroundDark : Colors.white,
      child: Column(
        children: [
          // Header
          Padding(
            padding: const EdgeInsets.all(32),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                InkWell(
                  onTap: onBack ?? () => Navigator.pop(context),
                  borderRadius: BorderRadius.circular(20),
                  child: Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: isDark ? AppColors.surfaceDark : AppColors.neutral50,
                      shape: BoxShape.circle,
                    ),
                    child: Icon(
                      Icons.arrow_back_ios_new_rounded,
                      color: isDark ? Colors.white : AppColors.neutral600,
                      size: 20,
                    ),
                  ),
                ),
                Text(
                  roleType.toLowerCase() == 'login' ? 'Login' : 'Registration',
                  style: AppTextStyles.bodyMedium.copyWith(
                    color: isDark ? AppColors.neutral400 : AppColors.neutral500,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                const SizedBox(width: 52),
              ],
            ),
          ),
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 48),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  if (progressText != null && progressValue != null)
                    _buildProgressBar(context, isDark),
                  const SizedBox(height: 32),
                  Text(
                    title,
                    style: AppTextStyles.displayMedium.copyWith(
                      color: isDark ? Colors.white : AppColors.neutral900,
                      fontSize: 28,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    subtitle,
                    style: AppTextStyles.bodyMedium.copyWith(
                      color: isDark ? AppColors.neutral400 : AppColors.neutral500,
                    ),
                  ),
                  const SizedBox(height: 32),
                  formContent,
                  const SizedBox(height: 32),
                ],
              ),
            ),
          ),
          if (bottomAction != null)
            Padding(
              padding: const EdgeInsets.all(48),
              child: bottomAction!,
            ),
        ],
      ),
    );
  }

  Widget _buildMobileHeader(BuildContext context, bool isDark) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          IconButton(
            onPressed: onBack ?? () => Navigator.maybePop(context),
            icon: Icon(
              Icons.arrow_back_ios_new,
              size: 20,
              color: isDark ? Colors.white : const Color(0xFF111827),
            ),
            style: IconButton.styleFrom(
              backgroundColor: isDark ? AppColors.neutral800 : Colors.white,
              highlightColor: AppColors.neutral100,
            ),
          ),
          Text(
            roleType.toLowerCase() == 'login' ? 'Login' : 'Registration',
            style: AppTextStyles.headlineMedium.copyWith(
              fontSize: 18,
              fontWeight: FontWeight.w600,
              color: isDark ? Colors.white : const Color(0xFF111827),
            ),
          ),
          const SizedBox(width: 40),
        ],
      ),
    );
  }

  Widget _buildProgressBar(BuildContext context, bool isDark) {
    return Padding(
      padding: EdgeInsets.symmetric(
        horizontal: context.isMobile ? 24 : 0,
        vertical: 8,
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                progressText!,
                style: TextStyle(
                  color: AppColors.primary,
                  fontWeight: FontWeight.w600,
                  fontSize: 14,
                ),
              ),
              Text(
                '${(progressValue! * 100).toInt()}% Completed',
                style: TextStyle(
                  color: isDark ? AppColors.neutral400 : AppColors.neutral500,
                  fontSize: 12,
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          ClipRRect(
            borderRadius: BorderRadius.circular(4),
            child: LinearProgressIndicator(
              value: progressValue,
              backgroundColor: isDark ? AppColors.surfaceDark : AppColors.neutral200,
              valueColor: const AlwaysStoppedAnimation<Color>(AppColors.primary),
              minHeight: 8,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildRoleIcon(bool isDark) {
    IconData icon;
    switch (roleType.toLowerCase()) {
      case 'doctor':
        icon = Icons.medical_services_rounded;
        break;
      case 'hospital':
        icon = Icons.local_hospital_rounded;
        break;
      case 'lab':
        icon = Icons.science_rounded;
        break;
      case 'pharmacy':
        icon = Icons.local_pharmacy_rounded;
        break;
      case 'patient':
        icon = Icons.person_rounded;
        break;
      case 'login':
        icon = Icons.lock_rounded;
        break;
      default:
        icon = Icons.health_and_safety_rounded;
    }

    return Container(
      width: 120,
      height: 120,
      decoration: BoxDecoration(
        color: isDark ? AppColors.surfaceDark : Colors.white,
        shape: BoxShape.circle,
        boxShadow: [
          BoxShadow(
            color: AppColors.primary.withOpacity(0.2),
            blurRadius: 30,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Icon(
        icon,
        size: 60,
        color: AppColors.primary,
      ),
    );
  }

  String _getBrandingTitle() {
    switch (roleType.toLowerCase()) {
      case 'doctor':
        return 'Join UHA Network';
      case 'hospital':
        return 'Partner with UHA';
      case 'lab':
        return 'Join Our Labs';
      case 'pharmacy':
        return 'Pharmacy Network';
      case 'login':
        return 'Welcome Back to UHA';
      default:
        return 'Welcome to UHA';
    }
  }

  String _getBrandingSubtitle() {
    switch (roleType.toLowerCase()) {
      case 'doctor':
        return 'Provide quality healthcare to millions of patients across the platform';
      case 'hospital':
        return 'Connect with patients and healthcare providers nationwide';
      case 'lab':
        return 'Deliver diagnostic excellence to patients everywhere';
      case 'pharmacy':
        return 'Serve patients with reliable medication fulfillment';
      case 'login':
        return 'Access your health records and connect with healthcare providers securely';
      default:
        return 'One platform, universal healthcare access';
    }
  }

  List<Widget> _getFeatures(bool isDark) {
    final features = _getRoleFeatures();
    return features
        .map((feature) => Padding(
              padding: const EdgeInsets.only(bottom: 24),
              child: _buildFeatureItem(
                icon: feature['icon'] as IconData,
                title: feature['title'] as String,
                subtitle: feature['subtitle'] as String,
                isDark: isDark,
              ),
            ))
        .toList();
  }

  List<Map<String, dynamic>> _getRoleFeatures() {
    switch (roleType.toLowerCase()) {
      case 'doctor':
        return [
          {
            'icon': Icons.verified_user_rounded,
            'title': 'Verified Credentials',
            'subtitle': 'Secure & HIPAA compliant'
          },
          {
            'icon': Icons.groups_rounded,
            'title': 'Connect with Patients',
            'subtitle': 'Access nationwide network'
          },
          {
            'icon': Icons.analytics_rounded,
            'title': 'Practice Analytics',
            'subtitle': 'Track your impact & growth'
          },
        ];
      case 'hospital':
        return [
          {
            'icon': Icons.admin_panel_settings_rounded,
            'title': 'Admin Dashboard',
            'subtitle': 'Manage operations efficiently'
          },
          {
            'icon': Icons.people_rounded,
            'title': 'Staff Management',
            'subtitle': 'Coordinate your team'
          },
          {
            'icon': Icons.insights_rounded,
            'title': 'Hospital Analytics',
            'subtitle': 'Data-driven decisions'
          },
        ];
      case 'lab':
        return [
          {
            'icon': Icons.verified_rounded,
            'title': 'Certified Lab',
            'subtitle': 'Quality assurance standards'
          },
          {
            'icon': Icons.speed_rounded,
            'title': 'Fast Results',
            'subtitle': 'Quick turnaround time'
          },
          {
            'icon': Icons.security_rounded,
            'title': 'Secure Reports',
            'subtitle': 'HIPAA compliant data'
          },
        ];
      case 'pharmacy':
        return [
          {
            'icon': Icons.local_shipping_rounded,
            'title': 'Fast Delivery',
            'subtitle': 'Quick prescription fulfillment'
          },
          {
            'icon': Icons.inventory_rounded,
            'title': 'Stock Management',
            'subtitle': 'Automated inventory'
          },
          {
            'icon': Icons.price_check_rounded,
            'title': 'Best Pricing',
            'subtitle': 'Competitive rates'
          },
        ];
      case 'login':
        return [
          {
            'icon': Icons.security_rounded,
            'title': 'Secure Access',
            'subtitle': 'HIPAA compliant security'
          },
          {
            'icon': Icons.description_rounded,
            'title': 'All Records',
            'subtitle': 'Complete health history'
          },
          {
            'icon': Icons.people_rounded,
            'title': 'Connected Care',
            'subtitle': 'All providers in one place'
          },
        ];
      default:
        return [
          {
            'icon': Icons.health_and_safety_rounded,
            'title': 'Quality Care',
            'subtitle': 'Expert healthcare'
          },
          {
            'icon': Icons.location_on_rounded,
            'title': 'Nationwide',
            'subtitle': 'Access everywhere'
          },
          {
            'icon': Icons.security_rounded,
            'title': 'Secure',
            'subtitle': 'Your data protected'
          },
        ];
    }
  }

  Widget _buildFeatureItem({
    required IconData icon,
    required String title,
    required String subtitle,
    required bool isDark,
  }) {
    return Row(
      children: [
        Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: AppColors.primary.withOpacity(0.1),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Icon(icon, color: AppColors.primary, size: 24),
        ),
        const SizedBox(width: 16),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: TextStyle(
                  color: isDark ? Colors.white : AppColors.neutral900,
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                subtitle,
                style: TextStyle(
                  color: isDark ? AppColors.neutral400 : AppColors.neutral600,
                  fontSize: 13,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
