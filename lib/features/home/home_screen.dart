import 'dart:convert';
import 'dart:io';
import 'package:flutter/material.dart';

import 'package:gap/gap.dart';
import 'package:tasky/core/constants/storage_key.dart';

import 'package:tasky/core/services/prefrances_maneger.dart';
import 'package:tasky/core/widgets/custom_svg_picture.dart';
import 'package:tasky/models/task_model.dart';
import 'package:tasky/features/add_task/add_task.dart';

import 'package:tasky/features/home/components/archived_task_widget.dart';
import 'package:tasky/widgets/custom_elevatedbtn.dart';
import 'package:tasky/widgets/custom_text.dart';
import 'package:tasky/features/home/components/high_priority_task_widget.dart';
import 'package:tasky/features/home/components/sliver_task_list_widget%20.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  String username = '';
  String? userImagePath;
  List<TaskModel> tasks = [];
  bool isLoading = false;
  int totalTasks = 0;
  int totalDoneTasks = 0;
  double percent = 0;
  @override
  void initState() {
    super.initState();
    _laodname();
    _loadtask();
  }

  void _laodname() async {
    setState(() {
      username = PrefrancesManeger().getString(StorageKey.username) ?? "";
      userImagePath = PrefrancesManeger().getString('user_image');
    });
  }

  void _loadtask() async {
    setState(() {
      isLoading = true;
    });
    await Future.delayed(Duration(milliseconds: 400));
    final finaltask = PrefrancesManeger().getString("tasks");
    if (finaltask != null) {
      final taskAfterDecode = jsonDecode(finaltask) as List<dynamic>;
      totalTasks = tasks.length;
      totalDoneTasks = tasks.where((e) => e.isDone).length;

      setState(() {
        tasks = taskAfterDecode.map((element) {
          return TaskModel.fromJson(element);
        }).toList();
        // highPriorityTasks = tasks.where((e) => e.isHighPriority).toList();
        _calculatePercent();
      });
    }
    setState(() {
      isLoading = false;
    });
  }

  void _calculatePercent() {
    totalTasks = tasks.length;
    totalDoneTasks = tasks.where((e) => e.isDone).length;
    percent = totalTasks == 0 ? 0 : totalDoneTasks / totalTasks;
  }

  void _doneTask(bool? value, int? index) async {
    setState(() {
      tasks[index!].isDone = value ?? false;
      _calculatePercent();
    });
    final updatedTask = tasks.map((element) => element.toJson()).toList();

    await PrefrancesManeger().setString('tasks', jsonEncode(updatedTask));
  }

  _deleteTask(int id) async {
    setState(() {
      tasks.removeWhere((task) => task.id == id);
      _calculatePercent();
    });

    final updatedTask = tasks.map((element) => element.toJson()).toList();
    await PrefrancesManeger().setString('tasks', jsonEncode(updatedTask));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButton: CustomElevatedButton(
        text: "Add New Task",
        onPressed: () async {
          final bool? result = await Navigator.push(
            context,
            MaterialPageRoute(builder: (c) => AddTask()),
          );
          if (result != null && result) {
            _loadtask();
          }
        },
        icon: Icon(Icons.add),
        height: 40,
        width: 180,
      ),
      body: CustomScrollView(
        slivers: [
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                children: [
                  Gap(10),
                  Row(
                    children: [
                      CircleAvatar(
                        backgroundImage: userImagePath == null
                            ? AssetImage("assets/images/profile.png")
                            : FileImage(File(userImagePath!)),
                        backgroundColor: Colors.transparent,
                      ),
                      Gap(10),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          CustomText(
                            text: "Good Evening ,${username}",
                            style: Theme.of(
                              context,
                            ).textTheme.bodySmall!.copyWith(fontSize: 16),
                          ),
                          CustomText(
                            text: "One task at a time.One step\ncloser.",
                            style: Theme.of(
                              context,
                            ).textTheme.bodySmall!.copyWith(fontSize: 14),
                            color: Color(0xff3A4640),
                          ),
                        ],
                      ),
                    ],
                  ),
                  Gap(16),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      CustomText(
                        text: "Yuhuu ,Your work Is",
                        style: Theme.of(
                          context,
                        ).textTheme.bodyMedium!.copyWith(fontSize: 32),
                      ),
                      Row(
                        children: [
                          CustomText(
                            text: "almost done !  ",
                            style: Theme.of(
                              context,
                            ).textTheme.bodyMedium!.copyWith(fontSize: 32),
                          ),
                          CustomSvgPicture.withOutColor(
                            Path: "assets/images/hand.svg",
                          ),
                        ],
                      ),
                    ],
                  ),
                  Gap(16),
                  //todo Archived Tasks Widget
                  ArchivedTasksWidget(
                    percent: percent,
                    totalDoneTasks: totalDoneTasks,
                    totalTasks: totalTasks,
                  ),
                  Gap(8),
                  //todo High Priority TaskWidget
                  HighPriorityTaskWidget(
                    refresh: _loadtask,
                    tasks: tasks,
                    onTap: (bool? value, int? index) {
                      _doneTask(value, index);
                    },
                  ),
                  Gap(10),
                  Align(
                    alignment: AlignmentGeometry.bottomStart,
                    child: CustomText(
                      text: "My Tasks",
                      style: Theme.of(
                        context,
                      ).textTheme.titleMedium?.copyWith(fontSize: 25),
                    ),
                  ),
                ],
              ),
            ),
          ),
          isLoading
              ? SliverToBoxAdapter(
                  child: const Center(
                    child: SizedBox(
                      width: 35,
                      height: 35,
                      child: CircularProgressIndicator(
                        color: Colors.white,
                        strokeWidth: 3,
                      ),
                    ),
                  ),
                )
              : SliverPadding(
                  padding: EdgeInsets.symmetric(horizontal: 16),
                  sliver: SliverTaskListWidget(
                    onEdit: () => _loadtask(),
                    onDelete: (id) {
                      _deleteTask(id);
                    },
                    emptyMessage: "No Data",
                    tasks: tasks,
                    onTap: (value, index) {
                      _doneTask(value, index);
                    },
                  ),
                ),
        ],
      ),
    );
  }
}
