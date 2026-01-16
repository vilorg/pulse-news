import 'dart:developer' as developer;

import 'package:flutter/material.dart';
import 'package:pulsenews/l10n/app_localizations.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../../core/l10n/locale_controller.dart';
import '../../../../core/theme/theme_controller.dart';
import '../controller/news_controller.dart';
import '../widgets/news_background.dart';
import 'news_content.dart';

class NewsScreen extends StatefulWidget {
  const NewsScreen({
    super.key,
    required this.controller,
    required this.themeController,
    required this.localeController,
  });

  final NewsController controller;
  final ThemeController themeController;
  final LocaleController localeController;

  @override
  State<NewsScreen> createState() => _NewsScreenState();
}

class _NewsScreenState extends State<NewsScreen> {
  final TextEditingController _queryController = TextEditingController();

  @override
  void dispose() {
    _queryController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return Scaffold(
      backgroundColor: Colors.transparent,
      appBar: AppBar(
        title: Text(l10n.appTitle),
        actions: [
          ValueListenableBuilder<Locale>(
            valueListenable: widget.localeController.locale,
            builder: (context, locale, _) {
              final label = locale.languageCode == 'ru' ? 'RU' : 'EN';
              return TextButton.icon(
                onPressed: widget.localeController.toggle,
                icon: const Icon(Icons.translate),
                label: Text(label),
              );
            },
          ),
          ValueListenableBuilder<ThemeMode>(
            valueListenable: widget.themeController.mode,
            builder: (context, mode, _) {
              final isDark = mode == ThemeMode.dark;
              return IconButton(
                icon: Icon(isDark ? Icons.light_mode : Icons.dark_mode),
                onPressed: widget.themeController.toggle,
              );
            },
          ),
        ],
      ),
      body: Stack(
        children: [
          const Positioned.fill(child: NewsBackground()),
          SafeArea(
            bottom: false,
            child: NewsContent(
              controller: widget.controller,
              queryController: _queryController,
              l10n: l10n,
              onSearch: _onSearch,
              onOpenUrl: (url) => _openUrl(context, url),
            ),
          ),
        ],
      ),
    );
  }

  void _onSearch() {
    final query = _queryController.text;
    widget.controller.search(query);
    developer.log('Search pressed: ${query.trim()}', name: 'NewsScreen');
    FocusScope.of(context).unfocus();
  }

  Future<void> _openUrl(BuildContext context, String? url) async {
    final l10n = AppLocalizations.of(context)!;
    final value = url?.trim() ?? '';
    if (value.isEmpty) {
      developer.log('Link unavailable', name: 'NewsScreen');
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(l10n.linkUnavailable)),
      );
      return;
    }
    final uri = Uri.tryParse(value);
    if (uri == null) {
      developer.log('Invalid url: $value', name: 'NewsScreen');
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(l10n.linkUnavailable)),
      );
      return;
    }
    final launched = await launchUrl(uri, mode: LaunchMode.externalApplication);
    if (!launched && context.mounted) {
      developer.log('Launch failed: $value', name: 'NewsScreen');
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(l10n.linkUnavailable)),
      );
    }
  }
}
