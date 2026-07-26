import 'dart:io';
import 'package:flutter/material.dart';

import 'package:gap/gap.dart';
import 'package:provider/provider.dart';

import 'package:tasky/core/widgets/custom_svg_picture.dart';
import 'package:tasky/features/home/home_controller.dart';

import 'package:tasky/features/add_task/add_task.dart';

import 'package:tasky/features/home/components/archived_task_widget.dart';
import 'package:tasky/widgets/custom_elevatedbtn.dart';
import 'package:tasky/widgets/custom_text.dart';
import 'package:tasky/features/home/components/high_priority_task_widget.dart';
import 'package:tasky/features/home/components/sliver_task_list_widget%20.dart';

class Home extends StatelessWidget {
  const Home({super.key});
  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider<HomeController>(
      create: (context) => HomeController()..init(),
      child: Consumer<HomeController>(
        builder: (context, value, child) {
          final controller = context.read<HomeController>();
          return Scaffold(
            floatingActionButton: CustomElevatedButton(
              text: "Add New Task",
              onPressed: () async {
                final bool? result = await Navigator.push(
                  context,
                  MaterialPageRoute(builder: (c) => AddTask()),
                );
                if (result != null && result) {
                  controller.loadtask();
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
                              backgroundImage: value.userImagePath == null
                                  ? AssetImage("assets/images/profile.png")
                                  : FileImage(File(value.userImagePath!)),
                              backgroundColor: Colors.transparent,
                            ),
                            Gap(10),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                CustomText(
                                  text: "Good Evening ,${value.username}",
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
                                  style: Theme.of(context).textTheme.bodyMedium!
                                      .copyWith(fontSize: 32),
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
                          percent: value.percent,
                          totalDoneTasks: value.totalDoneTasks,
                          totalTasks: value.totalTasks,
                        ),
                        Gap(8),
                        //todo High Priority TaskWidget
                        HighPriorityTaskWidget(
                          refresh: value.loadtask,
                          tasks: value.tasks,
                          onTap: (bool? value, int? index) {
                            controller.doneTask(value, index);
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
                controller.isLoading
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
                          onEdit: () => controller.loadtask(),
                          onDelete: (id) {
                            controller.deleteTask(id);
                          },
                          emptyMessage: "No Data",
                          tasks: value.tasks,
                          onTap: (value, index) {
                            controller.doneTask(value, index);
                          },
                        ),
                      ),
              ],
            ),
          );
        },
      ),
    );
  }
}
