import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:tasky/core/constants/storage_key.dart';

import 'package:tasky/core/services/prefrances_maneger.dart';
import 'package:tasky/models/task_model.dart';
import 'package:tasky/widgets/custom_text.dart';
import 'package:tasky/core/components/task_List_widget.dart';

class TodoScreen extends StatefulWidget {
  const TodoScreen({super.key});

  @override
  State<TodoScreen> createState() => _TodoScreenState();
}

List<TaskModel> toDoTask = [];
bool isLoading = false;

class _TodoScreenState extends State<TodoScreen> {
  @override
  void initState() {
    _laodtask();
    super.initState();
  }

  void _laodtask() async {
    setState(() {
      isLoading = true;
    });
    await Future.delayed(Duration(milliseconds: 400));

    final finaltask = PrefrancesManeger().getString(StorageKey.tasks);
    if (finaltask != null) {
      final taskAfterDecode = jsonDecode(finaltask) as List<dynamic>;

      setState(() {
        //! from List<dynamic> to List<map<String,dynamic>> with filteration
        toDoTask = taskAfterDecode
            .map((element) {
              return TaskModel.fromJson(element);
            })
            .where((element) => element.isDone == false)
            .toList();
      });
    }
    setState(() {
      isLoading = false;
    });
  }

  _deleteTask(int? id) async {
    if (id == null) return;

    final data = PrefrancesManeger().getString(StorageKey.tasks);

    if (data == null) return;

    List<TaskModel> allTasks = (jsonDecode(data) as List)
        .map((e) => TaskModel.fromJson(e))
        .toList();

    allTasks.removeWhere((task) => task.id == id);

    await PrefrancesManeger().setString(
      StorageKey.tasks,
      jsonEncode(allTasks.map((e) => e.toJson()).toList()),
    );

    _laodtask();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Padding(
          padding: const EdgeInsets.all(16.0),
          child: CustomText(
            text: "To Do Tasks",
            style: Theme.of(
              context,
            ).textTheme.titleMedium?.copyWith(fontSize: 20),
          ),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16.0),
        child: isLoading
            ? const Center(
                child: SizedBox(
                  width: 35,
                  height: 35,
                  child: CircularProgressIndicator(
                    color: Colors.white,
                    strokeWidth: 3,
                  ),
                ),
              )
            : Padding(
                padding: const EdgeInsets.only(top: 2),
                child: TaskListWidget(
                  onEdit: () => _laodtask(),
                  onDlete: (int? id) {
                    _deleteTask(id);
                  },
                  emptyMessage: "No Task Found",
                  tasks: toDoTask,
                  onTap: (value, index) async {
                    setState(() {
                      toDoTask[index!].isDone = value ?? false;
                    });

                    final allData = PrefrancesManeger().getString(
                      StorageKey.tasks,
                    );
                    if (allData != null) {
                      List<TaskModel> allDataList =
                          (jsonDecode(allData) as List)
                              .map((element) => TaskModel.fromJson(element))
                              .toList();
                      final newIndex = allDataList.indexWhere(
                        (e) => e.id == toDoTask[index!].id,
                      );
                      allDataList[newIndex] = toDoTask[index!];
                      await PrefrancesManeger().setString(
                        StorageKey.tasks,
                        jsonEncode(allDataList),
                      );
                      _laodtask();
                    }
                  },
                ),
              ),
      ),
    );
  }
}
