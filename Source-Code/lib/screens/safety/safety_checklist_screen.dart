import 'package:material_ui/material_ui.dart';

import '../../core/constants/app_constants.dart';
import '../../models/safety_checklist_item.dart';
import '../../providers/app_state.dart';
import '../../theme/app_colors.dart';
import '../../widgets/section_header.dart';

/// Interactive room-by-room household gas safety inspection checklist.
class SafetyChecklistScreen extends StatefulWidget {
  const SafetyChecklistScreen({
    super.key,
    required this.appState,
  });

  final AppState appState;

  @override
  State<SafetyChecklistScreen> createState() => _SafetyChecklistScreenState();
}

class _SafetyChecklistScreenState extends State<SafetyChecklistScreen> {
  ChecklistRoom? _selectedRoom;

  Color _roomColor(ChecklistRoom room) => switch (room) {
        ChecklistRoom.kitchen => AppColors.orange,
        ChecklistRoom.cylinderArea => AppColors.teal,
        ChecklistRoom.ventilation => AppColors.info,
        ChecklistRoom.emergency => AppColors.danger,
      };

  String _formatDate(DateTime date) {
    const months = [
      'Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun',
      'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec',
    ];
    return '${date.day} ${months[date.month - 1]} ${date.year}';
  }

  String _statusLabel(double ratio) {
    if (ratio >= 1.0) return 'Audit Complete';
    if (ratio >= 0.65) return 'Almost Ready';
    return 'Needs Review';
  }

  Future<void> _showAddItemDialog() async {
    final item = await showDialog<SafetyChecklistItem>(
      context: context,
      builder: (_) => _AddChecklistItemDialog(
        initialRoom: _selectedRoom ?? ChecklistRoom.kitchen,
      ),
    );
    if (item == null || !mounted) return;
    widget.appState.addCustomChecklistItem(item);
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Added "${item.title}".')),
    );
  }

  void _completeAudit() {
    widget.appState.markHouseholdChecklistComplete();
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Household safety audit saved.')),
    );
  }

  void _resetChecklist() {
    widget.appState.resetHouseholdChecklist();
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Safety checklist reset.')),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Safety Checklist'),
        actions: [
          IconButton(
            tooltip: 'Add checklist item',
            icon: const Icon(Icons.add_task_outlined),
            onPressed: _showAddItemDialog,
          ),
          IconButton(
            tooltip: 'Reset checklist',
            icon: const Icon(Icons.restart_alt),
            onPressed: _resetChecklist,
          ),
        ],
      ),
      body: ListenableBuilder(
        listenable: widget.appState,
        builder: (context, _) {
          final allItems = widget.appState.householdChecklistItems;
          final visibleItems = _selectedRoom == null
              ? allItems
              : allItems.where((item) => item.room == _selectedRoom).toList();
          final checkedCount = widget.appState.checkedHouseholdItemIds.length;
          final totalCount = allItems.length;
          final ratio = totalCount == 0 ? 0.0 : checkedCount / totalCount;
          final percent = (ratio * 100).round();
          final lastAudit = widget.appState.lastChecklistCompletedAt;

          return SafeArea(
            child: ListView(
              padding: const EdgeInsets.all(AppConstants.spacingMd),
              children: [
                Card(
                  color: isDark ? AppColors.navyLight : AppColors.navy,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(AppConstants.radiusLg),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(AppConstants.spacingLg),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  const Text(
                                    'Household Safety Audit',
                                    style: TextStyle(
                                      color: AppColors.white,
                                      fontSize: 19,
                                      fontWeight: FontWeight.w800,
                                    ),
                                  ),
                                  const SizedBox(height: 3),
                                  Text(
                                    _statusLabel(ratio),
                                    style: TextStyle(
                                      color: ratio >= 1.0
                                          ? AppColors.tealLight
                                          : AppColors.orangeLight,
                                      fontSize: 13,
                                      fontWeight: FontWeight.w700,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 12,
                                vertical: 8,
                              ),
                              decoration: BoxDecoration(
                                color: AppColors.white.withValues(alpha: 0.14),
                                borderRadius: BorderRadius.circular(14),
                              ),
                              child: Text(
                                '$percent%',
                                style: const TextStyle(
                                  color: AppColors.white,
                                  fontSize: 22,
                                  fontWeight: FontWeight.w800,
                                ),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: AppConstants.spacingMd),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              '$checkedCount of $totalCount checked',
                              style: const TextStyle(
                                color: AppColors.tealLight,
                                fontSize: 12.5,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                            if (lastAudit != null)
                              Text(
                                'Last saved: ${_formatDate(lastAudit)}',
                                style: const TextStyle(
                                  color: AppColors.textSecondaryDark,
                                  fontSize: 11.5,
                                ),
                              ),
                          ],
                        ),
                        const SizedBox(height: 6),
                        ClipRRect(
                          borderRadius:
                              BorderRadius.circular(AppConstants.radiusSm),
                          child: LinearProgressIndicator(
                            value: ratio,
                            minHeight: 7,
                            backgroundColor:
                                AppColors.white.withValues(alpha: 0.16),
                            valueColor: AlwaysStoppedAnimation<Color>(
                              ratio >= 1.0 ? AppColors.tealLight : AppColors.orange,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: AppConstants.spacingMd),
                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    children: [
                      Padding(
                        padding:
                            const EdgeInsets.only(right: AppConstants.spacingSm),
                        child: ChoiceChip(
                          label: const Text('All'),
                          selected: _selectedRoom == null,
                          onSelected: (_) =>
                              setState(() => _selectedRoom = null),
                        ),
                      ),
                      ...ChecklistRoom.values.map(
                        (room) => Padding(
                          padding: const EdgeInsets.only(
                            right: AppConstants.spacingSm,
                          ),
                          child: ChoiceChip(
                            label: Text(room.label),
                            selected: _selectedRoom == room,
                            onSelected: (_) =>
                                setState(() => _selectedRoom = room),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: AppConstants.spacingMd),
                SectionHeader(
                  title: _selectedRoom?.label ?? 'Inspection Items',
                  trailing: Text(
                    '${visibleItems.length} ${visibleItems.length == 1 ? 'item' : 'items'}',
                    style: theme.textTheme.bodyMedium?.copyWith(fontSize: 13),
                  ),
                ),
                ...visibleItems.map((item) {
                  final checked =
                      widget.appState.isHouseholdItemChecked(item.id);
                  final accent = _roomColor(item.room);

                  return Padding(
                    padding:
                        const EdgeInsets.only(bottom: AppConstants.spacingSm),
                    child: Card(
                      clipBehavior: Clip.antiAlias,
                      child: CheckboxListTile(
                        value: checked,
                        activeColor: AppColors.teal,
                        controlAffinity: ListTileControlAffinity.leading,
                        onChanged: (_) =>
                            widget.appState.toggleHouseholdItem(item.id),
                        title: Text(
                          item.title,
                          style: TextStyle(
                            fontWeight: FontWeight.w700,
                            fontSize: 14.5,
                            decoration:
                                checked ? TextDecoration.lineThrough : null,
                          ),
                        ),
                        subtitle: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            if (item.detail.isNotEmpty) ...[
                              const SizedBox(height: 3),
                              Text(
                                item.detail,
                                style: theme.textTheme.bodyMedium?.copyWith(
                                  fontSize: 12.5,
                                  height: 1.35,
                                ),
                              ),
                            ],
                            const SizedBox(height: 6),
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 8,
                                vertical: 2,
                              ),
                              decoration: BoxDecoration(
                                color: accent.withValues(alpha: 0.12),
                                borderRadius: BorderRadius.circular(10),
                              ),
                              child: Text(
                                item.isCustom
                                    ? '${item.room.label} • Custom'
                                    : item.room.label,
                                style: TextStyle(
                                  fontSize: 10.5,
                                  fontWeight: FontWeight.w700,
                                  color: accent,
                                ),
                              ),
                            ),
                          ],
                        ),
                        secondary: item.isCustom
                            ? IconButton(
                                tooltip: 'Delete item',
                                icon: const Icon(
                                  Icons.delete_outline,
                                  color: AppColors.danger,
                                ),
                                onPressed: () => widget.appState
                                    .removeCustomChecklistItem(item.id),
                              )
                            : null,
                      ),
                    ),
                  );
                }),
                const SizedBox(height: AppConstants.spacingMd),
                SizedBox(
                  height: 52,
                  child: FilledButton.icon(
                    onPressed: _completeAudit,
                    icon: const Icon(Icons.verified_outlined),
                    label: Text(
                      ratio >= 1.0
                          ? 'Save Completed Audit'
                          : 'Save Audit Progress ($percent%)',
                    ),
                  ),
                ),
                const SizedBox(height: AppConstants.spacingSm),
              ],
            ),
          );
        },
      ),
    );
  }
}

