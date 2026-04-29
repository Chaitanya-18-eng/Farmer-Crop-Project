import 'dart:io';
import 'dart:typed_data';

import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:go_router/go_router.dart';

import '../../core/models/scan_result.dart';
import '../../core/theme/app_theme.dart';

class ResultsScreen extends StatelessWidget {
  final ScanResult result;

  const ResultsScreen({super.key, required this.result});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.background,
      body: CustomScrollView(
        slivers: [
          _buildAppBar(context),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildDiseaseHeader(context),
                  const SizedBox(height: 20),
                  _buildInfoCards(context),
                  const SizedBox(height: 20),
                  _buildSymptoms(context),
                  const SizedBox(height: 20),
                  _buildTreatment(context),
                  const SizedBox(height: 20),
                  _buildPrevention(context),
                  const SizedBox(height: 32),
                  _buildScanAnotherButton(context),
                  const SizedBox(height: 24),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAppBar(BuildContext context) {
    return SliverAppBar(
      expandedHeight: 260,
      pinned: true,
      backgroundColor: AppTheme.surface,
      leading: IconButton(
        icon: const Icon(Icons.arrow_back_rounded),
        onPressed: () => context.go('/scan'),
      ),
      title: Text(
        'results_title'.tr(),
        style: Theme.of(context).textTheme.titleLarge,
      ),
      flexibleSpace: FlexibleSpaceBar(
        background: result.localImagePath != null
            ? Image.file(
                File(result.localImagePath!),
                fit: BoxFit.cover,
                errorBuilder: (_, __, ___) => _imagePlaceholder(),
              )
            : _imagePlaceholder(),
      ),
    );
  }

  Widget _imagePlaceholder() {
    return Container(
      color: AppTheme.surfaceVariant,
      child: Center(
        child: ClipRRect(
          borderRadius: BorderRadius.circular(12),
          child: Image.asset(
            'assets/images/app_logo.png',
            width: 60,
            height: 60,
            fit: BoxFit.cover,
          ),
        ),
      ),
    );
  }

  Widget _buildDiseaseHeader(BuildContext context) {
    final severityColor = AppTheme.severityColor(result.severity);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Container(
              padding:
                  const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
              decoration: BoxDecoration(
                color: severityColor.withOpacity(0.12),
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: severityColor),
              ),
              child: Text(
                result.severity,
                style: Theme.of(context).textTheme.labelLarge?.copyWith(
                      color: severityColor,
                      fontWeight: FontWeight.w600,
                    ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 10),
        Text(
          result.diseaseName,
          style: Theme.of(context).textTheme.headlineLarge?.copyWith(
                fontWeight: FontWeight.w800,
              ),
        ).animate().fadeIn().slideY(begin: 0.2),
        const SizedBox(height: 4),
        Row(
          children: [
            const Icon(Icons.local_florist_rounded,
                size: 16, color: AppTheme.primaryDark),
            const SizedBox(width: 6),
            Text(
              result.plantName,
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    color: AppTheme.primaryDark,
                  ),
            ),
          ],
        ).animate().fadeIn(delay: 100.ms),
      ],
    );
  }

  Widget _buildInfoCards(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: _InfoCard(
            icon: Icons.local_florist_rounded,
            label: 'results_plant'.tr(),
            value: result.plantName,
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: _InfoCard(
            icon: Icons.bug_report_rounded,
            label: 'results_disease'.tr(),
            value: result.diseaseName,
          ),
        ),
      ],
    ).animate().fadeIn(delay: 150.ms);
  }

  Widget _buildSymptoms(BuildContext context) {
    if (result.symptoms.isEmpty) return const SizedBox.shrink();
    return _SectionCard(
      title: 'results_symptoms'.tr(),
      icon: Icons.medical_information_rounded,
      child: Column(
        children: result.symptoms.map((symptom) {
          return Padding(
            padding: const EdgeInsets.only(bottom: 8),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Icon(Icons.circle,
                    size: 6, color: AppTheme.primaryDark),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(
                    symptom,
                    style: Theme.of(context).textTheme.bodyMedium,
                  ),
                ),
              ],
            ),
          );
        }).toList(),
      ),
    ).animate().fadeIn(delay: 200.ms);
  }

  Widget _buildTreatment(BuildContext context) {
    return _SectionCard(
      title: 'results_treatment'.tr(),
      icon: Icons.healing_rounded,
      iconColor: AppTheme.warningColor,
      child: Text(
        result.treatment,
        style: Theme.of(context).textTheme.bodyMedium,
      ),
    ).animate().fadeIn(delay: 250.ms);
  }

  Widget _buildPrevention(BuildContext context) {
    return _SectionCard(
      title: 'results_prevention'.tr(),
      icon: Icons.shield_rounded,
      iconColor: AppTheme.successColor,
      child: Text(
        result.prevention,
        style: Theme.of(context).textTheme.bodyMedium,
      ),
    ).animate().fadeIn(delay: 300.ms);
  }

  Widget _buildScanAnotherButton(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 52,
      child: FilledButton.icon(
        onPressed: () => context.go('/scan'),
        icon: const Icon(Icons.camera_alt_rounded),
        label: Text('scan_another'.tr()),
      ),
    ).animate().fadeIn(delay: 350.ms).slideY(begin: 0.3);
  }
}

class _InfoCard extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;

  const _InfoCard({
    required this.icon,
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppTheme.surface,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: AppTheme.outline),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, size: 18, color: AppTheme.primaryDark),
          const SizedBox(height: 6),
          Text(
            label,
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  color: AppTheme.onSurfaceVariant,
                ),
          ),
          const SizedBox(height: 2),
          Text(
            value,
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  fontWeight: FontWeight.w600,
                ),
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ),
    );
  }
}

class _SectionCard extends StatelessWidget {
  final String title;
  final IconData icon;
  final Color? iconColor;
  final Widget child;

  const _SectionCard({
    required this.title,
    required this.icon,
    this.iconColor,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppTheme.surface,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: AppTheme.outline),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon, size: 18, color: iconColor ?? AppTheme.primaryDark),
              const SizedBox(width: 8),
              Text(
                title,
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          child,
        ],
      ),
    );
  }
}
