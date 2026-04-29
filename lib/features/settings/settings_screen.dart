import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:go_router/go_router.dart';

import '../../core/theme/app_theme.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.background,
      appBar: AppBar(
        title: Text('settings_title'.tr()),
        automaticallyImplyLeading: false,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const SizedBox(height: 8),

          // ── Preferences Section ──────────────────────────────────────
          _SectionHeader(label: 'Preferences'),
          const SizedBox(height: 8),

          _SettingsTile(
            icon: Icons.language_rounded,
            iconBg: AppTheme.primaryGreen.withOpacity(0.12),
            iconColor: AppTheme.primaryDark,
            title: 'settings_language'.tr(),
            subtitle: 'settings_language_sub'.tr(),
            onTap: () => context.push('/settings/language'),
          ).animate().fadeIn(delay: 100.ms).slideX(begin: 0.05),

          const SizedBox(height: 8),

          _SettingsTile(
            icon: Icons.notifications_rounded,
            iconBg: Colors.orange.withOpacity(0.12),
            iconColor: Colors.orange.shade700,
            title: 'settings_notifications'.tr(),
            subtitle: 'settings_notifications_sub'.tr(),
            onTap: () {},
          ).animate().fadeIn(delay: 150.ms).slideX(begin: 0.05),

          const SizedBox(height: 20),

          // ── About Section ────────────────────────────────────────────
          _SectionHeader(label: 'About'),
          const SizedBox(height: 8),

          _SettingsTile(
            icon: Icons.info_rounded,
            iconBg: Colors.blue.withOpacity(0.12),
            iconColor: Colors.blue.shade700,
            title: 'settings_about'.tr(),
            subtitle: 'settings_about_sub'.tr(),
            onTap: () => context.push('/settings/about'),
          ).animate().fadeIn(delay: 200.ms).slideX(begin: 0.05),

          const SizedBox(height: 32),

          // ── App Version ──────────────────────────────────────────────
          Center(
            child: Column(
              children: [
                Container(
                  width: 52,
                  height: 52,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    boxShadow: [
                      BoxShadow(
                        color: AppTheme.primaryGreen.withOpacity(0.2),
                        blurRadius: 8,
                        spreadRadius: 2,
                      ),
                    ],
                  ),
                  child: ClipOval(
                    child: Image.asset(
                      'assets/images/app_logo.png',
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  'KrushiMitra',
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w700,
                        color: AppTheme.primaryDark,
                      ),
                ),
                const SizedBox(height: 4),
                Text(
                  'settings_version'.tr(),
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        color: AppTheme.onSurfaceVariant,
                      ),
                ),
              ],
            ),
          ).animate().fadeIn(delay: 300.ms),
        ],
      ),
    );
  }
}

class _SectionHeader extends StatelessWidget {
  final String label;
  const _SectionHeader({required this.label});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(left: 4, bottom: 4),
      child: Text(
        label.toUpperCase(),
        style: Theme.of(context).textTheme.labelLarge?.copyWith(
              color: AppTheme.onSurfaceVariant,
              letterSpacing: 1.2,
              fontSize: 11,
            ),
      ),
    );
  }
}

class _SettingsTile extends StatelessWidget {
  final IconData icon;
  final Color iconBg;
  final Color iconColor;
  final String title;
  final String subtitle;
  final VoidCallback onTap;
  final Widget? trailing;

  const _SettingsTile({
    required this.icon,
    required this.iconBg,
    required this.iconColor,
    required this.title,
    required this.subtitle,
    required this.onTap,
    this.trailing,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppTheme.surface,
      borderRadius: BorderRadius.circular(8),
      child: InkWell(
        borderRadius: BorderRadius.circular(8),
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(8),
            border: Border.all(color: AppTheme.outline),
          ),
          child: Row(
            children: [
              Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  color: iconBg,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Icon(icon, color: iconColor, size: 20),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                            fontWeight: FontWeight.w600,
                          ),
                    ),
                    Text(
                      subtitle,
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                            color: AppTheme.onSurfaceVariant,
                          ),
                    ),
                  ],
                ),
              ),
              trailing ??
                  const Icon(Icons.chevron_right_rounded,
                      color: AppTheme.onSurfaceVariant),
            ],
          ),
        ),
      ),
    );
  }
}
