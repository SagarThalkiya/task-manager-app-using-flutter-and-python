import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/task_model.dart';
import '../providers/task_provider.dart';
import '../services/draft_service.dart';
import 'package:intl/intl.dart';

// Screen for creating or editing a task
class TaskFormScreen extends StatefulWidget {
  final Task? task;
  const TaskFormScreen({super.key, this.task});

  @override
  State<TaskFormScreen> createState() => _TaskFormScreenState();
}

class _TaskFormScreenState extends State<TaskFormScreen> {
  final _formKey = GlobalKey<FormState>();
  final DraftService _draftService = DraftService();

  late TextEditingController _titleController;
  late TextEditingController _descriptionController;
  late TextEditingController _dateController;
  String _status = "To-Do";
  int? _blockedBy;

  @override
  void initState() {
    super.initState();
    _titleController = TextEditingController(text: widget.task?.title ?? "");
    _descriptionController = TextEditingController(text: widget.task?.description ?? "");
    _dateController = TextEditingController(text: widget.task?.dueDate ?? "");
    _status = widget.task?.status ?? "To-Do";
    _blockedBy = widget.task?.blockedBy;

    if (widget.task == null) {
      _loadDraft();
    }
  }

  void _loadDraft() async {
    final draft = await _draftService.loadDraft();
    if (draft != null) {
      setState(() {
        _titleController.text = draft['title'] ?? "";
        _descriptionController.text = draft['description'] ?? "";
        _dateController.text = draft['due_date'] ?? "";
        _status = draft['status'] ?? "To-Do";
      });
    }
  }

  void _saveDraft() {
    if (widget.task == null) {
      _draftService.saveDraft({
        'title': _titleController.text,
        'description': _descriptionController.text,
        'due_date': _dateController.text,
        'status': _status,
      });
    }
  }

  Future<void> _selectDate() async {
    DateTime? picked = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime(2101),
    );
    if (picked != null) {
      setState(() {
        _dateController.text = DateFormat('yyyy-MM-dd').format(picked);
      });
      _saveDraft();
    }
  }

  Future<void> _submit() async {
    if (_formKey.currentState!.validate()) {
      final taskProvider = Provider.of<TaskProvider>(context, listen: false);
      final task = Task(
        title: _titleController.text,
        description: _descriptionController.text,
        dueDate: _dateController.text,
        status: _status,
        blockedBy: _blockedBy,
      );

      try {
        if (widget.task == null) {
          await taskProvider.addTask(task);
          await _draftService.clearDraft();
        } else {
          await taskProvider.updateTask(widget.task!.id!, task);
        }
        if (mounted) Navigator.pop(context);
      } catch (e) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text("Error: ${e.toString()}")),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final taskProvider = Provider.of<TaskProvider>(context);
    final allTasks = taskProvider.tasks.where((t) => t.id != widget.task?.id).toList();

    return Scaffold(
      appBar: AppBar(title: Text(widget.task == null ? "New Task" : "Edit Task")),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [
              TextFormField(
                controller: _titleController,
                decoration: const InputDecoration(labelText: "Title"),
                onChanged: (_) => _saveDraft(),
                validator: (val) => val!.isEmpty ? "Title required" : null,
              ),
              TextFormField(
                controller: _descriptionController,
                decoration: const InputDecoration(labelText: "Description"),
                onChanged: (_) => _saveDraft(),
                maxLines: 3,
              ),
              TextFormField(
                controller: _dateController,
                decoration: const InputDecoration(labelText: "Due Date (YYYY-MM-DD)"),
                readOnly: true,
                onTap: _selectDate,
                validator: (val) => val!.isEmpty ? "Date required" : null,
              ),
              DropdownButtonFormField<String>(
                value: _status,
                decoration: const InputDecoration(labelText: "Status"),
                items: ["To-Do", "In Progress", "Done"].map((s) {
                  return DropdownMenuItem(value: s, child: Text(s));
                }).toList(),
                onChanged: (val) {
                  setState(() => _status = val!);
                  _saveDraft();
                },
              ),
              DropdownButtonFormField<int?>(
                value: _blockedBy,
                decoration: const InputDecoration(labelText: "Blocked By (Task ID)"),
                items: [
                  const DropdownMenuItem<int?>(value: null, child: Text("None")),
                  ...allTasks.map((t) {
                    return DropdownMenuItem(value: t.id, child: Text("${t.id}: ${t.title}"));
                  }),
                ],
                onChanged: (val) => setState(() => _blockedBy = val),
              ),
              const SizedBox(height: 30),
              taskProvider.isLoading
                  ? const Center(child: CircularProgressIndicator())
                  : ElevatedButton(
                      onPressed: _submit,
                      child: Text(widget.task == null ? "Create" : "Update"),
                    ),
            ],
          ),
        ),
      ),
    );
  }
}
