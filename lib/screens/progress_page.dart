import 'package:flutter/material.dart';

import '../ui/study_widgets.dart';

class ProgressPage extends StatelessWidget {
  const ProgressPage({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(20, 14, 20, 24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            PageHeading(
              title: 'Progress',
              trailing: RoundIconButton(
                icon: Icons.calendar_month_outlined,
                tooltip: 'Progress calendar',
                onPressed: () => showAppMessage(
                  context,
                  'Weekly progress values are sample data.',
                ),
              ),
            ),
            const SizedBox(height: 16),
            CardSurface(
              padding: EdgeInsets.symmetric(horizontal: 12, vertical: 10),
              child: Row(
                children: [
                  IconButton(
                    tooltip: 'Previous week',
                    onPressed: () => showAppMessage(
                      context,
                      'Weekly progress uses sample data.',
                    ),
                    icon: const Icon(
                      Icons.chevron_left,
                      color: AppColors.muted,
                    ),
                  ),
                  const Expanded(
                    child: Text(
                      'This week · 9 to 15 Nov',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: AppColors.navy,
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                  IconButton(
                    tooltip: 'Next week',
                    onPressed: () => showAppMessage(
                      context,
                      'Weekly progress uses sample data.',
                    ),
                    icon: const Icon(
                      Icons.chevron_right,
                      color: AppColors.muted,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            const Row(
              children: [
                Expanded(
                  child: _SummaryCard(
                    icon: Icons.access_time,
                    iconColor: AppColors.blue,
                    iconBackground: AppColors.paleBlue,
                    value: '9h 21m',
                    label: 'Studied',
                  ),
                ),
                SizedBox(width: 9),
                Expanded(
                  child: _SummaryCard(
                    icon: Icons.check_box_outlined,
                    iconColor: AppColors.green,
                    iconBackground: Color(0xFFD8F8EC),
                    value: '14',
                    label: 'Tasks done',
                  ),
                ),
                SizedBox(width: 9),
                Expanded(
                  child: _SummaryCard(
                    icon: Icons.local_fire_department_outlined,
                    iconColor: AppColors.orange,
                    iconBackground: Color(0xFFFFF1CC),
                    value: '6 days',
                    label: 'Streak',
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            const _WeeklyGoalCard(),
            const SizedBox(height: 24),
            SectionTitle(
              'Courses',
              trailing: 'Manage',
              onTrailingTap: () =>
                  showAppMessage(context, 'Course progress is sample data.'),
            ),
            const SizedBox(height: 12),
            const _CourseCard(
              code: '464',
              title: 'CSE 464 · Mobile Dev',
              next: 'Next: Lab 6, today',
              progress: 0.72,
              percent: '72%',
              color: AppColors.blue,
              iconBackground: AppColors.paleBlue,
            ),
            const SizedBox(height: 10),
            const _CourseCard(
              code: '303',
              title: 'CSE 303 · Databases',
              next: 'Next: ER diagram, Sat',
              progress: 0.58,
              percent: '58%',
              color: AppColors.orange,
              iconBackground: Color(0xFFFFF1CC),
            ),
            const SizedBox(height: 10),
            const _CourseCard(
              code: '212',
              title: 'MAT 212 · Linear Algebra',
              next: 'Next: Problem set 4, Mon',
              progress: 0.84,
              percent: '84%',
              color: AppColors.green,
              iconBackground: Color(0xFFD8F8EC),
            ),
          ],
        ),
      ),
    );
  }
}

class _SummaryCard extends StatelessWidget {
  const _SummaryCard({
    required this.icon,
    required this.iconColor,
    required this.iconBackground,
    required this.value,
    required this.label,
  });

  final IconData icon;
  final Color iconColor;
  final Color iconBackground;
  final String value;
  final String label;

  @override
  Widget build(BuildContext context) {
    return CardSurface(
      padding: const EdgeInsets.all(11),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 30,
            height: 30,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: iconBackground,
              borderRadius: BorderRadius.circular(9),
            ),
            child: Icon(icon, size: 17, color: iconColor),
          ),
          const SizedBox(height: 9),
          FittedBox(
            fit: BoxFit.scaleDown,
            alignment: Alignment.centerLeft,
            child: Text(
              value,
              style: const TextStyle(
                color: AppColors.navy,
                fontSize: 17,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
          const SizedBox(height: 3),
          FittedBox(
            fit: BoxFit.scaleDown,
            alignment: Alignment.centerLeft,
            child: Text(
              label,
              style: const TextStyle(color: AppColors.muted, fontSize: 10),
            ),
          ),
        ],
      ),
    );
  }
}

class _WeeklyGoalCard extends StatelessWidget {
  const _WeeklyGoalCard();

  @override
  Widget build(BuildContext context) {
    return const CardSurface(
      padding: EdgeInsets.all(17),
      child: Column(
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  'This week',
                  style: TextStyle(
                    color: AppColors.navy,
                    fontSize: 14,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
              Text(
                '78%',
                style: TextStyle(
                  color: AppColors.blue,
                  fontSize: 13,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          ),
          SizedBox(height: 5),
          Align(
            alignment: Alignment.centerLeft,
            child: Text(
              '9h 21m of 12h goal',
              style: TextStyle(color: AppColors.muted, fontSize: 12),
            ),
          ),
          SizedBox(height: 12),
          SimpleProgressBar(value: 0.78),
          SizedBox(height: 11),
          Align(
            alignment: Alignment.centerLeft,
            child: DecoratedBox(
              decoration: BoxDecoration(
                color: Color(0xFFD8F8EC),
                borderRadius: BorderRadius.all(Radius.circular(15)),
              ),
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 9, vertical: 5),
                child: Text(
                  '↗  +18% vs last week',
                  style: TextStyle(
                    color: Color(0xFF008C61),
                    fontSize: 10,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _CourseCard extends StatelessWidget {
  const _CourseCard({
    required this.code,
    required this.title,
    required this.next,
    required this.progress,
    required this.percent,
    required this.color,
    required this.iconBackground,
  });

  final String code;
  final String title;
  final String next;
  final double progress;
  final String percent;
  final Color color;
  final Color iconBackground;

  @override
  Widget build(BuildContext context) {
    return CardSurface(
      padding: const EdgeInsets.all(13),
      child: Row(
        children: [
          Container(
            width: 42,
            height: 42,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: iconBackground,
              borderRadius: BorderRadius.circular(13),
            ),
            child: Text(
              code,
              style: TextStyle(
                color: color,
                fontSize: 12,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
          const SizedBox(width: 11),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        title,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          color: AppColors.navy,
                          fontSize: 12,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                    const SizedBox(width: 6),
                    Text(
                      percent,
                      style: TextStyle(
                        color: color == AppColors.orange
                            ? const Color(0xFFBC6500)
                            : color,
                        fontSize: 12,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 3),
                Text(
                  next,
                  style: const TextStyle(color: AppColors.muted, fontSize: 11),
                ),
                const SizedBox(height: 7),
                SimpleProgressBar(value: progress, color: color, height: 5),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
