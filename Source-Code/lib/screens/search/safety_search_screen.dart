import 'package:material_ui/material_ui.dart';

import '../../core/constants/app_constants.dart';
import '../../models/emergency_scenario.dart';
import '../../models/emergency_step.dart';
import '../../models/gas_safety_quiz.dart';
import '../../models/gas_type_info.dart';
import '../../models/prevention_tip.dart';
import '../../models/safety_topic.dart';
import '../../models/warning_sign.dart';
import '../../routes/app_routes.dart';
import '../../theme/app_colors.dart';
import '../../widgets/empty_state_card.dart';
import '../../widgets/section_header.dart';

/// Filter categories for unified safety search results.
enum SearchResultType {
  topic('Topics'),
  emergency('Emergency'),
  prevention('Prevention'),
  warningSign('Warning Signs'),
  gasType('Gas Types'),
  quiz('Quizzes'),
  scenario('Scenarios');

  const SearchResultType(this.label);

  final String label;
}

class _SearchEntry {
  const _SearchEntry({
    required this.title,
    required this.subtitle,
    required this.type,
    required this.route,
    required this.keywords,
  });

  final String title;
  final String subtitle;
  final SearchResultType type;
  final String route;
  final String keywords;

  bool matches(String query) {
    final normalized = query.trim().toLowerCase();
    if (normalized.isEmpty) return true;
    return title.toLowerCase().contains(normalized) ||
        subtitle.toLowerCase().contains(normalized) ||
        keywords.toLowerCase().contains(normalized);
  }
}

/// Searches across GasGuard safety topics, guides, tips, quizzes, and scenarios.
class SafetySearchScreen extends StatefulWidget {
  const SafetySearchScreen({super.key});

  @override
  State<SafetySearchScreen> createState() => _SafetySearchScreenState();
}

class _SafetySearchScreenState extends State<SafetySearchScreen> {
  final TextEditingController _controller = TextEditingController();
  SearchResultType? _selectedType;
  String _query = '';

  late final List<_SearchEntry> _allEntries = _buildIndex();

  List<_SearchEntry> _buildIndex() => [
        for (final topic in kSafetyTopics)
          _SearchEntry(
            title: topic.title,
            subtitle: topic.subtitle,
            type: SearchResultType.topic,
            route: AppRoutes.home,
            keywords: '${topic.category.name} ${topic.keyTakeaway}',
          ),
        for (final step in kEmergencySteps)
          _SearchEntry(
            title: step.title,
            subtitle: step.shortAction,
            type: SearchResultType.emergency,
            route: AppRoutes.emergencyGuide,
            keywords: step.detail,
          ),
        for (final tip in kPreventionTips)
          _SearchEntry(
            title: tip.title,
            subtitle: tip.description,
            type: SearchResultType.prevention,
            route: AppRoutes.preventionGuide,
            keywords: tip.category.label,
          ),
        for (final sign in kGasWarningSigns)
          _SearchEntry(
            title: sign.title,
            subtitle: sign.explanation,
            type: SearchResultType.warningSign,
            route: AppRoutes.warningSigns,
            keywords: sign.whatToDo,
          ),
        for (final gas in kGasTypeGuides)
          _SearchEntry(
            title: '${gas.code} — ${gas.name}',
            subtitle: gas.composition,
            type: SearchResultType.gasType,
            route: AppRoutes.gasTypes,
            keywords: '${gas.odor} ${gas.emergencyAction}',
          ),
        for (final quiz in kGasSafetyQuizzes)
          _SearchEntry(
            title: quiz.title,
            subtitle: quiz.description,
            type: SearchResultType.quiz,
            route: AppRoutes.home,
            keywords: '${quiz.category.label} ${quiz.difficulty}',
          ),
        for (final scenario in kEmergencyScenarios)
          _SearchEntry(
            title: scenario.title,
            subtitle: scenario.situation,
            type: SearchResultType.scenario,
            route: AppRoutes.scenarioLearning,
            keywords: '${scenario.setting} ${scenario.difficulty}',
          ),
      ];

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  IconData _iconForType(SearchResultType type) => switch (type) {
        SearchResultType.topic => Icons.menu_book_outlined,
        SearchResultType.emergency => Icons.emergency_outlined,
        SearchResultType.prevention => Icons.verified_user_outlined,
        SearchResultType.warningSign => Icons.visibility_outlined,
        SearchResultType.gasType => Icons.local_gas_station_outlined,
        SearchResultType.quiz => Icons.quiz_outlined,
        SearchResultType.scenario => Icons.theater_comedy_outlined,
      };

