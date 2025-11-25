class Task {
  final String id;
  String title;
  String description;
  DateTime createdAt;
  bool isCompleted;

  Task({
    required this.id,
    required this.title,
    required this.description,
    required this.createdAt,
    this.isCompleted = false,
  });

  // Method untuk toggle status task
  void toggleCompleted() {
    isCompleted = !isCompleted;
  }

  // Method untuk update task
  void updateTask(String newTitle, String newDescription) {
    title = newTitle;
    description = newDescription;
  }
}
