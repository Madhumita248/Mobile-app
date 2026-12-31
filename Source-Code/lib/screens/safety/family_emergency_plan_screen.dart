import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/constants/app_constants.dart';
import '../../models/emergency_contact.dart';
import '../../providers/app_state.dart';
import '../../theme/app_colors.dart';
import '../../widgets/empty_state_card.dart';
import '../../widgets/section_header.dart';

class FamilyEmergencyPlanScreen extends StatefulWidget {
  const FamilyEmergencyPlanScreen({super.key, required this.appState});

  final AppState appState;

  @override
  State<FamilyEmergencyPlanScreen> createState() =>
      _FamilyEmergencyPlanScreenState();
}

class _FamilyEmergencyPlanScreenState extends State<FamilyEmergencyPlanScreen> {
  final _meetingController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _meetingController.text = widget.appState.familyMeetingLocation;
  }

  @override
  void dispose() {
    _meetingController.dispose();
    super.dispose();
  }

  Future<void> _showAddContactDialog() async {
    final contact = await showDialog<EmergencyContact>(
      context: context,
      builder: (_) => const _FamilyContactDialog(),
    );
    if (contact == null || !mounted) return;
    widget.appState.addFamilyEmergencyContact(contact);
    ScaffoldMessenger.of(context)
        .showSnackBar(SnackBar(content: Text('Saved ${contact.name}.')));
  }

  void _saveMeetingLocation() {
    if (_meetingController.text.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Enter a family meeting location.')),
      );
      return;
    }
    widget.appState.updateFamilyMeetingLocation(_meetingController.text);
    FocusScope.of(context).unfocus();
    ScaffoldMessenger.of(context)
        .showSnackBar(const SnackBar(content: Text('Meeting location saved.')));
  }

  Future<void> _copyNumber(EmergencyContact contact) async {
    await Clipboard.setData(ClipboardData(text: contact.number));
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Copied ${contact.name}: ${contact.number}')),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return Scaffold(
      appBar: AppBar(title: const Text('Family Emergency Plan')),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _showAddContactDialog,
        icon: const Icon(Icons.person_add_outlined),
        label: const Text('Add Contact'),
      ),
      body: ListenableBuilder(
        listenable: widget.appState,
        builder: (context, _) {
          final contacts = widget.appState.familyEmergencyContacts;
          final meetingLocation = widget.appState.familyMeetingLocation;
          if (_meetingController.text != meetingLocation &&
              !_meetingController.selection.isValid) {
            _meetingController.text = meetingLocation;
          }

          return SafeArea(
            child: ListView(
              padding: const EdgeInsets.fromLTRB(
                AppConstants.spacingMd,
                AppConstants.spacingMd,
                AppConstants.spacingMd,
                96,
              ),
              children: [
                Card(
                  color: isDark ? AppColors.navyLight : AppColors.navy,
                  child: const Padding(
                    padding: EdgeInsets.all(AppConstants.spacingLg),
                    child: Row(
                      children: [
                        CircleAvatar(
                          radius: 24,
                          backgroundColor: AppColors.danger,
                          child: Icon(
                            Icons.groups_outlined,
                            color: AppColors.white,
                          ),
                        ),
                        SizedBox(width: AppConstants.spacingMd),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Family Emergency Plan',
                                style: TextStyle(
                                  color: AppColors.white,
                                  fontSize: 19,
                                  fontWeight: FontWeight.w800,
                                ),
                              ),
                              SizedBox(height: 4),
                              Text(
                                'Keep your household connected and know where to reunite.',
                                style: TextStyle(
                                  color: AppColors.textSecondaryDark,
                                  fontSize: 13,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: AppConstants.spacingLg),
                const SectionHeader(title: 'Family Meeting Location'),
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(AppConstants.spacingMd),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        TextField(
                          controller: _meetingController,
                          maxLines: 2,
                          textInputAction: TextInputAction.done,
                          onSubmitted: (_) => _saveMeetingLocation(),
                          decoration: const InputDecoration(
                            labelText: 'Meeting location',
                            hintText: 'e.g., Central park gate, 3rd Cross Road',
                            prefixIcon: Icon(Icons.location_on_outlined),
                          ),
                        ),
                        const SizedBox(height: AppConstants.spacingSm),
                        FilledButton.icon(
                          onPressed: _saveMeetingLocation,
                          icon: const Icon(Icons.save_outlined),
                          label: const Text('Save Meeting Location'),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: AppConstants.spacingLg),
                SectionHeader(
                  title: 'Emergency Family Contacts',
                  trailing: Text(
                    '${contacts.length}',
                    style: theme.textTheme.bodyMedium,
                  ),
                ),
                if (contacts.isEmpty)
                  EmptyStateCard(
                    icon: Icons.contact_phone_outlined,
                    title: 'No Family Contacts',
                    message: 'Add family, neighbor, caregiver, or nearby support contacts.',
                    action: OutlinedButton.icon(
                      onPressed: _showAddContactDialog,
                      icon: const Icon(Icons.add),
                      label: const Text('Add Contact'),
                    ),
                  )
                else
                  ...contacts.map(
                    (contact) => Padding(
                      padding: const EdgeInsets.only(
                        bottom: AppConstants.spacingSm,
                      ),
                      child: Card(
                        child: ListTile(
                          leading: const CircleAvatar(
                            backgroundColor: AppColors.tealSoft,
                            child: Icon(
                              Icons.person_outline,
                              color: AppColors.teal,
                            ),
                          ),
                          title: Text(
                            contact.name,
                            style: const TextStyle(fontWeight: FontWeight.w700),
                          ),
                          subtitle: Text(
                            '${contact.number}\n${contact.description}',
                          ),
                          isThreeLine: true,
                          trailing: PopupMenuButton<String>(
                            tooltip: 'Contact actions',
                            onSelected: (value) {
                              if (value == 'copy') {
                                _copyNumber(contact);
                              } else if (value == 'delete') {
                                widget.appState.removeFamilyEmergencyContact(
                                  contact.id,
                                );
                              }
                            },
                            itemBuilder: (_) => const [
                              PopupMenuItem(
                                value: 'copy',
                                child: Text('Copy number'),
                              ),
                              PopupMenuItem(
                                value: 'delete',
                                child: Text('Remove'),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
              ],
            ),
          );
        },
      ),
    );
  }
}

class _FamilyContactDialog extends StatefulWidget {
  const _FamilyContactDialog();

  @override
  State<_FamilyContactDialog> createState() => _FamilyContactDialogState();
}

class _FamilyContactDialogState extends State<_FamilyContactDialog> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _numberController = TextEditingController();
  final _noteController = TextEditingController();

  @override
  void dispose() {
    _nameController.dispose();
    _numberController.dispose();
    _noteController.dispose();
    super.dispose();
  }

  void _save() {
    if (!(_formKey.currentState?.validate() ?? false)) return;
    final contact = EmergencyContact(
      id: 'family-${DateTime.now().microsecondsSinceEpoch}',
      name: _nameController.text.trim(),
      number: _numberController.text.trim(),
      description: _noteController.text.trim().isEmpty
          ? 'Family or local emergency contact.'
          : _noteController.text.trim(),
      category: ContactCategory.personal,
      availability: 'Family',
      isCustom: true,
    );
    Navigator.of(context).pop(contact);
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('Add Family Contact'),
      content: Form(
        key: _formKey,
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextFormField(
                controller: _nameController,
                textInputAction: TextInputAction.next,
                decoration: const InputDecoration(
                  labelText: 'Contact name',
                  hintText: 'e.g., Dad or Neighbour',
                ),
                validator: (value) => (value ?? '').trim().isEmpty
                    ? 'Enter a contact name.'
                    : null,
              ),
              const SizedBox(height: AppConstants.spacingSm),
              TextFormField(
                controller: _numberController,
                keyboardType: TextInputType.phone,
                textInputAction: TextInputAction.next,
                decoration: const InputDecoration(
                  labelText: 'Phone number',
                  hintText: 'e.g., 98765 43210',
                ),
                validator: (value) => (value ?? '').trim().length < 3
                    ? 'Enter a valid phone number.'
                    : null,
              ),
              const SizedBox(height: AppConstants.spacingSm),
              TextFormField(
                controller: _noteController,
                textInputAction: TextInputAction.done,
                onFieldSubmitted: (_) => _save(),
                decoration: const InputDecoration(
                  labelText: 'Relationship or note',
                  hintText: 'e.g., Lives nearby',
                ),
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
        FilledButton(onPressed: _save, child: const Text('Save')),
      ],
    );
  }
}
