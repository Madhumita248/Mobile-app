import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/constants/app_constants.dart';
import '../../models/emergency_contact.dart';
import '../../providers/app_state.dart';
import '../../theme/app_colors.dart';
import '../../widgets/empty_state_card.dart';
import '../../widgets/section_header.dart';

/// Directory of verified emergency services, gas provider helplines, and local contacts.
class EmergencyContactsScreen extends StatefulWidget {
  const EmergencyContactsScreen({
    super.key,
    required this.appState,
  });

  final AppState appState;

  @override
  State<EmergencyContactsScreen> createState() =>
      _EmergencyContactsScreenState();
}

class _EmergencyContactsScreenState extends State<EmergencyContactsScreen> {
  final TextEditingController _searchController = TextEditingController();
  ContactCategory? _selectedCategory;
  String _query = '';

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  List<EmergencyContact> _allContacts() {
    final contacts = <EmergencyContact>[];
    final profileEmergency = widget.appState.userProfile.emergencyContact.trim();
    if (profileEmergency.isNotEmpty) {
      contacts.add(
        EmergencyContact(
          id: 'profile-emergency',
          name: 'My Emergency Contact',
          number: profileEmergency,
          description: 'Saved in your GasGuard profile.',
          category: ContactCategory.personal,
          availability: 'Personal',
        ),
      );
    }
    contacts.addAll(widget.appState.customEmergencyContacts);
    contacts.addAll(kVerifiedEmergencyContacts);
    return contacts;
  }

  List<EmergencyContact> _filteredContacts() {
    return _allContacts().where((contact) {
      final matchesCategory =
          _selectedCategory == null || contact.category == _selectedCategory;
      return matchesCategory && contact.matchesQuery(_query);
    }).toList();
  }

  IconData _categoryIcon(ContactCategory category) => switch (category) {
        ContactCategory.emergencyService => Icons.emergency_outlined,
        ContactCategory.gasProvider => Icons.propane_tank_outlined,
        ContactCategory.personal => Icons.person_outline,
      };

  Color _categoryColor(ContactCategory category) => switch (category) {
        ContactCategory.emergencyService => AppColors.danger,
        ContactCategory.gasProvider => AppColors.orange,
        ContactCategory.personal => AppColors.teal,
      };

