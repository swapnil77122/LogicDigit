import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../core/app_export.dart';
import './widgets/settings_action_item_widget.dart';
import './widgets/settings_section_widget.dart';
import './widgets/settings_selection_item_widget.dart';
import './widgets/settings_slider_item_widget.dart';
import './widgets/settings_status_item_widget.dart';
import './widgets/settings_toggle_item_widget.dart';

class Settings extends StatefulWidget {
  const Settings({Key? key}) : super(key: key);

  @override
  State<Settings> createState() => _SettingsState();
}

class _SettingsState extends State<Settings> with TickerProviderStateMixin {
  late TabController _tabController;

  // Audio Settings
  bool _soundEffectsEnabled = true;
  bool _musicEnabled = true;
  double _masterVolume = 0.8;
  double _effectsVolume = 0.7;
  double _musicVolume = 0.6;

  // Gameplay Settings
  String _hintFrequency = 'Normal';
  bool _timerVisible = true;
  String _difficulty = 'Medium';
  bool _autoSave = true;

  // Display Settings
  String _animationSpeed = 'Normal';
  String _colorTheme = 'Default';
  bool _reducedMotion = false;
  double _textSize = 1.0;

  // Account Settings
  bool _cloudSaveEnabled = false;
  bool _isOnline = false;

