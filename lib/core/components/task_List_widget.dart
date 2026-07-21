import 'package:flutter/material.dart';
import 'package:tasky/models/task_model.dart';
import 'package:tasky/widgets/custom_text.dart';
import 'package:tasky/core/components/task_item_widget.dart';

// ignore: must_be_immutable
class TaskListWidget extends StatelessWidget {
  TaskListWidget({
    super.key,
    required this.tasks,
    required this.onTap,
    required this.onDlete,
    required this.emptyMessage,
    required this.onEdit,
  });
  List<TaskModel> tasks;
  final Function(bool?, int?) onTap;
  final String emptyMessage;
  final Function(int?) onDlete;
  final Function onEdit;
  @override
  Widget build(BuildContext context) {
    return tasks.isEmpty
        ? Center(
            child: CustomText(
              text: emptyMessage,
              style: Theme.of(context).textTheme.titleMedium,
            ),
          )
        : ListView.builder(
            physics: NeverScrollableScrollPhysics(),
            shrinkWrap: true,
            padding: const EdgeInsets.only(bottom: 60),
            itemCount: tasks.length,
            itemBuilder: (context, index) {
              return Padding(
                padding: const EdgeInsets.only(top: 10.0),
                child: TaskItemWidget(
                  oneEdit: () => onEdit(),
                  onDelete: (id) {
                    onDlete(id);
                  },
                  model: tasks[index],
                  onChanged: (value) {
                    onTap(value, index);
                  },
                ),
              );
            },
          );
  }
}
