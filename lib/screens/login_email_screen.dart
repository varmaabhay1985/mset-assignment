import 'package:flutter/material.dart';

import 'package:mset_application_app/resources/color_manager.dart';
import 'package:mset_application_app/resources/strings_manager.dart';
import 'package:mset_application_app/resources/styles_manager.dart';
import 'package:mset_application_app/services/token_generation.dart';
import 'package:mset_application_app/utils/shared_perfs_util.dart';
import 'package:mset_application_app/utils/validator_utils.dart';
import 'package:mset_application_app/widgets/get_textformfield_widget.dart';

import 'package:mset_application_app/resources/assets_manager.dart';
import 'package:mset_application_app/resources/color_manager.dart';
import 'package:mset_application_app/resources/strings_manager.dart';
import 'package:mset_application_app/resources/styles_manager.dart';

import 'package:mset_application_app/utils/validator_utils.dart';
import 'package:mset_application_app/widgets/get_button_widget.dart';
import 'package:mset_application_app/widgets/get_textformfield_widget.dart';
import 'package:shared_preferences/shared_preferences.dart';

class LoginEmailScreen extends StatefulWidget {
  LoginEmailScreen({super.key});

  @override
  State<LoginEmailScreen> createState() => _LoginEmailScreenState();
}

class _LoginEmailScreenState extends State<LoginEmailScreen> {
  TextEditingController _emailController = TextEditingController();

  TextEditingController _pwdController = TextEditingController();

  final _formKey = GlobalKey<FormState>();

  TokenGeneration _tokenGeneration = TokenGeneration();
  SharedPrefsUtil _prefsUtil = SharedPrefsUtil();

  //final AuthServices _authServices = AuthServices();

  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.of(context).size.width;
    final bottom = MediaQuery.of(context).viewInsets.bottom;
    return Scaffold(
      resizeToAvoidBottomInset: false,
      appBar: AppBar(
        centerTitle: true,
        backgroundColor: ColorManager.primary,
        title: Text(
          AppStrings.regLoginText,
          style: getSemiBoldStyle(color: ColorManager.tertiary, fontSize: 22),
        ),
        automaticallyImplyLeading: false,
      ),
      backgroundColor: ColorManager.primary,
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              const SizedBox(height: 25),
              Material(
                elevation: 20,
                child: SizedBox(
                  height: 64,
                  child: Material(
                    elevation: 20,
                    child: SizedBox(
                      height: 64,
                      child: GetTextFormFieldWidget(
                        inputcontroller: _emailController,
                        hintText: "Email",
                        validator: ValidationForm.validateEmail,
                      ),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 8),
              Material(
                elevation: 20,
                child: SizedBox(
                  height: 64,
                  child: Material(
                    elevation: 20,
                    child: SizedBox(
                      height: 64,
                      child: GetTextFormFieldWidget(
                        inputcontroller: _pwdController,
                        hintText: "Password",
                        obscureField: true,
                        fieldType: 'Pwd',
                        validator: ValidationForm.validatePassword,
                      ),
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 22),

              GetButtonWidget(
                onPressed: () async {
                  if (_formKey.currentState!.validate()) {
                    String token = _tokenGeneration.getRandomString(6);
                    print("HEllo $token");
                    await _prefsUtil.saveData('token', token);

                    Navigator.pushNamedAndRemoveUntil(
                      context,
                      '/home',
                      (route) => false,
                    );
                  }
                },
                btnText: AppStrings.regLoginText,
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
