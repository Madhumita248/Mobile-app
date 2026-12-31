import 'package:material_ui/material_ui.dart';

import '../../core/constants/app_constants.dart';
import '../../providers/app_state.dart';
import '../../routes/app_routes.dart';
import '../../theme/app_colors.dart';
import '../../utils/validators.dart';
import '../../widgets/section_header.dart';

/// Screen for viewing and editing basic user and household profile details.
class ProfileScreen extends StatefulWidget {
  const ProfileScreen({
    super.key,
    required this.appState,
    this.embedded = false,
  });

  final AppState appState;

  /// When true, omits the outer [Scaffold] and [AppBar] for use inside [MainShell].
  final bool embedded;

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _nameController;
  late final TextEditingController _emailController;
  late final TextEditingController _mobileController;
  late final TextEditingController _addressController;
  late final TextEditingController _emergencyController;

  late int _householdSize;
  bool _isEditing = false;

  @override
  void initState() {
    super.initState();
    final profile = widget.appState.userProfile;
    _nameController = TextEditingController(text: profile.name);
    _emailController = TextEditingController(text: profile.email);
    _mobileController = TextEditingController(text: profile.mobile);
    _addressController = TextEditingController(text: profile.address);
    _emergencyController = TextEditingController(text: profile.emergencyContact);
    _householdSize = profile.householdSize;
  }

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _mobileController.dispose();
    _addressController.dispose();
    _emergencyController.dispose();
    super.dispose();
  }

  void _syncFromState() {
    final profile = widget.appState.userProfile;
    _nameController.text = profile.name;
    _emailController.text = profile.email;
    _mobileController.text = profile.mobile;
    _addressController.text = profile.address;
    _emergencyController.text = profile.emergencyContact;
    _householdSize = profile.householdSize;
  }

  void _toggleEdit() {
    setState(() {
      if (_isEditing) {
        _syncFromState();
      }
      _isEditing = !_isEditing;
    });
  }

  void _saveProfile() {
    if (!(_formKey.currentState?.validate() ?? false)) return;

    final updated = widget.appState.userProfile.copyWith(
      name: _nameController.text.trim(),
      email: _emailController.text.trim(),
      mobile: _mobileController.text.trim(),
      address: _addressController.text.trim(),
      householdSize: _householdSize,
      emergencyContact: _emergencyController.text.trim(),
    );
    widget.appState.updateUserProfile(updated);

    setState(() => _isEditing = false);
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Profile updated.')),
    );
  }

  String? _validateOptionalMobile(String? value) {
    if ((value ?? '').trim().isEmpty) return null;
    return Validators.mobile(value);
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    final content = ListenableBuilder(
      listenable: widget.appState,
      builder: (context, _) {
        final profile = widget.appState.userProfile;
        final preferences = widget.appState.userPreferences;

        return SafeArea(
          top: !widget.embedded,
          bottom: !widget.embedded,
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(AppConstants.spacingMd),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(AppConstants.spacingLg),
                    child: Row(
                      children: [
                        CircleAvatar(
                          radius: 32,
                          backgroundColor: isDark ? AppColors.teal : AppColors.navy,
                          child: Text(
                            profile.initials,
                            style: const TextStyle(
                              fontSize: 22,
                              fontWeight: FontWeight.w800,
                              color: AppColors.white,
                            ),
                          ),
                        ),
                        const SizedBox(width: AppConstants.spacingMd),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                profile.name.isEmpty ? 'GasGuard Member' : profile.name,
                                style: theme.textTheme.titleLarge?.copyWith(
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                              const SizedBox(height: 2),
                              Text(
                                profile.email.isEmpty ? 'No email set' : profile.email,
                                style: theme.textTheme.bodyMedium,
                              ),
                              const SizedBox(height: AppConstants.spacingSm),
                              Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 10,
                                  vertical: 4,
                                ),
                                decoration: BoxDecoration(
                                  color: isDark
                                      ? AppColors.teal.withValues(alpha: 0.22)
                                      : AppColors.tealSoft,
                                  borderRadius: BorderRadius.circular(20),
                                ),
                                child: Text(
                                  'Household • ${profile.householdSize} ${profile.householdSize == 1 ? 'member' : 'members'}',
                                  style: TextStyle(
                                    fontSize: 12,
                                    fontWeight: FontWeight.w600,
                                    color: isDark ? AppColors.tealLight : AppColors.navy,
                                  ),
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
                  const SectionHeader(title: 'Gas Usage Preferences'),
                  Card(
                    child: ListTile(
                      leading: const Icon(Icons.tune_outlined),
                      title: Text(
                        preferences.summary,
                        style: const TextStyle(fontWeight: FontWeight.w600),
                      ),
                      subtitle: Text(
                        preferences.usesCylinders
                            ? '${preferences.formattedCylinderSize} cylinder • Alert at ${preferences.lowGasThresholdPercent}%'
                            : 'Alert at ${preferences.lowGasThresholdPercent}%',
                      ),
                      trailing: const Icon(Icons.chevron_right),
                      onTap: () =>
                          Navigator.of(context).pushNamed(AppRoutes.preferences),
                    ),
                  ),
                  const SizedBox(height: AppConstants.spacingLg),
                  const SectionHeader(title: 'Personal Information'),
                  if (!_isEditing) ...[
                    Card(
                      child: Column(
                        children: [
                          _ProfileInfoTile(
                            icon: Icons.person_outline,
                            label: 'Full Name',
                            value: profile.name.isEmpty ? 'Not set' : profile.name,
                          ),
                          const Divider(),
                          _ProfileInfoTile(
                            icon: Icons.email_outlined,
                            label: 'Email Address',
                            value: profile.email.isEmpty ? 'Not set' : profile.email,
                          ),
                          const Divider(),
                          _ProfileInfoTile(
                            icon: Icons.phone_outlined,
                            label: 'Mobile Number',
                            value: profile.mobile.isEmpty ? 'Not set' : profile.mobile,
                          ),
                          const Divider(),
                          _ProfileInfoTile(
                            icon: Icons.home_outlined,
                            label: 'Home Address',
                            value: profile.address.isEmpty ? 'Not set' : profile.address,
                          ),
                          const Divider(),
                          _ProfileInfoTile(
                            icon: Icons.groups_outlined,
                            label: 'Household Size',
                            value: '${profile.householdSize}',
                          ),
                          const Divider(),
                          _ProfileInfoTile(
                            icon: Icons.emergency_outlined,
                            label: 'Emergency Contact',
                            value: profile.emergencyContact.isEmpty
                                ? 'Not set'
                                : profile.emergencyContact,
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: AppConstants.spacingLg),
                    SizedBox(
                      height: 52,
                      child: FilledButton.icon(
                        onPressed: _toggleEdit,
                        icon: const Icon(Icons.edit_outlined),
                        label: const Text('Edit Profile'),
                      ),
                    ),
                  ] else
                    Form(
                      key: _formKey,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          Card(
                            child: Padding(
                              padding: const EdgeInsets.all(AppConstants.spacingMd),
                              child: Column(
                                children: [
                                  TextFormField(
                                    controller: _nameController,
                                    textInputAction: TextInputAction.next,
                                    textCapitalization: TextCapitalization.words,
                                    decoration: const InputDecoration(
                                      labelText: 'Full Name',
                                      prefixIcon: Icon(Icons.person_outline),
                                    ),
                                    validator: Validators.name,
                                  ),
                                  const SizedBox(height: AppConstants.spacingMd),
                                  TextFormField(
                                    controller: _emailController,
                                    keyboardType: TextInputType.emailAddress,
                                    textInputAction: TextInputAction.next,
                                    decoration: const InputDecoration(
                                      labelText: 'Email Address',
                                      prefixIcon: Icon(Icons.email_outlined),
                                    ),
                                    validator: Validators.email,
                                  ),
                                  const SizedBox(height: AppConstants.spacingMd),
                                  TextFormField(
                                    controller: _mobileController,
                                    keyboardType: TextInputType.phone,
                                    textInputAction: TextInputAction.next,
                                    decoration: const InputDecoration(
                                      labelText: 'Mobile Number',
                                      hintText: '+91 98765 43210',
                                      prefixIcon: Icon(Icons.phone_outlined),
                                    ),
                                    validator: _validateOptionalMobile,
                                  ),
                                  const SizedBox(height: AppConstants.spacingMd),
                                  TextFormField(
                                    controller: _addressController,
                                    maxLines: 2,
                                    textInputAction: TextInputAction.next,
                                    decoration: const InputDecoration(
                                      labelText: 'Home Address',
                                      hintText: 'Street, city, postal code',
                                      prefixIcon: Icon(Icons.home_outlined),
                                    ),
                                  ),
                                  const SizedBox(height: AppConstants.spacingMd),
                                  DropdownButtonFormField<int>(
                                    initialValue: _householdSize,
                                    decoration: const InputDecoration(
                                      labelText: 'Household Size',
                                      prefixIcon: Icon(Icons.groups_outlined),
                                    ),
                                    items: List.generate(
                                      12,
                                      (index) {
                                        final count = index + 1;
                                        return DropdownMenuItem(
                                          value: count,
                                          child: Text(
                                            '$count ${count == 1 ? 'member' : 'members'}',
                                          ),
                                        );
                                      },
                                    ),
                                    onChanged: (value) {
                                      if (value != null) {
                                        setState(() => _householdSize = value);
                                      }
                                    },
                                  ),
                                  const SizedBox(height: AppConstants.spacingMd),
                                  TextFormField(
                                    controller: _emergencyController,
                                    keyboardType: TextInputType.phone,
                                    textInputAction: TextInputAction.done,
                                    onFieldSubmitted: (_) => _saveProfile(),
                                    decoration: const InputDecoration(
                                      labelText: 'Emergency Contact',
                                      hintText: 'Optional contact number',
                                      prefixIcon: Icon(Icons.emergency_outlined),
                                    ),
                                    validator: _validateOptionalMobile,
                                  ),
                                ],
                              ),
                            ),
                          ),
                          const SizedBox(height: AppConstants.spacingLg),
                          Row(
                            children: [
                              Expanded(
                                child: SizedBox(
                                  height: 52,
                                  child: OutlinedButton(
                                    onPressed: _toggleEdit,
                                    child: const Text('Cancel'),
                                  ),
                                ),
                              ),
                              const SizedBox(width: AppConstants.spacingMd),
                              Expanded(
                                child: SizedBox(
                                  height: 52,
                                  child: FilledButton(
                                    onPressed: _saveProfile,
                                    child: const Text('Save Changes'),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
              ],
            ),
          ),
        );
      },
    );

    if (widget.embedded) return content;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Profile'),
        actions: [
          IconButton(
            tooltip: _isEditing ? 'Cancel editing' : 'Edit profile',
            icon: Icon(_isEditing ? Icons.close : Icons.edit_outlined),
            onPressed: _toggleEdit,
          ),
        ],
      ),
      body: content,
    );
  }
}

class _ProfileInfoTile extends StatelessWidget {
  const _ProfileInfoTile({
    required this.icon,
    required this.label,
    required this.value,
  });

  final IconData icon;
  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return ListTile(
      leading: Icon(icon),
      title: Text(
        label,
        style: theme.textTheme.bodyMedium?.copyWith(fontSize: 12),
      ),
      subtitle: Text(
        value,
        style: theme.textTheme.bodyLarge?.copyWith(fontWeight: FontWeight.w600),
      ),
    );
  }
}
