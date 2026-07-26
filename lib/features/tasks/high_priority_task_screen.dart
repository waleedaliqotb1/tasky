import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:tasky/core/constants/storage_key.dart';

import 'package:tasky/core/services/prefrances_maneger.dart';
import 'package:tasky/models/task_model.dart';
import 'package:tasky/widgets/custom_text.dart';
import 'package:tasky/core/components/task_List_widget.dart';

class HighPriorityScreen extends StatefulWidget {
  const HighPriorityScreen({super.key});

  @override
  State<HighPriorityScreen> createState() => _HighPriorityScreenState();
}

class _HighPriorityScreenState extends State<HighPriorityScreen> {
  List<TaskModel> HighPriorityTasks = [];
  bool isLoading = false;
  @override
  void initState() {
    super.initState();
    _laodtask();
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
        HighPriorityTasks = taskAfterDecode
            .map((element) {
              return TaskModel.fromJson(element);
            })
            .where((element) => element.isHighPriority)
            .toList();
        HighPriorityTasks = HighPriorityTasks.reversed.toList();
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
        backgroundColor: Colors.black,
        iconTheme: IconThemeData(color: Colors.white),
        title: Padding(
          padding: const EdgeInsets.all(16),
          child: CustomText(text: "High Priority Tasks", fontsize: 20),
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
                  tasks: HighPriorityTasks,
                  onTap: (value, index) async {
                    setState(() {
                      HighPriorityTasks[index!].isDone = value ?? false;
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
                        (e) => e.id == HighPriorityTasks[index!].id,
                      );

                      if (newIndex != -1) {
                        allDataList[newIndex] = HighPriorityTasks[index!];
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
