import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:tasky/core/constants/storage_key.dart';
import 'package:tasky/core/services/prefrances_maneger.dart';
import 'package:tasky/models/task_model.dart';

class HomeController with ChangeNotifier {
  List<TaskModel> tasksList = [];
  String username = '';
  String? userImagePath;
  List<TaskModel> tasks = [];
  bool isLoading = false;
  int totalTasks = 0;
  int totalDoneTasks = 0;
  double percent = 0;

  void init() {
    laodname();
    loadtask();
  }

  void laodname() async {
    username = PrefrancesManeger().getString(StorageKey.username) ?? "";
    userImagePath = PrefrancesManeger().getString(StorageKey.userImage);
    notifyListeners();
  }

  void loadtask() async {
    isLoading = true;

    await Future.delayed(Duration(milliseconds: 400));
    final finaltask = PrefrancesManeger().getString(StorageKey.tasks);
    if (finaltask != null) {
      final taskAfterDecode = jsonDecode(finaltask) as List<dynamic>;
      totalDoneTasks = tasks.where((e) => e.isDone).length;

      tasks = taskAfterDecode.map((element) {
        return TaskModel.fromJson(element);
      }).toList();
      // highPriorityTasks = tasks.where((e) => e.isHighPriority).toList();
    }
    calculatePercent();
    isLoading = false;
    notifyListeners();
  }

  void calculatePercent() {
    totalTasks = tasks.length;
    totalDoneTasks = tasks.where((e) => e.isDone).length;
    percent = totalTasks == 0 ? 0 : totalDoneTasks / totalTasks;
  }

  void doneTask(bool? value, int? index) async {
    tasks[index!].isDone = value ?? false;
    calculatePercent();
    notifyListeners();
    final updatedTask = tasks.map((element) => element.toJson()).toList();

    await PrefrancesManeger().setString(
      StorageKey.tasks,
      jsonEncode(updatedTask),
    );
  }

  deleteTask(int id) async {
    tasks.removeWhere((task) => task.id == id);
    calculatePercent();
    notifyListeners();

    final updatedTask = tasks.map((element) => element.toJson()).toList();
    await PrefrancesManeger().setString(
      StorageKey.tasks,
      jsonEncode(updatedTask),
    );
  }
}