class _AddChecklistItemDialog extends StatefulWidget {
  const _AddChecklistItemDialog({required this.initialRoom});

  final ChecklistRoom initialRoom;

  @override
  State<_AddChecklistItemDialog> createState() =>
      _AddChecklistItemDialogState();
}

class _AddChecklistItemDialogState extends State<_AddChecklistItemDialog> {
  final _formKey = GlobalKey<FormState>();
  final _titleController = TextEditingController();
  final _detailController = TextEditingController();
  late ChecklistRoom _room;

  @override
  void initState() {
    super.initState();
    _room = widget.initialRoom;
  }

  @override
  void dispose() {
    _titleController.dispose();
    _detailController.dispose();
    super.dispose();
  }

  void _save() {
    if (!(_formKey.currentState?.validate() ?? false)) return;
    final item = SafetyChecklistItem(
      id: 'custom-check-${DateTime.now().microsecondsSinceEpoch}',
      title: _titleController.text.trim(),
      detail: _detailController.text.trim(),
      room: _room,
      isCustom: true,
    );
    Navigator.of(context).pop(item);
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('Add Checklist Item'),
      content: Form(
        key: _formKey,
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextFormField(
                controller: _titleController,
                textInputAction: TextInputAction.next,
                decoration: const InputDecoration(
                  labelText: 'Check Item',
                  hintText: 'e.g., Check balcony cylinder lock',
                ),
                validator: (value) => (value ?? '').trim().isEmpty
                    ? 'Enter an item title.'
                    : null,
              ),
              const SizedBox(height: AppConstants.spacingSm),
              TextFormField(
                controller: _detailController,
                textInputAction: TextInputAction.done,
                onFieldSubmitted: (_) => _save(),
                decoration: const InputDecoration(
                  labelText: 'Notes (Optional)',
                  hintText: 'What to inspect',
                ),
              ),
              const SizedBox(height: AppConstants.spacingSm),
              DropdownButtonFormField<ChecklistRoom>(
                initialValue: _room,
                decoration: const InputDecoration(labelText: 'Area'),
                items: ChecklistRoom.values
                    .map(
                      (room) => DropdownMenuItem(
                        value: room,
                        child: Text(room.label),
                      ),
                    )
                    .toList(),
                onChanged: (value) {
                  if (value != null) {
                    setState(() => _room = value);
                  }
                },
              ),
            ],
          ),
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: const Text('Cancel'),
        ),
        FilledButton(
          onPressed: _save,
          child: const Text('Add'),
        ),
      ],
    );
  }
}
