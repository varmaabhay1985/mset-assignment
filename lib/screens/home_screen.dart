import 'package:flutter/material.dart';
import 'package:mset_application_app/resources/color_manager.dart';
import 'package:mset_application_app/resources/strings_manager.dart';
import 'package:mset_application_app/resources/styles_manager.dart';
import 'package:mset_application_app/screens/pull_output_screen.dart';
import 'package:mset_application_app/services/accesibility_feature_service.dart';
import 'package:mset_application_app/services/github_pull_api_service.dart';
import 'package:mset_application_app/utils/shared_perfs_util.dart';
import 'package:mset_application_app/utils/validator_utils.dart';
import 'package:mset_application_app/widgets/get_button_widget.dart';

import 'package:mset_application_app/widgets/get_textformfield_widget1.dart';
import 'package:shimmer_animation/shimmer_animation.dart';
import 'package:shared_preferences/shared_preferences.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  TextEditingController _gitTokenController = TextEditingController();
  TextEditingController _gitTOwnerController = TextEditingController();
  TextEditingController _gitRepoNameController = TextEditingController();
  String _selectedValue = AppStrings.publicRepoText;
  final _formKey = GlobalKey<FormState>();
  Future? shimmerFuture;
  late bool isLoading;
  String? token;
  SharedPrefsUtil _prefsUtil = SharedPrefsUtil();
  late bool talkback;

  getToken() async {
    token = await _prefsUtil.getData('token');

    if (token != null) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text("Fake Token - ${token!}"),
          duration: Duration(seconds: 5),
        ),
      );
    }
  }

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    setState(() {
      isLoading = true;
    });
    getToken();
    talkback = AccessibilityHelper.isScreenReaderActive();
    shimmerFuture = Future.delayed(Duration(seconds: 10), () async {
      if (!mounted) return;
      setState(() {
        isLoading = false;
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: false,
      backgroundColor: ColorManager.primary,
      appBar: AppBar(
        backgroundColor: ColorManager.secondary,
        title: Text(
          AppStrings.welcomeText,
          style: getBoldStyle(color: ColorManager.tertiary, fontSize: 22),
        ),
        centerTitle: true,
        actions: [
          IconButton(
            onPressed: () async {
              if (talkback) {
                showDialog(
                  context: context,
                  barrierDismissible: false,
                  builder: (context) {
                    return AlertDialog(
                      title: const Text("Confirmation"),
                      content: const Text(
                        "Are you sure you want to switch off TalkBack",
                      ),
                      actions: <Widget>[
                        TextButton(
                          child: const Text("No"),
                          onPressed: () {
                            Navigator.of(context).pop();
                          },
                        ),
                        ElevatedButton(
                          child: const Text("Yes"),
                          onPressed: () {
                            AccessibilityHelper.openAccessibilitySettings();
                          },
                        ),
                      ],
                    );
                  },
                );
              } else {
                showDialog(
                  context: context,
                  barrierDismissible: false,
                  builder: (context) {
                    return AlertDialog(
                      title: const Text("Confirmation"),
                      content: const Text(
                        "Are you sure you want to switch on TalkBack",
                      ),
                      actions: <Widget>[
                        TextButton(
                          child: const Text("No"),
                          onPressed: () {
                            Navigator.of(context).pop();
                          },
                        ),
                        ElevatedButton(
                          child: const Text("Yes"),
                          onPressed: () {
                            AccessibilityHelper.openAccessibilitySettings();
                            Navigator.pop(context);
                          },
                        ),
                      ],
                    );
                  },
                );
              }
            },
            icon: Icon(Icons.mic, size: 22, color: ColorManager.tertiary),
          ),
          IconButton(
            onPressed: () async {
              await _prefsUtil.clearData();
              Navigator.pushNamedAndRemoveUntil(
                context,
                '/login',
                (route) => false,
              );
            },
            icon: Icon(
              Icons.logout_rounded,
              size: 22,
              color: ColorManager.tertiary,
            ),
          ),
        ],
      ),
      body:
          isLoading
              ? Shimmer(
                duration: Duration(seconds: 2), // control speed
                interval: Duration(seconds: 1), // pause between animations
                color: ColorManager.policyTextColor, // base color
                direction: ShimmerDirection.fromLeftToRight(),
                child: Container(color: ColorManager.primary),
              )
              : Padding(
                padding: const EdgeInsets.all(16.0),
                child: Form(
                  key: _formKey,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        AppStrings.gitTokenText,
                        style: getMediumStyle(
                          color: ColorManager.tertiary,
                          fontSize: 16,
                        ),
                      ),
                      const SizedBox(height: 8),
                      GetTextFormFieldWidget1(
                        inputcontroller: _gitTokenController,
                        borderColor: ColorManager.tertiary,
                        validator: ValidationForm.validateTextField,
                        hintText: AppStrings.gitTokenText,
                      ),
                      const SizedBox(height: 16),
                      Text(
                        AppStrings.gitOwnerText,
                        style: getMediumStyle(
                          color: ColorManager.tertiary,
                          fontSize: 16,
                        ),
                      ),
                      const SizedBox(height: 8),
                      GetTextFormFieldWidget1(
                        inputcontroller: _gitTOwnerController,
                        borderColor: ColorManager.tertiary,
                        validator: ValidationForm.validateTextField,
                        hintText: AppStrings.gitOwnerText,
                      ),

                      const SizedBox(height: 16),
                      Text(
                        AppStrings.gitRepoNameText,
                        style: getMediumStyle(
                          color: ColorManager.tertiary,
                          fontSize: 16,
                        ),
                      ),
                      const SizedBox(height: 8),
                      GetTextFormFieldWidget1(
                        inputcontroller: _gitRepoNameController,
                        borderColor: ColorManager.tertiary,
                        validator: ValidationForm.validateTextField,
                        hintText: AppStrings.gitRepoNameText,
                      ),
                      const SizedBox(height: 16),
                      Text(
                        AppStrings.repoTypeText,
                        style: getMediumStyle(
                          color: ColorManager.tertiary,
                          fontSize: 16,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Row(
                        children: [
                          Radio<String>(
                            value: AppStrings.publicRepoText,
                            groupValue: _selectedValue,
                            onChanged: (value) {
                              setState(() {
                                _selectedValue = value!;
                              });
                            },
                          ),
                          const SizedBox(width: 4),
                          Text(
                            AppStrings.publicRepoText,
                            style: getMediumStyle(
                              color: ColorManager.tertiary,
                              fontSize: 14,
                            ),
                          ),
                          const SizedBox(width: 12),
                          Radio<String>(
                            value: AppStrings.privateRepoText,
                            groupValue: _selectedValue,
                            onChanged: (value) {
                              setState(() {
                                _selectedValue = value!;
                              });
                            },
                          ),
                          const SizedBox(width: 4),
                          Text(
                            AppStrings.privateRepoText,
                            style: getMediumStyle(
                              color: ColorManager.tertiary,
                              fontSize: 14,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 24),
                      GetButtonWidget(
                        onPressed: () {
                          if (_formKey.currentState!.validate()) {
                            if (_selectedValue == AppStrings.publicRepoText) {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder:
                                      (context) => PullOutputScreen(
                                        githubToken:
                                            _gitTokenController.text.trim(),
                                        ownerName:
                                            _gitTOwnerController.text.trim(),
                                        repoName:
                                            _gitRepoNameController.text.trim(),
                                      ),
                                ),
                              );
                            } else {
                              if (!mounted) return;
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  content: Text(
                                    "Pull Request for Private Github Repo not supported",
                                  ),
                                  duration: Duration(seconds: 5),
                                ),
                              );
                            }
                          }
                        },
                        btnText: AppStrings.pullButtonText,
                        btnColor: ColorManager.secondary,
                        btnTextColor: ColorManager.tertiary,
                      ),
                    ],
                  ),
                ),
              ),
    );
  }
}
