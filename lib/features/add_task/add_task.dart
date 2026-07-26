import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:tasky/core/constants/storage_key.dart';
import 'package:tasky/core/services/prefrances_maneger.dart';
import 'package:tasky/core/widgets/custom_text_form_field.dart';
import 'package:tasky/models/task_model.dart';

import 'package:tasky/widgets/custom_elevatedbtn.dart';
import 'package:tasky/widgets/custom_text.dart';

class AddTask extends StatefulWidget {
  const AddTask({super.key});

  @override
  State<AddTask> createState() => _AddTaskState();
}

class _AddTaskState extends State<AddTask> {
  bool isHighPriority = true;
  TextEditingController taskNameController = TextEditingController();
  TextEditingController taskDescriptionController = TextEditingController();
  GlobalKey<FormState> _key = GlobalKey();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Padding(
          padding: const EdgeInsets.only(left: 20.0),
          child: CustomText(
            text: "New Task",
            style: Theme.of(
              context,
            ).textTheme.titleMedium?.copyWith(fontSize: 20),
          ),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16.0),
        child: Form(
          key: _key,
          child: SingleChildScrollView(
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
                Gap(250),
                CustomElevatedButton(
                  text: "Add Task",
                  onPressed: () async {
                    //{} to store data in list <map<string,dynamic>
                    if (_key.currentState!.validate()) {
                      final taskJson = PrefrancesManeger().getString(
                        StorageKey.tasks,
                      );

                      List<dynamic> listTasks =
                          []; // list <map<string,dynamic>>
                      //!taskJson have data {string}
                      if (taskJson != null) {
                        //!convert data in {taskJson} from String to dynamic
                        //! store data in list ->list<dynamic>
                        listTasks = jsonDecode(taskJson);
                      }
                      //{}
                      //now we need to convert data to Map

                      //! model to receve data
                      TaskModel model = TaskModel(
                        id: listTasks.length + 1,
                        taskname: taskNameController.text,
                        taskDESC: taskDescriptionController.text,
                        isHighPriority: isHighPriority,
                      );

                      listTasks.add(model.toJson()); //!convert to Map{tojson}
                      final taskEncode = jsonEncode(
                        listTasks,
                      ); //! from json to string
                      await PrefrancesManeger().setString(
                        StorageKey.tasks,
                        taskEncode,
                      );

                      Navigator.pop(context, true);
                    }
                  },
                  icon: Icon(Icons.add),
                  height: 40,
                  width: 400,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
