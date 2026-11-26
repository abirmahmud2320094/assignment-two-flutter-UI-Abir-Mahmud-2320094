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

  Future<String?> _showTaskEditor({
    required String initialTitle,
    required bool isEditing,
  }) {
    return showDialog<String>(
      context: context,
      builder: (context) =>
          _TaskEditorDialog(initialTitle: initialTitle, isEditing: isEditing),
    );
  }

  Future<void> _addTask() async {
    final title = await _showTaskEditor(initialTitle: '', isEditing: false);
    if (title == null || !mounted) return;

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
    showAppMessage(context, 'Task added.');
  }

  Future<void> _editTask(StudyTask task) async {
    final title = await _showTaskEditor(
      initialTitle: task.title,
      isEditing: true,
    );
    if (title == null || !mounted) return;

    setState(() {
      task.title = title;
    });
    showAppMessage(context, 'Task updated.');
  }

  Future<void> _deleteTask(StudyTask task) async {
    final shouldDelete = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Delete task?'),
        content: Text('“${task.title}” will be removed from your task list.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(context, true),
            style: FilledButton.styleFrom(backgroundColor: AppColors.red),
            child: const Text('Delete'),
          ),
        ],
      ),
    );

    if (shouldDelete != true || !mounted) return;
    setState(() {
      _tasks.remove(task);
    });
    showAppMessage(context, 'Task deleted.');
  }

  void _showTaskDates() {
    showAppMessage(context, 'Sample tasks are grouped by today and tomorrow.');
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
        tooltip: 'Add task',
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
              PageHeading(
                title: 'Tasks',
                trailing: RoundIconButton(
                  icon: Icons.calendar_month_outlined,
                  tooltip: 'Task dates',
                  onPressed: _showTaskDates,
                ),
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
                onEdit: _editTask,
                onDelete: _deleteTask,
              ),
              const SizedBox(height: 22),
              _TaskSection(
                title: 'TOMORROW · SAT, 14 NOV',
                tasks: tomorrowTasks,
                onChanged: _toggleTask,
                onEdit: _editTask,
                onDelete: _deleteTask,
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

class _TaskEditorDialog extends StatefulWidget {
  const _TaskEditorDialog({
    required this.initialTitle,
    required this.isEditing,
  });

  final String initialTitle;
  final bool isEditing;

  @override
  State<_TaskEditorDialog> createState() => _TaskEditorDialogState();
}

class _TaskEditorDialogState extends State<_TaskEditorDialog> {
  late final TextEditingController _titleController;

  @override
  void initState() {
    super.initState();
    _titleController = TextEditingController(text: widget.initialTitle);
  }

  @override
  void dispose() {
    _titleController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text(widget.isEditing ? 'Edit task' : 'Add a task'),
      content: TextField(
        key: const ValueKey('task-title-input'),
        autofocus: true,
        controller: _titleController,
        decoration: const InputDecoration(
          hintText: 'Task title',
          border: OutlineInputBorder(),
        ),
        onChanged: (_) => setState(() {}),
        onSubmitted: (value) {
          if (value.trim().isNotEmpty) {
            Navigator.pop(context, value.trim());
          }
        },
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('Cancel'),
        ),
        FilledButton(
          onPressed: _titleController.text.trim().isEmpty
              ? null
              : () => Navigator.pop(context, _titleController.text.trim()),
          child: Text(widget.isEditing ? 'Save' : 'Add'),
        ),
      ],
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

  String title;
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
    required this.onEdit,
    required this.onDelete,
  });

  final String title;
  final List<StudyTask> tasks;
  final void Function(StudyTask task, bool? isChecked) onChanged;
  final ValueChanged<StudyTask> onEdit;
  final ValueChanged<StudyTask> onDelete;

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
          _TaskCard(
            task: task,
            onChanged: onChanged,
            onEdit: onEdit,
            onDelete: onDelete,
          ),
          const SizedBox(height: 10),
        ],
      ],
    );
  }
}

class _TaskCard extends StatelessWidget {
  const _TaskCard({
    required this.task,
    required this.onChanged,
    required this.onEdit,
    required this.onDelete,
  });

  final StudyTask task;
  final void Function(StudyTask task, bool? isChecked) onChanged;
  final ValueChanged<StudyTask> onEdit;
  final ValueChanged<StudyTask> onDelete;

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
          PopupMenuButton<String>(
            tooltip: 'Task actions',
            onSelected: (action) {
              if (action == 'edit') {
                onEdit(task);
              } else {
                onDelete(task);
              }
            },
            itemBuilder: (context) => const [
              PopupMenuItem(value: 'edit', child: Text('Edit')),
              PopupMenuItem(value: 'delete', child: Text('Delete')),
            ],
          ),
        ],
      ),
    );
  }
}
