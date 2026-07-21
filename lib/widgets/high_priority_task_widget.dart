import 'package:flutter/material.dart';
import 'package:tasky/core/theme/theme_controller.dart';
import 'package:tasky/core/widgets/custom_checkbox.dart';
import 'package:tasky/core/widgets/custom_svg_picture.dart';
import 'package:tasky/models/task_model.dart';
import 'package:tasky/features/tasks/high_priority_task_screen.dart';
import 'package:tasky/widgets/app_color.dart';
import 'package:tasky/widgets/custom_text.dart';

class HighPriorityTaskWidget extends StatelessWidget {
  HighPriorityTaskWidget({
    super.key,
    required this.onTap,
    required this.tasks,
    required this.refresh,
  });

  final Function(bool?, int?) onTap;
  final Function refresh;
  final List<TaskModel> tasks;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        color: Theme.of(context).colorScheme.primaryContainer,
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.end,

        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                tasks.isEmpty
                    ? Padding(
                        padding: const EdgeInsets.only(
                          top: 8.0,
                          left: 16,
                          bottom: 50,
                        ),
                        child: CustomText(
                          text: "High Priority Tasks",
                          fontsize: 14,
                          color: AppColor.primary,
                        ),
                      )
                    : Padding(
                        padding: const EdgeInsets.only(top: 8.0, left: 16),
                        child: CustomText(
                          text: "High Priority Tasks",
                          fontsize: 14,
                          color: AppColor.primary,
                        ),
                      ),

                ListView.builder(
                  padding: EdgeInsets.zero,
                  shrinkWrap: true,
                  itemCount: tasks.where((e) => e.isHighPriority).length > 4
                      ? 4
                      : tasks.where((e) => e.isHighPriority).length,
                  itemBuilder: (context, index) {
                    final task = tasks
                        .where((e) => e.isHighPriority)
                        .toList()[index];
                    return Row(
                      children: [
                        CustomCheckBox(
                          value: task.isDone,
                          onChanged: (value) {
                            final index = tasks.indexWhere(
                              (e) => e.id == task.id,
                            );
                            onTap(value, index);
                          },
                        ),

                        Expanded(
                          child: CustomText(
                            text: task.taskname,
                            isLineThrough: task.isDone,

                            maxLine: 1,
                            style: task.isDone
                                ? Theme.of(context).textTheme.titleLarge
                                : Theme.of(context).textTheme.titleMedium,
                          ),
                        ),
                      ],
                    );
                  },
                ),
              ],
            ),
          ),
          GestureDetector(
            onTap: () async {
              await Navigator.push(
                context,
                MaterialPageRoute(builder: (c) => HighPriorityScreen()),
              );
              refresh();
            },
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Stack(
                alignment: Alignment.center,
                children: [
                  Container(
                    width: 48,
                    height: 56,
                    decoration: BoxDecoration(
                      color: Theme.of(context).colorScheme.primaryContainer,
                      shape: BoxShape.circle,
                      border: BoxBorder.all(
                        color: ThemeController.isDark()
                            ? Color(0xff6E6E6E)
                            : Color(0xffD1DAD6),
                        width: 2.5,
                      ),
                    ),
                  ),
                  CustomSvgPicture(Path: "assets/icons/rotateArrow.svg"),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
