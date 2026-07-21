import 'dart:math';

import 'package:flutter/material.dart';
import 'package:tasky/widgets/app_color.dart';
import 'package:tasky/widgets/custom_text.dart';

class ArchivedTasksWidget extends StatelessWidget {
  ArchivedTasksWidget({
    super.key,
    required this.totalTasks,
    required this.totalDoneTasks,
    required this.percent,
  });
  final int totalTasks;
  final int totalDoneTasks;
  final double percent;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: 72,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        color: Theme.of(context).colorScheme.primaryContainer,
      ),
      child: Padding(
        padding: const EdgeInsets.all(14.0),
        child: Row(
          children: [
            Column(
              children: [
                CustomText(
                  text: "Achieved Tasks",
                  style: Theme.of(
                    context,
                  ).textTheme.labelMedium!.copyWith(fontSize: 14),
                ),
                CustomText(
                  text: "$totalDoneTasks Out of $totalTasks Done",
                  style: Theme.of(
                    context,
                  ).textTheme.labelMedium!.copyWith(fontSize: 14),
                ),
              ],
            ),
            Spacer(),
            Stack(
              alignment: Alignment.center,
              children: [
                SizedBox(
                  width: 48,
                  height: 48,
                  child: Transform.rotate(
                    angle: -pi / 2,
                    child: CircularProgressIndicator(
                      value: percent,
                      backgroundColor: Color(0xff6D6D6D),
                      // color: AppColor.primary,
                      valueColor: AlwaysStoppedAnimation(AppColor.primary),
                      strokeWidth: 4,
                    ),
                  ),
                ),
                CustomText(
                  text: "${(percent * 100).toInt()}%",
                  style: Theme.of(
                    context,
                  ).textTheme.bodySmall!.copyWith(fontSize: 16),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