  Future<void> _copyNumber(EmergencyContact contact) async {
    await Clipboard.setData(ClipboardData(text: contact.number));
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Copied ${contact.name}: ${contact.number}')),
    );
  }

  Future<void> _showAddContactDialog() async {
    final contact = await showDialog<EmergencyContact>(
      context: context,
      builder: (_) => const _AddContactDialog(),
    );
    if (contact == null || !mounted) return;
    widget.appState.addCustomEmergencyContact(contact);
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Saved ${contact.name}.')),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Emergency Contacts'),
        actions: [
          IconButton(
            tooltip: 'Add local contact',
            icon: const Icon(Icons.person_add_outlined),
            onPressed: _showAddContactDialog,
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _showAddContactDialog,
        icon: const Icon(Icons.add),
        label: const Text('Add Contact'),
      ),
      body: ListenableBuilder(
        listenable: widget.appState,
        builder: (context, _) {
          final contacts = _filteredContacts();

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
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(AppConstants.radiusLg),
                  ),
                  child: const Padding(
                    padding: EdgeInsets.all(AppConstants.spacingLg),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            CircleAvatar(
                              radius: 22,
                              backgroundColor: AppColors.danger,
                              child: Icon(
                                Icons.phone_in_talk_outlined,
                                color: AppColors.white,
                              ),
                            ),
                            SizedBox(width: AppConstants.spacingMd),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    'Verified Helplines',
                                    style: TextStyle(
                                      color: AppColors.white,
                                      fontSize: 19,
                                      fontWeight: FontWeight.w800,
                                    ),
                                  ),
                                  SizedBox(height: 2),
                                  Text(
                                    'Emergency services & major gas providers.',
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
                        SizedBox(height: AppConstants.spacingSm),
                        Text(
                          'Always step outside into fresh air before placing an emergency call. PNG users: add your city distributor helpline from your bill.',
                          style: TextStyle(
                            color: AppColors.tealLight,
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                            height: 1.4,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: AppConstants.spacingMd),
                TextField(
                  controller: _searchController,
                  onChanged: (value) => setState(() => _query = value),
                  decoration: InputDecoration(
                    hintText: 'Search service, provider, or number...',
                    prefixIcon: const Icon(Icons.search),
                    suffixIcon: _query.isEmpty
                        ? null
                        : IconButton(
                            tooltip: 'Clear search',
                            icon: const Icon(Icons.close),
                            onPressed: () {
                              _searchController.clear();
                              setState(() => _query = '');
                            },
                          ),
                  ),
                ),
                const SizedBox(height: AppConstants.spacingSm),
                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    children: [
                      Padding(
                        padding:
                            const EdgeInsets.only(right: AppConstants.spacingSm),
                        child: ChoiceChip(
                          label: const Text('All'),
                          selected: _selectedCategory == null,
                          onSelected: (_) =>
                              setState(() => _selectedCategory = null),
                        ),
                      ),
                      ...ContactCategory.values.map(
                        (category) => Padding(
                          padding: const EdgeInsets.only(
                            right: AppConstants.spacingSm,
                          ),
                          child: ChoiceChip(
                            label: Text(category.label),
                            selected: _selectedCategory == category,
                            onSelected: (_) =>
                                setState(() => _selectedCategory = category),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: AppConstants.spacingMd),
                SectionHeader(
                  title: 'Directory',
                  trailing: Text(
                    '${contacts.length} ${contacts.length == 1 ? 'contact' : 'contacts'}',
                    style: theme.textTheme.bodyMedium?.copyWith(fontSize: 13),
                  ),
                ),
                if (contacts.isEmpty)
                  EmptyStateCard(
                    icon: Icons.contact_phone_outlined,
                    title: 'No Matching Contacts',
                    message:
                        'Try a different search term or add your local gas provider contact.',
                    action: OutlinedButton(
                      onPressed: () {
                        _searchController.clear();
                        setState(() {
                          _query = '';
                          _selectedCategory = null;
                        });
                      },
                      child: const Text('Clear Filters'),
                    ),
                  )
                else
                  ...contacts.map((contact) {
                    final accent = _categoryColor(contact.category);

                    return Padding(
                      padding:
                          const EdgeInsets.only(bottom: AppConstants.spacingSm),
                      child: Card(
                        child: Padding(
                          padding: const EdgeInsets.all(AppConstants.spacingMd),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  CircleAvatar(
                                    radius: 21,
                                    backgroundColor:
                                        accent.withValues(alpha: 0.14),
                                    child: Icon(
                                      _categoryIcon(contact.category),
                                      color: accent,
                                      size: 21,
                                    ),
                                  ),
                                  const SizedBox(
                                    width: AppConstants.spacingSm,
                                  ),
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Row(
                                          children: [
                                            Expanded(
                                              child: Text(
                                                contact.name,
                                                style: theme
                                                    .textTheme.titleMedium
                                                    ?.copyWith(
                                                  fontWeight: FontWeight.w700,
                                                  fontSize: 15,
                                                ),
                                              ),
                                            ),
                                            if (contact.isVerified)
                                              const Tooltip(
                                                message: 'Verified number',
                                                child: Icon(
                                                  Icons.verified_outlined,
                                                  size: 18,
                                                  color: AppColors.teal,
                                                ),
                                              ),
                                          ],
                                        ),
                                        const SizedBox(height: 3),
                                        Wrap(
                                          spacing: 6,
                                          crossAxisAlignment:
                                              WrapCrossAlignment.center,
                                          children: [
                                            Container(
                                              padding:
                                                  const EdgeInsets.symmetric(
                                                horizontal: 8,
                                                vertical: 2,
                                              ),
                                              decoration: BoxDecoration(
                                                color: accent.withValues(
                                                  alpha: 0.12,
                                                ),
                                                borderRadius:
                                                    BorderRadius.circular(10),
                                              ),
                                              child: Text(
                                                contact.availability,
                                                style: TextStyle(
                                                  fontSize: 10.5,
                                                  fontWeight: FontWeight.w700,
                                                  color: accent,
                                                ),
                                              ),
                                            ),
                                            Text(
                                              contact.category.label,
                                              style: theme.textTheme.bodyMedium
                                                  ?.copyWith(fontSize: 11.5),
                                            ),
                                          ],
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: AppConstants.spacingSm),
                              Text(
                                contact.description,
                                style: theme.textTheme.bodyMedium?.copyWith(
                                  fontSize: 12.5,
                                  height: 1.35,
                                ),
                              ),
                              const SizedBox(height: AppConstants.spacingSm),
                              Row(
                                children: [
                                  Expanded(
                                    child: Text(
                                      contact.number,
                                      style: TextStyle(
                                        fontSize: 18,
                                        fontWeight: FontWeight.w800,
                                        color: isDark
                                            ? AppColors.tealLight
                                            : AppColors.navy,
                                      ),
                                    ),
                                  ),
                                  if (contact.isCustom)
                                    IconButton(
                                      tooltip: 'Delete contact',
                                      icon: const Icon(
                                        Icons.delete_outline,
                                        color: AppColors.danger,
                                      ),
                                      onPressed: () {
                                        widget.appState
                                            .removeCustomEmergencyContact(
                                          contact.id,
                                        );
                                      },
                                    ),
                                  OutlinedButton.icon(
                                    onPressed: () => _copyNumber(contact),
                                    icon: const Icon(Icons.copy, size: 16),
                                    label: const Text('Copy'),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ),
                    );
                  }),
              ],
            ),
          );
        },
      ),
    );
  }
}

class _AddContactDialog extends StatefulWidget {
  const _AddContactDialog();

  @override
  State<_AddContactDialog> createState() => _AddContactDialogState();
}

class _AddContactDialogState extends State<_AddContactDialog> {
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
      id: 'custom-${DateTime.now().microsecondsSinceEpoch}',
      name: _nameController.text.trim(),
      number: _numberController.text.trim(),
      description: _noteController.text.trim().isEmpty
          ? 'Saved local emergency or provider contact.'
          : _noteController.text.trim(),
      category: ContactCategory.personal,
      availability: 'Saved',
      isCustom: true,
    );
    Navigator.of(context).pop(contact);
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('Add Local Contact'),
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
                  labelText: 'Contact Name',
                  hintText: 'e.g., City PNG Helpline',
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
                  labelText: 'Phone Number',
                  hintText: 'e.g., 1800-XXX-XXXX',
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
                  labelText: 'Note (Optional)',
                  hintText: 'Distributor or local office',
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
        FilledButton(
          onPressed: _save,
          child: const Text('Save'),
        ),
      ],
    );
  }
}
