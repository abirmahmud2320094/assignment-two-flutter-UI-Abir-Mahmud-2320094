import 'package:flutter/material.dart';

import '../ui/study_widgets.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key, required this.onOpenTasks});

  final VoidCallback onOpenTasks;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(20, 14, 20, 24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                const StudentAvatar(),
                const SizedBox(width: 12),
                const Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Good morning,',
                        style: TextStyle(color: AppColors.muted, fontSize: 13),
                      ),
                      SizedBox(height: 3),
                      Text(
                        'Abir Mahmud',
                        style: TextStyle(
                          color: AppColors.blue,
                          fontSize: 19,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ],
                  ),
                ),
                RoundIconButton(
                  icon: Icons.notifications_none,
                  tooltip: 'Notifications',
                  onPressed: () =>
                      showAppMessage(context, 'You have no new notifications.'),
                ),
              ],
            ),
            const SizedBox(height: 22),
            const _WeekStrip(),
            const SizedBox(height: 22),
            const _StudyGoalCard(),
            const SizedBox(height: 24),
            SectionTitle(
              'Due soon',
              trailing: 'See all',
              onTrailingTap: onOpenTasks,
            ),
            const SizedBox(height: 12),
            _DueTaskCard(
              title: 'Lab 6: Navigation and routing',
              subtitle: 'CSE 464 · Today, 11:59 PM',
              priority: 'High',
              onTap: onOpenTasks,
            ),
            const SizedBox(height: 10),
            _DueTaskCard(
              title: 'ER diagram for library system',
              subtitle: 'CSE 303 · Tomorrow, 5:00 PM',
              priority: 'Medium',
              onTap: onOpenTasks,
            ),
            const SizedBox(height: 24),
            SectionTitle(
              'Today’s classes',
              trailing: 'Timetable',
              onTrailingTap: () => showAppMessage(
                context,
                'Your sample classes are shown below.',
              ),
            ),
            const SizedBox(height: 12),
            const Row(
              children: [
                Expanded(
                  child: _ClassCard(
                    time: '10:00 AM',
                    course: 'CSE 464',
                    room: 'Room 7012',
                    color: Color(0xFFEEF5FF),
                    accent: AppColors.blue,
                  ),
                ),
                SizedBox(width: 10),
                Expanded(
                  child: _ClassCard(
                    time: '1:30 PM',
                    course: 'MAT 212',
                    room: 'Room 3021',
                    color: Color(0xFFEAFBF4),
                    accent: AppColors.green,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _WeekStrip extends StatelessWidget {
  const _WeekStrip();

  @override
  Widget build(BuildContext context) {
    const days = [
      ('Mon', '9'),
      ('Tue', '10'),
      ('Wed', '11'),
      ('Thu', '12'),
      ('Fri', '13'),
      ('Sat', '14'),
      ('Sun', '15'),
    ];

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        for (final day in days)
          Container(
            width: 42,
            padding: const EdgeInsets.symmetric(vertical: 7),
            decoration: day.$1 == 'Fri'
                ? BoxDecoration(
                    color: AppColors.blue,
                    borderRadius: BorderRadius.circular(22),
                    boxShadow: [
                      BoxShadow(
                        color: AppColors.blue.withValues(alpha: 0.22),
                        blurRadius: 10,
                        offset: const Offset(0, 4),
                      ),
                    ],
                  )
                : null,
            child: Column(
              children: [
                Text(
                  day.$1,
                  style: TextStyle(
                    color: day.$1 == 'Fri' ? Colors.white70 : AppColors.muted,
                    fontSize: 11,
                  ),
                ),
                const SizedBox(height: 5),
                Text(
                  day.$2,
                  style: TextStyle(
                    color: day.$1 == 'Fri' ? Colors.white : AppColors.navy,
                    fontSize: 15,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ],
            ),
          ),
      ],
    );
  }
}

class _StudyGoalCard extends StatelessWidget {
  const _StudyGoalCard();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFF2864F0), Color(0xFF1943B9)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(22),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'TODAY’S STUDY GOAL',
            style: TextStyle(
              color: Colors.white70,
              fontSize: 11,
              fontWeight: FontWeight.w600,
              letterSpacing: 0.7,
            ),
          ),
          const SizedBox(height: 12),
          const Text.rich(
            TextSpan(
              children: [
                TextSpan(
                  text: '2h 15m',
                  style: TextStyle(fontSize: 27, fontWeight: FontWeight.w700),
                ),
                TextSpan(
                  text: ' of 3h',
                  style: TextStyle(fontSize: 14, color: Colors.white70),
                ),
              ],
            ),
            style: TextStyle(color: Colors.white),
          ),
          const SizedBox(height: 14),
          ClipRRect(
            borderRadius: BorderRadius.circular(10),
            child: const LinearProgressIndicator(
              value: 0.75,
              minHeight: 7,
              color: Colors.white,
              backgroundColor: Color(0x665D82D8),
            ),
          ),
          const SizedBox(height: 12),
          const Text(
            '3 tasks due today · 6 day streak',
            style: TextStyle(color: Colors.white, fontSize: 12),
          ),
        ],
      ),
    );
  }
}

class _DueTaskCard extends StatelessWidget {
  const _DueTaskCard({
    required this.title,
    required this.subtitle,
    required this.priority,
    required this.onTap,
  });

  final String title;
  final String subtitle;
  final String priority;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(18),
        child: CardSurface(
          padding: const EdgeInsets.all(13),
          child: Row(
            children: [
              Container(
                width: 4,
                height: 36,
                decoration: BoxDecoration(
                  color: priority == 'High' ? AppColors.red : AppColors.orange,
                  borderRadius: BorderRadius.circular(4),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        color: AppColors.navy,
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 5),
                    Text(
                      subtitle,
                      style: const TextStyle(
                        color: AppColors.muted,
                        fontSize: 11,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              PriorityChip(priority),
            ],
          ),
        ),
      ),
    );
  }
}

class _ClassCard extends StatelessWidget {
  const _ClassCard({
    required this.time,
    required this.course,
    required this.room,
    required this.color,
    required this.accent,
  });

  final String time;
  final String course;
  final String room;
  final Color color;
  final Color accent;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            time,
            style: TextStyle(
              color: accent,
              fontSize: 12,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            course,
            style: const TextStyle(
              color: AppColors.navy,
              fontSize: 13,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 3),
          Text(
            room,
            style: const TextStyle(color: AppColors.muted, fontSize: 12),
          ),
        ],
      ),
    );
  }
}