  // App Info
  final String _appVersion = '1.2.3';

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 1, vsync: this);
    _checkConnectivity();
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  Future<void> _checkConnectivity() async {
    final connectivityResult = await Connectivity().checkConnectivity();
    setState(() {
      _isOnline = connectivityResult != ConnectivityResult.none;
    });
  }

  void _showResetProgressDialog() {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text(
            'Reset Progress',
            style: AppTheme.lightTheme.textTheme.titleLarge?.copyWith(
              color: AppTheme.alertRed,
              fontWeight: FontWeight.w600,
            ),
          ),
          content: Text(
            'This will permanently delete all your game progress, achievements, and saved data. This action cannot be undone.',
            style: AppTheme.lightTheme.textTheme.bodyLarge,
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: Text(
                'Cancel',
                style: AppTheme.lightTheme.textTheme.labelLarge?.copyWith(
                  color: AppTheme.mutedPurple,
                ),
              ),
            ),
            ElevatedButton(
              onPressed: () {
                Navigator.of(context).pop();
                _showFinalConfirmationDialog();
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: AppTheme.alertRed,
                foregroundColor: AppTheme.warmWhite,
              ),
              child: Text(
                'Reset',
                style: AppTheme.lightTheme.textTheme.labelLarge?.copyWith(
                  color: AppTheme.warmWhite,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ],
        );
      },
    );
  }

  void _showFinalConfirmationDialog() {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text(
            'Final Confirmation',
            style: AppTheme.lightTheme.textTheme.titleLarge?.copyWith(
              color: AppTheme.alertRed,
              fontWeight: FontWeight.w600,
            ),
          ),
          content: Text(
            'Are you absolutely sure? Type "RESET" to confirm.',
            style: AppTheme.lightTheme.textTheme.bodyLarge,
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: Text(
                'Cancel',
                style: AppTheme.lightTheme.textTheme.labelLarge?.copyWith(
                  color: AppTheme.mutedPurple,
                ),
              ),
            ),
            ElevatedButton(
              onPressed: () {
                Navigator.of(context).pop();
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(
                      'Progress reset successfully',
                      style: AppTheme.lightTheme.textTheme.bodyMedium?.copyWith(
                        color: AppTheme.warmWhite,
                      ),
                    ),
                    backgroundColor: AppTheme.successGreen,
                    behavior: SnackBarBehavior.floating,
                  ),
                );
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: AppTheme.alertRed,
                foregroundColor: AppTheme.warmWhite,
              ),
              child: Text(
                'Confirm Reset',
                style: AppTheme.lightTheme.textTheme.labelLarge?.copyWith(
                  color: AppTheme.warmWhite,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ],
        );
      },
    );
  }

  void _showPrivacyPolicy() {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text(
            'Privacy Policy',
            style: AppTheme.lightTheme.textTheme.titleLarge,
          ),
          content: SingleChildScrollView(
            child: Text(
              'LogicDigits Privacy Policy\n\n'
              'We respect your privacy and are committed to protecting your personal data. '
              'This game operates offline and does not collect or transmit personal information. '
              'Game progress is stored locally on your device.\n\n'
              'For cloud save features, only game progress data is synchronized with your account. '
              'We do not share your data with third parties.\n\n'
              'Last updated: August 13, 2025',
              style: AppTheme.lightTheme.textTheme.bodyMedium,
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: Text(
                'Close',
                style: AppTheme.lightTheme.textTheme.labelLarge?.copyWith(
                  color: AppTheme.primaryBlue,
                ),
              ),
            ),
          ],
        );
      },
    );
  }

  void _showRateAppDialog() {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text(
            'Rate LogicDigits',
            style: AppTheme.lightTheme.textTheme.titleLarge,
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              CustomIconWidget(
                iconName: 'star',
                color: AppTheme.accentOrange,
                size: 48,
              ),
              SizedBox(height: 2.h),
              Text(
                'Enjoying LogicDigits? Please take a moment to rate us on the app store. Your feedback helps us improve!',
                style: AppTheme.lightTheme.textTheme.bodyMedium,
                textAlign: TextAlign.center,
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: Text(
                'Maybe Later',
                style: AppTheme.lightTheme.textTheme.labelLarge?.copyWith(
                  color: AppTheme.mutedPurple,
                ),
              ),
            ),
            ElevatedButton(
              onPressed: () {
                Navigator.of(context).pop();
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(
                      'Thank you for your feedback!',
                      style: AppTheme.lightTheme.textTheme.bodyMedium?.copyWith(
                        color: AppTheme.warmWhite,
                      ),
                    ),
                    backgroundColor: AppTheme.successGreen,
                    behavior: SnackBarBehavior.floating,
                  ),
                );
              },
              child: Text(
                'Rate Now',
                style: AppTheme.lightTheme.textTheme.labelLarge?.copyWith(
                  color: AppTheme.warmWhite,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.lightTheme.scaffoldBackgroundColor,
      appBar: AppBar(
        title: Text(
          'Settings',
          style: AppTheme.lightTheme.textTheme.titleLarge?.copyWith(
            fontWeight: FontWeight.w600,
          ),
        ),
        leading: IconButton(
          onPressed: () => Navigator.of(context).pop(),
          icon: CustomIconWidget(
            iconName: 'arrow_back',
            color: AppTheme.textCharcoal,
            size: 24,
          ),
        ),
        bottom: TabBar(
          controller: _tabController,
          tabs: const [
            Tab(text: 'Settings'),
          ],
        ),
      ),
      body: SafeArea(
        child: TabBarView(
          controller: _tabController,
          children: [
            SingleChildScrollView(
              padding: EdgeInsets.symmetric(vertical: 2.h),
              child: Column(
                children: [
                  // Audio Section
                  SettingsSectionWidget(
                    title: 'Audio',
                    children: [
                      SettingsToggleItemWidget(
                        title: 'Sound Effects',
                        subtitle: 'Play sound effects for game actions',
                        value: _soundEffectsEnabled,
                        onChanged: (value) =>
                            setState(() => _soundEffectsEnabled = value),
                        icon: Icons.volume_up,
                        isFirst: true,
                      ),
                      SettingsToggleItemWidget(
                        title: 'Background Music',
                        subtitle: 'Play background music during gameplay',
                        value: _musicEnabled,
                        onChanged: (value) =>
                            setState(() => _musicEnabled = value),
                        icon: Icons.music_note,
                      ),
                      SettingsSliderItemWidget(
                        title: 'Master Volume',
                        value: _masterVolume,
                        min: 0.0,
                        max: 1.0,
                        divisions: 10,
                        onChanged: (value) =>
                            setState(() => _masterVolume = value),
                        icon: Icons.volume_down,
                        valueFormatter: (value) => '${(value * 100).round()}%',
                      ),
                      SettingsSliderItemWidget(
                        title: 'Effects Volume',
                        value: _effectsVolume,
                        min: 0.0,
                        max: 1.0,
                        divisions: 10,
                        onChanged: (value) =>
                            setState(() => _effectsVolume = value),
                        icon: Icons.graphic_eq,
                        valueFormatter: (value) => '${(value * 100).round()}%',
                      ),
                      SettingsSliderItemWidget(
                        title: 'Music Volume',
                        value: _musicVolume,
                        min: 0.0,
                        max: 1.0,
                        divisions: 10,
                        onChanged: (value) =>
                            setState(() => _musicVolume = value),
                        icon: Icons.library_music,
                        isLast: true,
                        valueFormatter: (value) => '${(value * 100).round()}%',
                      ),
                    ],
                  ),

                  // Gameplay Section
                  SettingsSectionWidget(
                    title: 'Gameplay',
                    children: [
                      SettingsSelectionItemWidget(
                        title: 'Hint Frequency',
                        subtitle: 'How often hints are suggested',
                        currentValue: _hintFrequency,
                        options: const ['Never', 'Rare', 'Normal', 'Frequent'],
                        onChanged: (value) =>
                            setState(() => _hintFrequency = value),
                        icon: Icons.lightbulb_outline,
                        isFirst: true,
                      ),
                      SettingsToggleItemWidget(
                        title: 'Timer Visibility',
                        subtitle: 'Show countdown timer during levels',
                        value: _timerVisible,
                        onChanged: (value) =>
                            setState(() => _timerVisible = value),
                        icon: Icons.timer,
                      ),
                      SettingsSelectionItemWidget(
                        title: 'Default Difficulty',
                        subtitle: 'Starting difficulty for new games',
                        currentValue: _difficulty,
                        options: const ['Easy', 'Medium', 'Hard'],
                        onChanged: (value) =>
                            setState(() => _difficulty = value),
                        icon: Icons.trending_up,
                      ),
                      SettingsToggleItemWidget(
                        title: 'Auto Save',
                        subtitle: 'Automatically save progress during gameplay',
                        value: _autoSave,
                        onChanged: (value) => setState(() => _autoSave = value),
                        icon: Icons.save,
                        isLast: true,
                      ),
                    ],
                  ),

                  // Display Section
                  SettingsSectionWidget(
                    title: 'Display',
                    children: [
                      SettingsSelectionItemWidget(
                        title: 'Animation Speed',
                        subtitle: 'Speed of game animations and transitions',
                        currentValue: _animationSpeed,
                        options: const ['Slow', 'Normal', 'Fast', 'Instant'],
                        onChanged: (value) =>
                            setState(() => _animationSpeed = value),
                        icon: Icons.speed,
                        isFirst: true,
                      ),
                      SettingsSelectionItemWidget(
                        title: 'Color Theme',
                        subtitle: 'Visual theme for the game interface',
                        currentValue: _colorTheme,
                        options: const [
                          'Default',
                          'High Contrast',
                          'Colorblind Friendly',
                          'Dark Mode'
                        ],
                        onChanged: (value) =>
                            setState(() => _colorTheme = value),
                        icon: Icons.palette,
                      ),
                      SettingsToggleItemWidget(
                        title: 'Reduced Motion',
                        subtitle: 'Minimize animations for accessibility',
                        value: _reducedMotion,
                        onChanged: (value) =>
                            setState(() => _reducedMotion = value),
                        icon: Icons.accessibility,
                      ),
                      SettingsSliderItemWidget(
                        title: 'Text Size',
                        subtitle: 'Adjust text size for better readability',
                        value: _textSize,
                        min: 0.8,
                        max: 1.4,
                        divisions: 6,
                        onChanged: (value) => setState(() => _textSize = value),
                        icon: Icons.text_fields,
                        isLast: true,
                        valueFormatter: (value) => '${(value * 100).round()}%',
                      ),
                    ],
                  ),

                  // Account Section
                  SettingsSectionWidget(
                    title: 'Account',
                    children: [
                      SettingsStatusItemWidget(
                        title: 'Progress Sync',
                        subtitle: 'Synchronize game progress across devices',
                        status: _isOnline ? 'Connected' : 'Offline',
                        isOnline: _isOnline,
                        icon: Icons.cloud_sync,
                        isFirst: true,
                      ),
                      SettingsToggleItemWidget(
                        title: 'Cloud Save',
                        subtitle: _isOnline
                            ? 'Backup progress to cloud storage'
                            : 'Requires internet connection',
                        value: _cloudSaveEnabled && _isOnline,
                        onChanged: _isOnline
                            ? (value) =>
                                setState(() => _cloudSaveEnabled = value)
                            : (value) {},
                        icon: Icons.cloud_upload,
                      ),
                      SettingsActionItemWidget(
                        title: 'Reset Progress',
                        subtitle: 'Delete all game data and start fresh',
                        onTap: _showResetProgressDialog,
                        icon: Icons.refresh,
                        isDestructive: true,
                        isLast: true,
                      ),
                    ],
                  ),

                  // About Section
                  SettingsSectionWidget(
                    title: 'About',
                    children: [
                      SettingsActionItemWidget(
                        title: 'App Version',
                        subtitle: _appVersion,
                        onTap: () {},
                        icon: Icons.info_outline,
                        showDisclosure: false,
                        isFirst: true,
                      ),
                      SettingsActionItemWidget(
                        title: 'Privacy Policy',
                        subtitle: 'View our privacy policy and data usage',
                        onTap: _showPrivacyPolicy,
                        icon: Icons.privacy_tip,
                      ),
                      SettingsActionItemWidget(
                        title: 'Rate App',
                        subtitle: 'Rate LogicDigits on the app store',
                        onTap: _showRateAppDialog,
                        icon: Icons.star_rate,
                        isLast: true,
                      ),
                    ],
                  ),

                  SizedBox(height: 4.h),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
