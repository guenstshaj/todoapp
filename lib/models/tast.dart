// Créez un fichier task.dart ou mettez ceci dans votre main.dart
class Task {
  final String title;
  final String time;
  bool isCompleted;

  Task({
    required this.title,
    required this.time,
    this.isCompleted = false,
  });
}