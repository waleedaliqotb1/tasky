import 'package:flutter/material.dart';
import 'package:tasky/models/task_model.dart';
import 'package:tasky/widgets/custom_text.dart';
import 'package:tasky/core/components/task_item_widget.dart';

// ignore: must_be_immutable
class SliverTaskListWidget extends StatelessWidget {
  SliverTaskListWidget({
    super.key,
    required this.tasks,
    required this.onTap,
    required this.emptyMessage,
    required this.onDelete,
    required this.onEdit,
  });
  List<TaskModel> tasks;
  final Function(bool?, int?) onTap;
  final String emptyMessage;
  final Function(int) onDelete;
  final Function onEdit;

  @override
  Widget build(BuildContext context) {
    return tasks.isEmpty
        ? SliverToBoxAdapter(
            child: Center(
              child: CustomText(
                text: emptyMessage,
                style: Theme.of(context).textTheme.titleMedium,
              ),
            ),
          )
        : SliverPadding(
            padding: EdgeInsetsGeometry.only(bottom: 80),
            sliver: SliverList.separated(
              itemCount: tasks.length,
              itemBuilder: (context, index) {
                return Padding(
                  padding: const EdgeInsets.only(top: 10.0),
                  child: TaskItemWidget(
                    oneEdit: () => onEdit(),
                    model: tasks[index],
                    onChanged: (value) {
                      onTap(value, index);
                    },
                    onDelete: (int id) {
                      onDelete(id);
                    },
                  ),
                );
              },
              separatorBuilder: (BuildContext context, int index) {
                return const SizedBox(height: 0.5);
              },
            ),
          );
  }
}