  Color _colorForType(SearchResultType type) => switch (type) {
        SearchResultType.topic => AppColors.teal,
        SearchResultType.emergency => AppColors.danger,
        SearchResultType.prevention => AppColors.teal,
        SearchResultType.warningSign => AppColors.orange,
        SearchResultType.gasType => AppColors.info,
        SearchResultType.quiz => AppColors.orange,
        SearchResultType.scenario => AppColors.navy,
      };

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final results = _allEntries.where((entry) {
      final matchesType = _selectedType == null || entry.type == _selectedType;
      return matchesType && entry.matches(_query);
    }).toList();

    return Scaffold(
      appBar: AppBar(title: const Text('Search Safety')),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(AppConstants.spacingMd),
          children: [
            TextField(
              controller: _controller,
              textInputAction: TextInputAction.search,
              onChanged: (value) => setState(() => _query = value),
              decoration: InputDecoration(
                hintText: 'Search leaks, hoses, CO, helplines...',
                prefixIcon: const Icon(Icons.search),
                suffixIcon: _query.isNotEmpty
                    ? IconButton(
                        tooltip: 'Clear search',
                        icon: const Icon(Icons.clear),
                        onPressed: () {
                          _controller.clear();
                          setState(() => _query = '');
                        },
                      )
                    : null,
              ),
            ),
            const SizedBox(height: AppConstants.spacingSm),
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: [
                  Padding(
                    padding: const EdgeInsets.only(right: AppConstants.spacingSm),
                    child: ChoiceChip(
                      label: const Text('All'),
                      selected: _selectedType == null,
                      onSelected: (_) => setState(() => _selectedType = null),
                    ),
                  ),
                  ...SearchResultType.values.map(
                    (type) => Padding(
                      padding:
                          const EdgeInsets.only(right: AppConstants.spacingSm),
                      child: ChoiceChip(
                        label: Text(type.label),
                        selected: _selectedType == type,
                        onSelected: (_) => setState(() => _selectedType = type),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: AppConstants.spacingMd),
            SectionHeader(
              title: _query.trim().isEmpty
                  ? 'All Safety Information'
                  : 'Search Results',
              trailing: Text(
                '${results.length} ${results.length == 1 ? 'result' : 'results'}',
                style: theme.textTheme.bodyMedium?.copyWith(fontSize: 13),
              ),
            ),
            if (results.isEmpty)
              const EmptyStateCard(
                icon: Icons.search_off_outlined,
                title: 'No Matching Safety Info',
                message:
                    'Try searching for terms like leak, odor, regulator, CO, or emergency.',
              )
            else
              for (final entry in results) ...[
                Card(
                  clipBehavior: Clip.antiAlias,
                  child: ListTile(
                    leading: CircleAvatar(
                      backgroundColor:
                          _colorForType(entry.type).withValues(alpha: 0.14),
                      child: Icon(
                        _iconForType(entry.type),
                        color: _colorForType(entry.type),
                        size: 20,
                      ),
                    ),
                    title: Text(
                      entry.title,
                      style: const TextStyle(fontWeight: FontWeight.w700),
                    ),
                    subtitle: Text(
                      entry.subtitle,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                    trailing: Text(
                      entry.type.label,
                      style: theme.textTheme.bodySmall?.copyWith(
                        fontWeight: FontWeight.w600,
                        color: _colorForType(entry.type),
                      ),
                    ),
                    onTap: () => Navigator.of(context).pushNamed(entry.route),
                  ),
                ),
                const SizedBox(height: AppConstants.spacingXs),
              ],
          ],
        ),
      ),
    );
  }
}
