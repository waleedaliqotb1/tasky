import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:tasky/core/constants/storage_key.dart';
import 'package:tasky/core/services/prefrances_maneger.dart';
import 'package:tasky/models/task_model.dart';
import 'package:tasky/widgets/custom_text.dart';
import 'package:tasky/core/components/task_List_widget.dart';

class Complete extends StatefulWidget {
  const Complete({super.key});

  @override
  State<Complete> createState() => _CompleteState();
}

List<TaskModel> completeTasks = [];
bool isLoading = false;

class _CompleteState extends State<Complete> {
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
        completeTasks = taskAfterDecode
            .map((element) {
              return TaskModel.fromJson(element);
            })
            .where((element) => element.isDone)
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
          padding: const EdgeInsets.all(16),
          child: CustomText(
            text: "Completed Tasks",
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
                  onEdit: () {
                    _laodtask();
                  },
                  onDlete: (int? id) {
                    _deleteTask(id);
                  },
                  emptyMessage: "No Task Found",
                  tasks: completeTasks,
                  onTap: (value, index) async {
                    setState(() {
                      completeTasks[index!].isDone = value ?? false;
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
                        (e) => e.id == completeTasks[index!].id,
                      );

                      if (newIndex != -1) {
                        allDataList[newIndex] = completeTasks[index!];
                        await PrefrancesManeger().setString(
                          StorageKey.tasks,
                          jsonEncode(
                            allDataList
                                .map((element) => element.toJson())
                                .toList(),
                          ),
                        );
                      }

                      _laodtask();
                    }
                  },
                ),
              ),
      ),
    );
  }
}
