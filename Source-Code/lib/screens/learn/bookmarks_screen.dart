import 'package:material_ui/material_ui.dart';

import '../../core/constants/app_constants.dart';
import '../../models/safety_topic.dart';
import '../../providers/app_state.dart';
import '../../theme/app_colors.dart';
import '../../widgets/empty_state_card.dart';
import '../../widgets/section_header.dart';
import 'topic_detail_screen.dart';

/// Displays and manages the user's bookmarked favorite safety topics.
class BookmarksScreen extends StatelessWidget {
  const BookmarksScreen({
    super.key,
    required this.appState,
  });

  final AppState appState;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Bookmarks'),
        actions: [
          ListenableBuilder(
            listenable: appState,
            builder: (context, _) {
              if (appState.bookmarkedTopicIds.isEmpty) {
                return const SizedBox.shrink();
              }
              return IconButton(
                tooltip: 'Clear bookmarks',
                icon: const Icon(Icons.delete_sweep_outlined),
                onPressed: appState.clearBookmarkedTopics,
              );
            },
          ),
        ],
      ),
      body: ListenableBuilder(
        listenable: appState,
        builder: (context, _) {
          final bookmarked = kSafetyTopics
              .where((topic) => appState.isTopicBookmarked(topic.id))
              .toList();
          final available = kSafetyTopics
              .where((topic) => !appState.isTopicBookmarked(topic.id))
              .toList();

          return SafeArea(
            child: ListView(
              padding: const EdgeInsets.all(AppConstants.spacingMd),
              children: [
                SectionHeader(
                  title: 'Saved Safety Topics',
                  trailing: Text(
                    '${bookmarked.length} saved',
                    style: theme.textTheme.bodyMedium?.copyWith(fontSize: 13),
                  ),
                ),
                if (bookmarked.isEmpty)
                  const EmptyStateCard(
                    icon: Icons.bookmark_border_rounded,
                    title: 'No Bookmarks Yet',
                    message:
                        'Tap the bookmark icon on any topic below to save it for quick access.',
                  )
                else
                  for (final topic in bookmarked) ...[
                    Card(
                      clipBehavior: Clip.antiAlias,
                      child: ListTile(
                        leading: CircleAvatar(
                          backgroundColor:
                              AppColors.orange.withValues(alpha: 0.14),
                          child: const Icon(
                            Icons.bookmark,
                            color: AppColors.orange,
                          ),
                        ),
                        title: Text(
                          topic.title,
                          style: const TextStyle(fontWeight: FontWeight.w700),
                        ),
                        subtitle: Text(
                          topic.subtitle,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                        ),
                        trailing: IconButton(
                          tooltip: 'Remove bookmark',
                          icon: const Icon(
                            Icons.bookmark_remove_outlined,
                            color: AppColors.danger,
                          ),
                          onPressed: () =>
                              appState.toggleTopicBookmarked(topic.id),
                        ),
                        onTap: () => Navigator.of(context).push(
                          MaterialPageRoute<void>(
                            builder: (_) => TopicDetailScreen(
                              topic: topic,
                              appState: appState,
                            ),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: AppConstants.spacingXs),
                  ],
                const SizedBox(height: AppConstants.spacingLg),
                const SectionHeader(title: 'Browse Topics to Bookmark'),
                for (final topic in available) ...[
                  Card(
                    clipBehavior: Clip.antiAlias,
                    child: ListTile(
                      title: Text(
                        topic.title,
                        style: const TextStyle(fontWeight: FontWeight.w700),
                      ),
                      subtitle: Text(
                        topic.subtitle,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                      trailing: IconButton(
                        tooltip: 'Save bookmark',
                        icon: const Icon(
                          Icons.bookmark_add_outlined,
                          color: AppColors.teal,
                        ),
                        onPressed: () =>
                            appState.toggleTopicBookmarked(topic.id),
                      ),
                      onTap: () => Navigator.of(context).push(
                        MaterialPageRoute<void>(
                          builder: (_) => TopicDetailScreen(
                            topic: topic,
                            appState: appState,
                          ),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: AppConstants.spacingXs),
                ],
              ],
            ),
          );
        },
      ),
    );
  }
}
