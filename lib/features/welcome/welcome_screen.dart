import 'package:flutter/material.dart';
import 'package:tasky/core/constants/storage_key.dart';
import 'package:tasky/core/services/prefrances_maneger.dart';
import 'package:tasky/core/widgets/custom_svg_picture.dart';
import 'package:tasky/core/widgets/custom_text_form_field.dart';
import 'package:tasky/features/navigation/main_screen.dart';
import 'package:tasky/widgets/custom_text.dart';

class WelcomeScreen extends StatelessWidget {
  WelcomeScreen({super.key});
  final TextEditingController controller = TextEditingController();
  final GlobalKey<FormState> _key = GlobalKey();
  Future<void> savename() async {
    await PrefrancesManeger().setString(StorageKey.username, controller.text);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: SingleChildScrollView(
              child: Form(
                key: _key,
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        CustomSvgPicture.withOutColor(
                          Path: "assets/images/Vector.svg",
                        ),
                        SizedBox(width: 16),
                        Text(
                          "Tasky",
                          style: Theme.of(context).textTheme.displaySmall,
                        ),
                      ],
                    ),
                    SizedBox(height: 118),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          "Welcome To Tasky",
                          style: Theme.of(context).textTheme.displaySmall,
                        ),
                        SizedBox(width: 8),

                        CustomSvgPicture.withOutColor(
                          Path: "assets/images/hand.svg",
                          width: 28,
                          height: 28,
                        ),
                      ],
                    ),
                    Text(
                      "Your productivity journey starts here.",
                      style: Theme.of(
                        context,
                      ).textTheme.displaySmall?.copyWith(fontSize: 16),
                    ),
                    SizedBox(height: 24),
                    CustomSvgPicture.withOutColor(
                      Path: "assets/images/pana.svg",
                      width: 215,
                      height: 200,
                    ),

                    SizedBox(height: 50),
                    Align(
                      alignment: AlignmentGeometry.centerLeft,
                      child: Text(
                        "Full Name",
                        textAlign: TextAlign.left,
                        style: Theme.of(context).textTheme.bodySmall,
                      ),
                    ),
                    SizedBox(height: 8),
                    CustomTextFormField(
                      controller: controller,
                      isValidator: true,
                      validMessage: "please,Enter your name",
                      hintText: "e.g. Waleed Ali",
                    ),
                    SizedBox(height: 20),
                    ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Color(0xff15B86C),
                        foregroundColor: Colors.white,
                        fixedSize: Size(343, 40),
                      ),
                      onPressed: () async {
                        if (_key.currentState!.validate()) {
                          await savename();
                          Navigator.pushReplacement(
                            context,
                            MaterialPageRoute(builder: (c) => MainScreen()),
                          );
                        } else {
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              backgroundColor: Colors.grey,
                              content: CustomText(
                                text: "please,Enter your name",
                              ),
                            ),
                          );
                        }
                      },
                      child: Text(
                        "Let’s Get Started",
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
