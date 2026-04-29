import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../core/providers/language_provider.dart';
import '../../core/theme/app_theme.dart';

class LanguageScreen extends ConsumerStatefulWidget {
  const LanguageScreen({super.key});

  @override
  ConsumerState<LanguageScreen> createState() => _LanguageScreenState();
}

class _LanguageScreenState extends ConsumerState<LanguageScreen> {
  late String _selectedCode;

  static const List<_Language> _languages = [
    _Language(code: 'en', nameKey: 'language_english', flag: '🇬🇧'),
    _Language(code: 'hi', nameKey: 'language_hindi', flag: '🇮🇳'),
    _Language(code: 'es', nameKey: 'language_spanish', flag: '🇪🇸'),
    _Language(code: 'mr', nameKey: 'language_marathi', flag: '🇮🇳'),
  ];

  @override
  void initState() {
    super.initState();
    _selectedCode = ref.read(languageProvider).languageCode;
  }

  Future<void> _apply() async {
    final notifier = ref.read(languageProvider.notifier);
    final locale = Locale(_selectedCode);
    await notifier.setLocale(locale);
    if (mounted) {
      context.setLocale(locale);
      context.pop();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.background,
      appBar: AppBar(
        title: Text('language_title'.tr()),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_rounded),
          onPressed: () => context.pop(),
        ),
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 16, 20, 8),
            child: Text(
              'language_subtitle'.tr(),
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: AppTheme.onSurfaceVariant,
                  ),
            ),
          ),
          Expanded(
            child: ListView.separated(
              padding: const EdgeInsets.all(16),
              separatorBuilder: (_, __) => const SizedBox(height: 8),
              itemCount: _languages.length,
              itemBuilder: (context, i) {
                final lang = _languages[i];
                final isSelected = _selectedCode == lang.code;
                return _LanguageTile(
                  language: lang,
                  isSelected: isSelected,
                  onTap: () => setState(() => _selectedCode = lang.code),
                ).animate().fadeIn(delay: Duration(milliseconds: 60 * i));
              },
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 8, 20, 32),
            child: SizedBox(
              width: double.infinity,
              height: 52,
              child: FilledButton(
                onPressed: _apply,
                child: Text('language_apply'.tr()),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _Language {
  final String code;
  final String nameKey;
  final String flag;
  const _Language({
    required this.code,
    required this.nameKey,
    required this.flag,
  });
}

class _LanguageTile extends StatelessWidget {
  final _Language language;
  final bool isSelected;
  final VoidCallback onTap;

  const _LanguageTile({
    required this.language,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 200),
      decoration: BoxDecoration(
        color: isSelected
            ? AppTheme.primaryGreen.withOpacity(0.1)
            : AppTheme.surface,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(
          color: isSelected ? AppTheme.primaryGreen : AppTheme.outline,
          width: isSelected ? 2 : 1,
        ),
      ),
      child: InkWell(
        borderRadius: BorderRadius.circular(8),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
          child: Row(
            children: [
              Text(language.flag, style: const TextStyle(fontSize: 28)),
              const SizedBox(width: 16),
              Expanded(
                child: Text(
                  language.nameKey.tr(),
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        fontWeight:
                            isSelected ? FontWeight.w700 : FontWeight.w500,
                        color: isSelected
                            ? AppTheme.primaryDark
                            : AppTheme.onSurface,
                      ),
                ),
              ),
              if (isSelected)
                const Icon(Icons.check_circle_rounded,
                    color: AppTheme.primaryGreen),
            ],
          ),
        ),
      ),
    );
  }
}
