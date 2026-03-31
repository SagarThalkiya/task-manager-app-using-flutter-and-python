// Task data model matching the backend schema
class Task {
  final int? id;
  final String title;
  final String? description;
  final String dueDate;
  final String status;
  final int? blockedBy;
  final DateTime? createdAt;

  Task({
    this.id,
    required this.title,
    this.description,
    required this.dueDate,
    this.status = "To-Do",
    this.blockedBy,
    this.createdAt,
  });

  // Returns true if the task is blocked by another task
  bool get isBlocked => blockedBy != null;

  factory Task.fromJson(Map<String, dynamic> json) {
    return Task(
      id: json['id'],
      title: json['title'],
      description: json['description'],
      dueDate: json['due_date'],
      status: json['status'],
      blockedBy: json['blocked_by'],
      createdAt: json['created_at'] != null ? DateTime.parse(json['created_at']) : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'description': description,
      'due_date': dueDate,
      'status': status,
      'blocked_by': blockedBy,
    };
  }
}
