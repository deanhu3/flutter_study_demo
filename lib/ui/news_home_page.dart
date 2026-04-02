import 'package:flutter/material.dart';

import '../data/menu_repository.dart';
import '../data/zaobao_menu_models.dart';
import '../mvi/menu_intent.dart';
import '../mvi/menu_state.dart';
import '../mvi/menu_store.dart';
import 'widgets/news_category_tab_bar.dart';

/// Root screen: wires [MenuStore] MVI loop to [NewsCategoryTabBar].
class NewsHomePage extends StatefulWidget {
  const NewsHomePage({
    super.key,
    this.repository,
  });

  final MenuRepository? repository;

  @override
  State<NewsHomePage> createState() => _NewsHomePageState();
}

class _NewsHomePageState extends State<NewsHomePage> {
  late final MenuStore _store = MenuStore(repository: widget.repository);

  @override
  void initState() {
    super.initState();
    _store.dispatch(const LoadMenuIntent());
  }

  @override
  void dispose() {
    _store.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        bottom: false,
        child: ListenableBuilder(
          listenable: _store,
          builder: (context, _) {
            return switch (_store.state) {
              MenuInitial() || MenuLoading() => const Center(
                  child: CircularProgressIndicator(),
                ),
              MenuError(:final message) => Center(
                  child: Padding(
                    padding: const EdgeInsets.all(24),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          message,
                          textAlign: TextAlign.center,
                          style: Theme.of(context).textTheme.bodyMedium,
                        ),
                        const SizedBox(height: 16),
                        FilledButton(
                          onPressed: () =>
                              _store.dispatch(const RetryMenuIntent()),
                          child: const Text('重试'),
                        ),
                      ],
                    ),
                  ),
                ),
              MenuLoaded(:final tabs, :final selectedIndex) =>
                _buildLoaded(context, tabs, selectedIndex),
            };
          },
        ),
      ),
    );
  }

  Widget _buildLoaded(
    BuildContext context,
    List<NavMenuItem> tabs,
    int selectedIndex,
  ) {
    if (tabs.isEmpty) {
      return const Center(child: Text('暂无导航数据'));
    }
    final idx = selectedIndex.clamp(0, tabs.length - 1);
    final current = tabs[idx];
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        NewsCategoryTabBar(
          tabs: tabs,
          selectedIndex: idx,
          onTabSelected: (i) => _store.dispatch(SelectTabIntent(i)),
          onMorePressed: () {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text('更多分类（示例）')),
            );
          },
        ),
        Expanded(
          child: _TabBody(
            title: current.name,
            subtitle: current.targetUrl ?? current.feed,
          ),
        ),
      ],
    );
  }
}

class _TabBody extends StatelessWidget {
  const _TabBody({
    required this.title,
    required this.subtitle,
  });

  final String title;
  final String subtitle;

  @override
  Widget build(BuildContext context) {
    return Container(
      color: const Color(0xFFF7F7F7),
      alignment: Alignment.topCenter,
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                  fontWeight: FontWeight.w600,
                ),
          ),
          const SizedBox(height: 8),
          Text(
            subtitle.isEmpty ? '（无路径）' : subtitle,
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: Colors.black54,
                ),
          ),
        ],
      ),
    );
  }
}
