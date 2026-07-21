class TaskModel {
  final int id;
  final String taskname;
  final String taskDESC;
  final bool isHighPriority;
  bool isDone;

  TaskModel({
    required this.taskname,
    required this.taskDESC,
    required this.isHighPriority,
    this.isDone = false,
    required this.id,
  });
  factory TaskModel.fromJson(Map<String, dynamic> json) {
    return TaskModel(
      id: json["id"],
      isHighPriority: json["isHighPriority"],
      taskDESC: json["taskDESC"],
      taskname: json["taskname"],
      isDone: json["isDone"] ?? false,
    );
  }
  Map<String, dynamic> toJson() {
    return {
      "taskname": taskname,
      "taskDESC": taskDESC,
      "isHighPriority": isHighPriority,
      "isDone": isDone,
      "id": id,
    };
  }
}
