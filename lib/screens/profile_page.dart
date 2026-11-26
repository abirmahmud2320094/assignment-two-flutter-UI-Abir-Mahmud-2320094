import 'package:flutter/material.dart';

import '../ui/study_widgets.dart';

const String studentDepartment = '[Replace with your department]';
const String studentSemester = '[Replace with your semester]';

class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  bool _notificationsEnabled = true;
  bool _studyReminderEnabled = true;
  bool _darkModeEnabled = false;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(20, 14, 20, 24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            PageHeading(
              title: 'Profile',
              trailing: RoundIconButton(
                icon: Icons.settings_outlined,
                tooltip: 'Profile settings',
                onPressed: () {
                  showDialog<void>(
                    context: context,
                    builder: (context) => AlertDialog(
                      title: const Text('Profile settings'),
                      content: const Text(
                        'Use the preference switches below to change these '
                        'options. They are not saved after closing the app.',
                      ),
                      actions: [
                        TextButton(
                          onPressed: () => Navigator.pop(context),
                          child: const Text('Close'),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),
            const SizedBox(height: 14),
            const Center(
              child: Column(
                children: [
                  StudentAvatar(size: 76),
                  SizedBox(height: 10),
                  Text(
                    'Abir Mahmud',
                    style: TextStyle(
                      color: AppColors.navy,
                      fontSize: 20,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  SizedBox(height: 3),
                  Text(
                    'Student ID: 2320094',
                    style: TextStyle(color: AppColors.muted, fontSize: 13),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),
            const SectionTitle('Personal details'),
            const SizedBox(height: 10),
            const CardSurface(
              padding: EdgeInsets.symmetric(horizontal: 12),
              child: Column(
                children: [
                  _DetailRow(
                    icon: Icons.badge_outlined,
                    label: 'Student ID',
                    value: '2320094',
                  ),
                  _DetailRow(
                    icon: Icons.mail_outline,
                    label: 'Email',
                    value: '2320094@iub.edu.bd',
                  ),
                  _DetailRow(
                    icon: Icons.phone_outlined,
                    label: 'Phone',
                    value: '01763903540',
                  ),
                  _DetailRow(
                    icon: Icons.school_outlined,
                    label: 'Department',
                    value: studentDepartment,
                  ),
                  _DetailRow(
                    icon: Icons.calendar_month_outlined,
                    label: 'Semester',
                    value: studentSemester,
                    showDivider: false,
                  ),
                ],
              ),
            ),
            const SizedBox(height: 18),
            const SectionTitle('Preferences'),
            const SizedBox(height: 10),
            CardSurface(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              child: Column(
                children: [
                  _PreferenceRow(
                    icon: Icons.notifications_none,
                    title: 'Notifications',
                    trailing: Switch.adaptive(
                      value: _notificationsEnabled,
                      onChanged: (value) {
                        setState(() {
                          _notificationsEnabled = value;
                        });
                      },
                    ),
                  ),
                  _PreferenceRow(
                    icon: Icons.access_time,
                    title: 'Study reminder',
                    trailing: Switch.adaptive(
                      value: _studyReminderEnabled,
                      onChanged: (value) {
                        setState(() {
                          _studyReminderEnabled = value;
                        });
                      },
                    ),
                  ),
                  _PreferenceRow(
                    icon: Icons.dark_mode_outlined,
                    title: 'Dark mode',
                    showDivider: false,
                    trailing: Switch.adaptive(
                      value: _darkModeEnabled,
                      onChanged: (value) {
                        setState(() {
                          _darkModeEnabled = value;
                        });
                      },
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 14),
            SizedBox(
              width: double.infinity,
              child: OutlinedButton(
                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('Log out is a visual placeholder.'),
                    ),
                  );
                },
                style: OutlinedButton.styleFrom(
                  foregroundColor: AppColors.red,
                  backgroundColor: AppColors.white,
                  side: const BorderSide(color: AppColors.border),
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                ),
                child: const Text(
                  'Log out',
                  style: TextStyle(fontWeight: FontWeight.w700),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _DetailRow extends StatelessWidget {
  const _DetailRow({
    required this.icon,
    required this.label,
    required this.value,
    this.showDivider = true,
  });

  final IconData icon;
  final String label;
  final String value;
  final bool showDivider;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 10),
          child: Row(
            children: [
              _IconBox(icon: icon),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  label,
                  style: const TextStyle(
                    color: AppColors.navy,
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              const SizedBox(width: 8),
              Flexible(
                child: Text(
                  value,
                  textAlign: TextAlign.right,
                  style: const TextStyle(
                    color: AppColors.blue,
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
        ),
        if (showDivider) const Divider(height: 1, color: AppColors.background),
      ],
    );
  }
}

class _PreferenceRow extends StatelessWidget {
  const _PreferenceRow({
    required this.icon,
    required this.title,
    required this.trailing,
    this.showDivider = true,
  });

  final IconData icon;
  final String title;
  final Widget trailing;
  final bool showDivider;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SizedBox(
          height: 54,
          child: Row(
            children: [
              _IconBox(icon: icon),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  title,
                  style: const TextStyle(
                    color: AppColors.navy,
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              trailing,
            ],
          ),
        ),
        if (showDivider) const Divider(height: 1, color: AppColors.background),
      ],
    );
  }
}

class _IconBox extends StatelessWidget {
  const _IconBox({required this.icon});

  final IconData icon;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 32,
      height: 32,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: AppColors.paleBlue,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Icon(icon, size: 17, color: AppColors.blue),
    );
  }
}
