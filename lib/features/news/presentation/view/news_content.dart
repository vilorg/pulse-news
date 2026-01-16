import 'package:flutter/material.dart';
import 'package:pulsenews/l10n/app_localizations.dart';

import '../controller/news_controller.dart';
import '../controller/news_state.dart';
import '../widgets/empty_state.dart';
import '../widgets/error_state.dart';
import '../widgets/news_list.dart';
import '../widgets/search_panel.dart';
import '../widgets/skeleton_list.dart';

class NewsContent extends StatelessWidget {
  const NewsContent({
    super.key,
    required this.controller,
    required this.queryController,
    required this.l10n,
    required this.onSearch,
    required this.onOpenUrl,
  });

  final NewsController controller;
  final TextEditingController queryController;
  final AppLocalizations l10n;
  final VoidCallback onSearch;
  final void Function(String? url) onOpenUrl;

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<NewsState>(
      initialData: const NewsIdle(),
      stream: controller.state,
      builder: (context, snapshot) {
        final state = snapshot.data ?? const NewsIdle();
        return NestedScrollView(
          headerSliverBuilder: (context, _) => [
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
                child: SearchPanel(
                  controller: queryController,
                  onSearch: onSearch,
                  hintText: l10n.searchHint,
                  helperText: l10n.searchHelper,
                  buttonText: l10n.search,
                ),
              ),
            ),
          ],
          body: _buildState(context, state),
        );
      },
    );
  }

  Widget _buildState(BuildContext context, NewsState state) {
    if (state is NewsLoading) {
      return const SkeletonList();
    }
    if (state is NewsError) {
      final message = state.message.isEmpty ? l10n.errorLoading : state.message;
      return _wrapState(context, ErrorState(message: message));
    }
    if (state is NewsEmpty) {
      return _wrapState(context, EmptyState(message: l10n.newsNotFound));
    }
    if (state is NewsData) {
      final locale = Localizations.localeOf(context);
      return NewsList(
        articles: state.articles,
        locale: locale,
        onTap: (article) => onOpenUrl(article.url),
      );
    }
    return _wrapState(context, EmptyState(message: l10n.idlePrompt));
  }

  Widget _wrapState(BuildContext context, Widget child) {
    final bottomInset = MediaQuery.of(context).padding.bottom;
    return ListView(
      padding: EdgeInsets.fromLTRB(16, 12, 16, 16 + bottomInset),
      children: [child],
    );
  }
}
