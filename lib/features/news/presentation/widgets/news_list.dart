import 'dart:developer' as developer;

import 'package:flutter/material.dart';

import '../../../../core/utils/date_formatters.dart';
import '../../domain/entity/news_article.dart';
import 'date_header.dart';
import 'news_tile.dart';

class NewsList extends StatefulWidget {
  const NewsList({
    super.key,
    required this.articles,
    required this.locale,
    required this.onTap,
  });

  final List<NewsArticle> articles;
  final Locale locale;
  final void Function(NewsArticle article) onTap;

  @override
  State<NewsList> createState() => _NewsListState();
}

class _NewsListState extends State<NewsList> {
  final Set<String> _precachedUrls = {};

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _precacheImages(widget.articles);
  }

  @override
  void didUpdateWidget(NewsList oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (!identical(oldWidget.articles, widget.articles)) {
      _precacheImages(widget.articles);
    }
  }

  @override
  Widget build(BuildContext context) {
    final bottomInset = MediaQuery.of(context).padding.bottom;
    final entries = _buildEntries(widget.articles, widget.locale);
    return ListView.builder(
      padding: EdgeInsets.fromLTRB(16, 8, 16, 16 + bottomInset),
      itemCount: entries.length,
      itemBuilder: (context, index) {
        final entry = entries[index];
        if (entry.header != null) {
          return DateHeader(title: entry.header!);
        }
        final article = entry.article!;
        return NewsTile(
          article: article,
          timeLabel: article.publishedAt != null
              ? formatTime(article.publishedAt!, widget.locale)
              : '',
          onTap: () => widget.onTap(article),
        );
      },
    );
  }

  List<_NewsEntry> _buildEntries(List<NewsArticle> articles, Locale locale) {
    final entries = <_NewsEntry>[];
    String? currentKey;
    for (final article in articles) {
      final publishedAt = article.publishedAt;
      if (publishedAt != null) {
        final key = dateKey(publishedAt);
        if (key != currentKey) {
          currentKey = key;
          entries.add(_NewsEntry.header(formatDateHeader(publishedAt, locale)));
        }
      }
      entries.add(_NewsEntry.article(article));
    }
    return entries;
  }

  void _precacheImages(List<NewsArticle> articles) {
    final urls = articles
        .map((article) => article.urlToImage?.trim())
        .whereType<String>()
        .where((url) => url.isNotEmpty && !_precachedUrls.contains(url))
        .toList();
    if (urls.isEmpty) {
      return;
    }
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) {
        return;
      }
      for (final url in urls) {
        precacheImage(
          NetworkImage(url),
          context,
          onError: (error, stackTrace) {
            developer.log(
              'Precache failed: $url',
              name: 'NewsList',
              error: error,
              stackTrace: stackTrace,
            );
          },
        );
        _precachedUrls.add(url);
      }
    });
  }
}

class _NewsEntry {
  const _NewsEntry.header(this.header) : article = null;
  const _NewsEntry.article(this.article) : header = null;

  final String? header;
  final NewsArticle? article;
}
