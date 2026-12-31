import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/constants/app_constants.dart';
import '../../models/emergency_step.dart';
import '../../providers/app_state.dart';
import '../../routes/app_routes.dart';
import '../../theme/app_colors.dart';

/// Simplified, high-contrast, large-text emergency interface for rapid use.
class AccessibilityEmergencyScreen extends StatefulWidget {
  const AccessibilityEmergencyScreen({
    super.key,
    required this.appState,
  });

  final AppState appState;

  @override
  State<AccessibilityEmergencyScreen> createState() =>
      _AccessibilityEmergencyScreenState();
}

class _AccessibilityEmergencyScreenState
    extends State<AccessibilityEmergencyScreen> {
  int _selectedView = 0;

  static const List<(String, String, IconData, Color)> _bigSteps = [
    (
      '1. TURN OFF GAS',
      'Close the cylinder knob or main gas valve right away.',
      Icons.power_settings_new_rounded,
      AppColors.danger,
    ),
    (
      '2. OPEN WINDOWS',
      'Open doors and windows wide for fresh air.',
      Icons.air_rounded,
      AppColors.teal,
    ),
    (
      '3. NO SWITCHES',
      'Do NOT touch light switches, fans, matches, or phones inside.',
      Icons.no_flash_rounded,
      AppColors.orange,
    ),
    (
      '4. GO OUTSIDE',
      'Walk everyone calmly outside before calling for help.',
      Icons.directions_run_rounded,
      AppColors.navy,
    ),
  ];

  Future<void> _copyNumber(String label, String number) async {
    await Clipboard.setData(ClipboardData(text: number));
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          'Copied $label: $number',
          style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
        ),
      ),
    );
  }

  void _exitMode() {
    widget.appState.setAccessibilityMode(false);
    Navigator.of(context).maybePop();
  }

  @override
  Widget build(BuildContext context) {
    final personalContact =
        widget.appState.userProfile.emergencyContact.trim();

    return Scaffold(
      backgroundColor: AppColors.white,
      appBar: AppBar(
        backgroundColor: AppColors.navy,
        foregroundColor: AppColors.white,
        toolbarHeight: 68,
        title: const Text(
          'SIMPLE EMERGENCY MODE',
          style: TextStyle(
            fontSize: 19,
            fontWeight: FontWeight.w800,
            letterSpacing: 0.4,
            color: AppColors.white,
          ),
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 8),
            child: TextButton.icon(
              onPressed: _exitMode,
              icon: const Icon(Icons.close, color: AppColors.white),
              label: const Text(
                'EXIT',
                style: TextStyle(
                  color: AppColors.white,
                  fontSize: 15,
                  fontWeight: FontWeight.w800,
                ),
              ),
            ),
          ),
        ],
      ),
      body: SafeArea(
        child: Column(
          children: [
            Container(
              color: AppColors.navyDark,
              padding: const EdgeInsets.all(12),
              child: Row(
                children: [
                  Expanded(
                    child: SizedBox(
                      height: 58,
                      child: FilledButton.icon(
                        onPressed: () => setState(() => _selectedView = 0),
                        icon: const Icon(Icons.list_alt_rounded, size: 24),
                        label: const Text(
                          'STEPS',
                          style: TextStyle(
                            fontSize: 17,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                        style: FilledButton.styleFrom(
                          backgroundColor: _selectedView == 0
                              ? AppColors.orange
                              : AppColors.navyLight,
                          foregroundColor: AppColors.white,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: SizedBox(
                      height: 58,
                      child: FilledButton.icon(
                        onPressed: () => setState(() => _selectedView = 1),
                        icon: const Icon(Icons.phone_rounded, size: 24),
                        label: const Text(
                          'CALL HELP',
                          style: TextStyle(
                            fontSize: 17,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                        style: FilledButton.styleFrom(
                          backgroundColor: _selectedView == 1
                              ? AppColors.danger
                              : AppColors.navyLight,
                          foregroundColor: AppColors.white,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            Expanded(
              child: _selectedView == 0
                  ? ListView(
                      padding: const EdgeInsets.all(AppConstants.spacingMd),
                      children: [
                        Container(
                          padding: const EdgeInsets.all(AppConstants.spacingMd),
                          decoration: BoxDecoration(
                            color: const Color(0xFFFEECEC),
                            borderRadius: BorderRadius.circular(16),
                            border: Border.all(
                              color: AppColors.danger,
                              width: 2.5,
                            ),
                          ),
                          child: const Text(
                            'SMELL GAS? STAY CALM AND DO THESE 4 STEPS:',
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              fontSize: 19,
                              fontWeight: FontWeight.w900,
                              color: Color(0xFF7F1D1D),
                              height: 1.3,
                            ),
                          ),
                        ),
                        const SizedBox(height: AppConstants.spacingMd),
                        for (final (title, detail, icon, color) in _bigSteps)
                          Padding(
                            padding: const EdgeInsets.only(bottom: 14),
                            child: Container(
                              padding: const EdgeInsets.all(18),
                              decoration: BoxDecoration(
                                color: AppColors.white,
                                borderRadius: BorderRadius.circular(18),
                                border: Border.all(color: color, width: 2.5),
                              ),
                              child: Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  CircleAvatar(
                                    radius: 28,
                                    backgroundColor: color,
                                    child: Icon(
                                      icon,
                                      size: 30,
                                      color: AppColors.white,
                                    ),
                                  ),
                                  const SizedBox(width: 14),
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          title,
                                          style: TextStyle(
                                            fontSize: 21,
                                            fontWeight: FontWeight.w900,
                                            color: color,
                                          ),
                                        ),
                                        const SizedBox(height: 5),
                                        Text(
                                          detail,
                                          style: const TextStyle(
                                            fontSize: 17,
                                            fontWeight: FontWeight.w600,
                                            color: AppColors.navy,
                                            height: 1.35,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        SizedBox(
                          height: 60,
                          child: FilledButton.icon(
                            onPressed: () =>
                                setState(() => _selectedView = 1),
                            icon: const Icon(Icons.phone_in_talk, size: 26),
                            label: const Text(
                              'SHOW EMERGENCY NUMBERS',
                              style: TextStyle(
                                fontSize: 17,
                                fontWeight: FontWeight.w800,
                              ),
                            ),
                            style: FilledButton.styleFrom(
                              backgroundColor: AppColors.danger,
                            ),
                          ),
                        ),
                      ],
                    )
                  : ListView(
                      padding: const EdgeInsets.all(AppConstants.spacingMd),
                      children: [
                        Container(
                          padding: const EdgeInsets.all(AppConstants.spacingMd),
                          decoration: BoxDecoration(
                            color: AppColors.tealSoft,
                            borderRadius: BorderRadius.circular(16),
                            border: Border.all(
                              color: AppColors.teal,
                              width: 2.5,
                            ),
                          ),
                          child: const Text(
                            'GO OUTSIDE FIRST — THEN TAP A NUMBER TO COPY',
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.w900,
                              color: AppColors.navy,
                            ),
                          ),
                        ),
                        const SizedBox(height: AppConstants.spacingMd),
                        if (personalContact.isNotEmpty)
                          Padding(
                            padding: const EdgeInsets.only(bottom: 14),
                            child: _BigNumberButton(
                              label: 'MY EMERGENCY CONTACT',
                              number: personalContact,
                              color: AppColors.teal,
                              onTap: () => _copyNumber(
                                'My Emergency Contact',
                                personalContact,
                              ),
                            ),
                          ),
                        for (final line in kEmergencyHelplines)
                          Padding(
                            padding: const EdgeInsets.only(bottom: 14),
                            child: _BigNumberButton(
                              label: line.label.toUpperCase(),
                              number: line.number,
                              color: line.number == '1906'
                                  ? AppColors.danger
                                  : AppColors.navy,
                              onTap: () => _copyNumber(line.label, line.number),
                            ),
                          ),
                        const SizedBox(height: 6),
                        SizedBox(
                          height: 58,
                          child: OutlinedButton.icon(
                            onPressed: () => Navigator.of(context)
                                .pushNamed(AppRoutes.emergencyContacts),
                            icon: const Icon(Icons.contacts_outlined, size: 24),
                            label: const Text(
                              'FULL CONTACT DIRECTORY',
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w800,
                              ),
                            ),
                            style: OutlinedButton.styleFrom(
                              foregroundColor: AppColors.navy,
                              side: const BorderSide(
                                color: AppColors.navy,
                                width: 2,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
            ),
          ],
        ),
      ),
    );
  }
}

class _BigNumberButton extends StatelessWidget {
  const _BigNumberButton({
    required this.label,
    required this.number,
    required this.color,
    required this.onTap,
  });

  final String label;
  final String number;
  final Color color;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppColors.white,
      borderRadius: BorderRadius.circular(18),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(18),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 18),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(18),
            border: Border.all(color: color, width: 2.5),
          ),
          child: Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      label,
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w800,
                        color: color,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      number,
                      style: const TextStyle(
                        fontSize: 30,
                        fontWeight: FontWeight.w900,
                        color: AppColors.navy,
                        height: 1.05,
                      ),
                    ),
                  ],
                ),
              ),
              CircleAvatar(
                radius: 26,
                backgroundColor: color,
                child: const Icon(Icons.copy, color: AppColors.white, size: 24),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
