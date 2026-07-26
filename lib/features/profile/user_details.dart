import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:tasky/core/constants/storage_key.dart';
import 'package:tasky/core/services/prefrances_maneger.dart';
import 'package:tasky/core/widgets/custom_text_form_field.dart';
import 'package:tasky/widgets/custom_elevatedbtn.dart';
import 'package:tasky/widgets/custom_text.dart';

class UserDetails extends StatefulWidget {
  UserDetails({
    super.key,
    required this.username,
    required this.motivationQuote,
  });
  final String username;
  final String? motivationQuote;
  @override
  State<UserDetails> createState() => _UserDetailsState();
}

class _UserDetailsState extends State<UserDetails> {
  late final TextEditingController userNameController;
  late final TextEditingController motivationQuoteController;
  GlobalKey<FormState> _key = GlobalKey();

  @override
  void initState() {
    super.initState();
    userNameController = TextEditingController(text: widget.username);
    motivationQuoteController = TextEditingController(
      text: widget.motivationQuote,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: CustomText(text: "User Details", fontsize: 20)),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _key,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CustomText(text: "User Name"),
              Gap(10),
              CustomTextFormField(
                isValidator: true,
                controller: userNameController,
                validMessage: "please , Enter your name",
                hintText: "Waleed ALi",
              ),
              Gap(20),
              CustomText(text: "Motivation Quote"),
              Gap(10),
              CustomTextFormField(
                isValidator: false,
                controller: motivationQuoteController,
                hintText: "One task at a time. One step closer.",
                maxLine: 5,
              ),
              Spacer(),
              CustomElevatedButton(
                text: "Save Changes",
                onPressed: () async {
                  if (_key.currentState!.validate()) {
                    await PrefrancesManeger().setString(
                      StorageKey.username,
                      userNameController.text,
                    );
                    await PrefrancesManeger().setString(
                      StorageKey.motivationQuote,
                      motivationQuoteController.text,
                    );

                    Navigator.pop(context, true);
                  }
                },
                width: 343,
                height: 40,
              ),
              Gap(15),
            ],
          ),
        ),
      ),
    );
  }
}
