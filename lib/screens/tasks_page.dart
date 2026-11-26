import 'package:flutter/material.dart';

import '../ui/study_widgets.dart';

class TasksPage extends StatefulWidget {
  const TasksPage({super.key});

  @override
  State<TasksPage> createState() => _TasksPageState();
}

class _TasksPageState extends State<TasksPage> {
  final List<StudyTask> _tasks = [
    StudyTask(
      title: 'Lab 6: Navigation and routing',
      course: 'CSE 464',
      due: '11:59 PM',
      priority: 'High',
      day: 'Today',
    ),
    StudyTask(
      title: 'Read chapter 7: Normalization',
      course: 'CSE 303',
      due: '6:00 PM',
      priority: 'Medium',
      day: 'Today',
    ),
    StudyTask(
      title: 'Submit quiz 3 reflection',
      course: 'MAT 212',
      due: '2:00 PM',
      priority: 'Low',
      day: 'Today',
      isCompleted: true,
    ),
    StudyTask(
      title: 'ER diagram for library system',
      course: 'CSE 303',
      due: '5:00 PM',
      priority: 'Medium',
      day: 'Tomorrow',
    ),
    StudyTask(
      title: 'Watch lecture 9',
      course: 'CSE 464',
      due: '8:00 PM',
      priority: 'Low',
      day: 'Tomorrow',
    ),
  ];

  String _searchText = '';

  List<StudyTask> get _matchingTasks {
    final query = _searchText.trim().toLowerCase();
    if (query.isEmpty) return _tasks;
    return _tasks
        .where(
          (task) =>
              task.title.toLowerCase().contains(query) ||
              task.course.toLowerCase().contains(query),
        )
        .toList();
  }

  Future<void> _addTask() async {
    String enteredTitle = '';
    final title = await showDialog<String>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Add a task'),
        content: TextField(
          autofocus: true,
          decoration: const InputDecoration(
            hintText: 'Task title',
            border: OutlineInputBorder(),
          ),
          onChanged: (value) => enteredTitle = value,
          onSubmitted: (value) => Navigator.pop(context, value.trim()),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(context, enteredTitle.trim()),
            child: const Text('Add'),
          ),
        ],
      ),
    );

    if (title == null || title.isEmpty || !mounted) return;
    setState(() {
      _tasks.insert(
        0,
        StudyTask(
          title: title,
          course: 'Personal',
          due: 'Added today',
          priority: 'Low',
          day: 'Today',
        ),
      );
    });
  }

  void _toggleTask(StudyTask task, bool? isChecked) {
    setState(() {
      task.isCompleted = isChecked ?? false;
    });
  }

  @override
  Widget build(BuildContext context) {
    final todayTasks = _matchingTasks
        .where((task) => task.day == 'Today')
        .toList();
    final tomorrowTasks = _matchingTasks
        .where((task) => task.day == 'Tomorrow')
        .toList();

    return Scaffold(
      backgroundColor: AppColors.background,
      floatingActionButton: FloatingActionButton(
        onPressed: _addTask,
        backgroundColor: AppColors.blue,
        foregroundColor: AppColors.white,
        child: const Icon(Icons.add),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(20, 14, 20, 88),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const PageHeading(
                title: 'Tasks',
                trailing: RoundIconButton(icon: Icons.calendar_month_outlined),
              ),
              const SizedBox(height: 18),
              TextField(
                onChanged: (value) {
                  setState(() {
                    _searchText = value;
                  });
                },
                decoration: InputDecoration(
                  hintText: 'Search tasks, courses...',
                  hintStyle: const TextStyle(color: Colors.blueGrey),
                  prefixIcon: const Icon(Icons.search, color: AppColors.muted),
                  filled: true,
                  fillColor: AppColors.white,
                  contentPadding: const EdgeInsets.symmetric(vertical: 14),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(15),
                    borderSide: const BorderSide(color: AppColors.border),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(15),
                    borderSide: const BorderSide(color: AppColors.blue),
                  ),
                ),
              ),
              const SizedBox(height: 22),
              _TaskSection(
                title: 'TODAY · FRI, 13 NOV',
                tasks: todayTasks,
                onChanged: _toggleTask,
              ),
              const SizedBox(height: 22),
              _TaskSection(
                title: 'TOMORROW · SAT, 14 NOV',
                tasks: tomorrowTasks,
                onChanged: _toggleTask,
              ),
              if (_matchingTasks.isEmpty) ...[
                const SizedBox(height: 32),
                const Center(
                  child: Text(
                    'No matching tasks',
                    style: TextStyle(color: AppColors.muted),
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

class StudyTask {
  StudyTask({
    required this.title,
    required this.course,
    required this.due,
    required this.priority,
    required this.day,
    this.isCompleted = false,
  });

  final String title;
  final String course;
  final String due;
  final String priority;
  final String day;
  bool isCompleted;
}

class _TaskSection extends StatelessWidget {
  const _TaskSection({
    required this.title,
    required this.tasks,
    required this.onChanged,
  });

  final String title;
  final List<StudyTask> tasks;
  final void Function(StudyTask task, bool? isChecked) onChanged;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          children: [
            Expanded(
              child: Text(
                title,
                style: const TextStyle(
                  color: AppColors.muted,
                  fontSize: 11,
                  fontWeight: FontWeight.w700,
                  letterSpacing: 0.4,
                ),
              ),
            ),
            Text(
              '${tasks.length} TASK${tasks.length == 1 ? '' : 'S'}',
              style: const TextStyle(
                color: AppColors.blue,
                fontSize: 11,
                fontWeight: FontWeight.w700,
              ),
            ),
          ],
        ),
        const SizedBox(height: 10),
        for (final task in tasks) ...[
          _TaskCard(task: task, onChanged: onChanged),
          const SizedBox(height: 10),
        ],
      ],
    );
  }
}

class _TaskCard extends StatelessWidget {
  const _TaskCard({required this.task, required this.onChanged});

  final StudyTask task;
  final void Function(StudyTask task, bool? isChecked) onChanged;

  @override
  Widget build(BuildContext context) {
    return CardSurface(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
      child: Row(
        children: [
          Checkbox(
            value: task.isCompleted,
            onChanged: (value) => onChanged(task, value),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(5),
            ),
            side: const BorderSide(color: AppColors.border, width: 1.7),
          ),
          const SizedBox(width: 4),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  task.title,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    color: task.isCompleted ? AppColors.muted : AppColors.navy,
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                    decoration: task.isCompleted
                        ? TextDecoration.lineThrough
                        : TextDecoration.none,
                  ),
                ),
                const SizedBox(height: 5),
                Text(
                  '${task.course} · ${task.due}',
                  style: const TextStyle(color: AppColors.muted, fontSize: 11),
                ),
              ],
            ),
          ),
          const SizedBox(width: 8),
          PriorityChip(task.priority),
        ],
      ),
    );
  }
}
