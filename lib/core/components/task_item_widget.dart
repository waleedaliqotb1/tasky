import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:tasky/core/constants/storage_key.dart';
import 'package:tasky/core/enums/task_item_actions_enum.dart';
import 'package:tasky/core/services/prefrances_maneger.dart';
import 'package:tasky/core/theme/theme_controller.dart';
import 'package:tasky/core/widgets/custom_checkbox.dart';
import 'package:tasky/core/widgets/custom_text_form_field.dart';
import 'package:tasky/models/task_model.dart';
import 'package:tasky/widgets/custom_text.dart';

class TaskItemWidget extends StatelessWidget {
  const TaskItemWidget({
    super.key,
    required this.model,
    required this.onChanged,
    required this.onDelete,
    required this.oneEdit,
  });
  final TaskModel model;
  final Function(bool? value) onChanged;
  final Function(int id) onDelete;
  final Function oneEdit;
  @override
  Widget build(BuildContext context) {
    return Container(
      alignment: Alignment.center,
      width: double.infinity,
      height: 56,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        color: Theme.of(context).colorScheme.primaryContainer,
        border: Border.all(
          color: ThemeController.isDark()
              ? Colors.transparent
              : Color(0xffD1DAD6),
        ),
      ),
      child: Row(
        children: [
          CustomCheckBox(value: model.isDone, onChanged: onChanged),

          Expanded(
            child: Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CustomText(
                    text: model.taskname,
                    isLineThrough: model.isDone,
                    overFlow: TextOverflow.ellipsis,
                    maxLine: 1,
                    style: model.isDone
                        ? Theme.of(context).textTheme.titleLarge
                        : Theme.of(context).textTheme.titleMedium,
                  ),
                  if (model.taskDESC.isNotEmpty)
                    CustomText(
                      text: model.taskDESC,
                      maxLine: 1,
                      fontsize: 13,
                      overFlow: TextOverflow.ellipsis,
                      isLineThrough: model.isDone,
                      style: model.isDone
                          ? Theme.of(context).textTheme.bodySmall?.copyWith(
                              decoration: TextDecoration.lineThrough,
                              color: Color(0xff6A6A6A),
                            )
                          : Theme.of(context).textTheme.bodyMedium,
                    ),
                ],
              ),
            ),
          ),
          PopupMenuButton<TaskItemActionsEnum>(
            onSelected: (value) async {
              switch (value) {
                case TaskItemActionsEnum.markAsDone:
                  if (model.isDone) {
                    onChanged(false);
                  } else {
                    onChanged(true);
                  }

                case TaskItemActionsEnum.edit:
                  final result = await _showBottomSheet(context, model);
                  if (result == true) {
                    oneEdit();
                  }
                case TaskItemActionsEnum.delete:
                  await _showAlertDialog(context);
              }
            },
            icon: Icon(
              Icons.more_vert,
              color: ThemeController.isDark()
                  ? (model.isDone ? Color(0xffA0A0A0) : Color(0xffC6C6C6))
                  : (model.isDone ? Color(0xff6A6A6A) : Color(0xff3A4640)),
            ),
            itemBuilder: (context) => [
              ...TaskItemActionsEnum.values.map((e) {
                return PopupMenuItem(value: e, child: Text(e.name));
              }),
            ],
          ),
        ],
      ),
    );
  }

  _showAlertDialog(context) {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text("Delete Task"),
          content: Text("Are You Sure you want to delete task"),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: Text("Cancel"),
            ),
            TextButton(
              onPressed: () {
                Navigator.pop(context);
                onDelete(model.id);
              },
              style: TextButton.styleFrom(foregroundColor: Colors.red),
              child: Text("Delete"),
            ),
          ],
        );
      },
    );
  }

  Future<bool?> _showBottomSheet(BuildContext context, TaskModel model) {
    TextEditingController taskNameController = TextEditingController(
      text: model.taskname,
    );
    TextEditingController taskDescriptionController = TextEditingController(
      text: model.taskDESC,
    );
    GlobalKey<FormState> key = GlobalKey<FormState>();
    bool isHighPriority = model.isHighPriority;
    return showModalBottomSheet<bool>(
      context: context,
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setState) {
            return Form(
              key: key,
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Gap(10),
                    CustomText(
                      text: "Task Name",
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                    Gap(10),
                    CustomTextFormField(
                      isValidator: true,
                      controller: taskNameController,
                      validMessage: "please,Enter your name",
                      hintText: "Finish UI design for login screen",
                    ),
                    Gap(20),
                    CustomText(
                      text: "Task Description",
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                    Gap(10),
                    CustomTextFormField(
                      isValidator: false,
                      controller: taskDescriptionController,
                      hintText:
                          "Finish onboarding UI and hand off to devs by Thursday.",
                      maxLine: 5,
                    ),
                    Gap(24),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        CustomText(
                          text: "High Priority",
                          style: Theme.of(context).textTheme.titleMedium,
                        ),
                        Switch(
                          value: isHighPriority,
                          onChanged: (value) {
                            setState(() {
                              isHighPriority = value;
                            });
                          },
                        ),
                      ],
                    ),

                    Spacer(),
                    ElevatedButton.icon(
                      style: ElevatedButton.styleFrom(
                        fixedSize: Size(MediaQuery.of(context).size.width, 40),
                      ),
                      onPressed: () async {
                        if (key.currentState?.validate() ?? false) {
                          final taskJson = PrefrancesManeger().getString(
                            StorageKey.tasks,
                          );
                          List<dynamic> listTasks = [];
                          if (taskJson != null) {
                            listTasks = jsonDecode(taskJson);
                          }
                          TaskModel newmodel = TaskModel(
                            taskname: taskNameController.text,
                            taskDESC: taskDescriptionController.text,
                            isHighPriority: isHighPriority,
                            id: model.id,
                            isDone: model.isDone,
                          );
                          final item = listTasks.firstWhere(
                            (e) => e['id'] == model.id,
                          );
                          final int index = listTasks.indexOf(item);
                          listTasks[index] = newmodel.toJson();
                          final taskEncode = jsonEncode(listTasks);
                          await PrefrancesManeger().setString(
                            StorageKey.tasks,
                            taskEncode,
                          );
                          Navigator.of(context).pop(true);
                        }
                      },
                      label: Text("Edit"),
                      icon: Icon(Icons.edit),
                    ),
                  ],
                ),
              ),
            );
          },
        );
      },
    );
  }
}
