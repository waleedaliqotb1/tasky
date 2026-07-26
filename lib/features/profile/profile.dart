import 'dart:io';

import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:image_picker/image_picker.dart';
import 'package:path_provider/path_provider.dart';
import 'package:tasky/core/constants/storage_key.dart';
import 'package:tasky/core/services/prefrances_maneger.dart';
import 'package:tasky/core/theme/theme_controller.dart';
import 'package:tasky/core/widgets/custom_svg_picture.dart';
import 'package:tasky/features/tasks/task_screen.dart';
import 'package:tasky/features/profile/user_details.dart';
import 'package:tasky/features/welcome/welcome_screen.dart';

import 'package:tasky/widgets/custom_text.dart';

class Profile extends StatefulWidget {
  const Profile({super.key});

  @override
  State<Profile> createState() => _ProfileState();
}

class _ProfileState extends State<Profile> {
  String username = "";
  String? motivationQuote;
  String? userImagePath;

  @override
  void initState() {
    super.initState();
    _loadData();
  }

  void _loadData() async {
    setState(() {
      username = PrefrancesManeger().getString(StorageKey.username) ?? "";
      motivationQuote = PrefrancesManeger().getString(
        StorageKey.motivationQuote,
      );
      userImagePath = PrefrancesManeger().getString(StorageKey.userImage);

      isLoading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Padding(
          padding: const EdgeInsets.only(left: 16.0),
          child: CustomText(
            text: "My profile",
            style: Theme.of(
              context,
            ).textTheme.titleMedium?.copyWith(fontSize: 20),
          ),
        ),
      ),

      body: Center(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16.0),
          child: Column(
            children: [
              Stack(
                alignment: Alignment.bottomRight,
                children: [
                  CircleAvatar(
                    backgroundImage: userImagePath == null
                        ? AssetImage("assets/images/profile.png")
                        : FileImage(File(userImagePath!)),
                    radius: 60,
                    backgroundColor: Colors.transparent,
                  ),
                  GestureDetector(
                    onTap: () async {
                      showImageSourceDialog(context, (XFile file) {
                        setState(() {
                          _saveImage(file);
                          userImagePath = file.path;
                        });
                      });
                    },
                    child: Container(
                      width: 45,
                      height: 45,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(100),
                        color: Theme.of(context).colorScheme.primaryContainer,
                      ),
                      child: Icon(Icons.camera_alt, size: 26),
                    ),
                  ),
                ],
              ),
              Gap(8),
              CustomText(
                text: username,
                style: Theme.of(
                  context,
                ).textTheme.titleMedium?.copyWith(fontSize: 25),
              ),
              CustomText(
                text: motivationQuote ?? "One task at a time. One step closer.",
                style: Theme.of(
                  context,
                ).textTheme.bodySmall!.copyWith(fontSize: 14),
                color: Color(0xff3A4640),
              ),
              Gap(24),
              Align(
                alignment: Alignment.topLeft,
                child: CustomText(
                  text: "Profile Info",
                  style: Theme.of(
                    context,
                  ).textTheme.titleMedium?.copyWith(fontSize: 25),
                ),
              ),
              Gap(20),
              ListTile(
                onTap: () async {
                  final result = await Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) {
                        return UserDetails(
                          username: username,
                          motivationQuote: motivationQuote,
                        );
                      },
                    ),
                  );
                  if (result == true) {
                    _loadData();
                  }
                },
                contentPadding: EdgeInsets.zero,
                leading: CustomSvgPicture(Path: "assets/icons/profile.svg"),
                title: CustomText(
                  text: "User Details",
                  style: Theme.of(context).textTheme.titleMedium,
                ),
                trailing: Icon(Icons.arrow_forward),
              ),

              Divider(
                color: ThemeController.isDark()
                    ? Color(0xff6E6E6E)
                    : Color(0xffD1DAD6),
              ),
              ListTile(
                contentPadding: EdgeInsets.zero,
                leading: CustomSvgPicture(Path: "assets/icons/moon.svg"),

                title: CustomText(
                  text: "Dark Mode",
                  style: Theme.of(context).textTheme.titleMedium,
                ),
                trailing: ValueListenableBuilder(
                  valueListenable: ThemeController.themeNotifier,
                  builder: (BuildContext context, value, Widget? child) {
                    return Switch(
                      value: value == ThemeMode.dark,
                      onChanged: (value) async {
                        ThemeController.toggleTheme();
                      },
                    );
                  },
                ),
              ),

              Divider(
                color: ThemeController.isDark()
                    ? Color(0xff6E6E6E)
                    : Color(0xffD1DAD6),
              ),
              ListTile(
                onTap: () async {
                  PrefrancesManeger().remove(StorageKey.username);
                  PrefrancesManeger().remove(StorageKey.motivationQuote);
                  PrefrancesManeger().remove(StorageKey.tasks);
                  Navigator.pushAndRemoveUntil(
                    context,
                    MaterialPageRoute(builder: (c) => WelcomeScreen()),
                    (Route<dynamic> route) => false,
                  );
                },
                contentPadding: EdgeInsets.zero,
                leading: CustomSvgPicture(Path: "assets/icons/log out.svg"),
                title: CustomText(
                  text: "Log Out",
                  style: Theme.of(context).textTheme.titleMedium,
                ),
                trailing: Icon(Icons.arrow_forward),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _saveImage(XFile file) async {
    // انشاء ملف جديد يحفظ فيه نسخه من كل صوره يضعها المستخدم
    final appDir = await getApplicationDocumentsDirectory();
    final newFile = await File(file.path).copy('${appDir.path}/ ${file.name}');
    await PrefrancesManeger().setString(StorageKey.userImage, newFile.path);
  }
}

void showImageSourceDialog(BuildContext context, Function(XFile) selectedFile) {
  showDialog(
    context: context,
    builder: (context) {
      return SimpleDialog(
        title: Text(
          "Choose Image Source",
          style: Theme.of(context).textTheme.titleMedium,
        ),
        children: [
          SimpleDialogOption(
            onPressed: () async {
              Navigator.pop(context);
              XFile? image = await ImagePicker().pickImage(
                source: ImageSource.camera,
              );
              if (image != null) {
                selectedFile(image);
              }
            },
            padding: EdgeInsets.all(16),
            child: Row(
              children: [
                Icon(Icons.camera_alt),
                Gap(10),
                Text("Camera", style: Theme.of(context).textTheme.titleSmall),
              ],
            ),
          ),
          SimpleDialogOption(
            onPressed: () async {
              Navigator.pop(context);
              XFile? image = await ImagePicker().pickImage(
                source: ImageSource.gallery,
              );
              if (image != null) {
                selectedFile(image);
              }
            },
            padding: EdgeInsets.all(16),
            child: Row(
              children: [
                Icon(Icons.photo_library),
                Gap(10),
                Text("Gallery", style: Theme.of(context).textTheme.titleSmall),
              ],
            ),
          ),
        ],
      );
    },
  );
}
