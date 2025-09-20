import 'package:mset_application_app/resources/strings_manager.dart';

class ValidationForm {
  static String? validateEmail(String? value) {
    if (value == null || value!.isEmpty) {
      return AppStrings.emailReqErrorMessageText;
    } else if (!RegExp(
      r'^[\w-]+(\.[\w-]+)*@[\w-]+(\.[\w-]+)+$',
    ).hasMatch(value)) {
      return AppStrings.emailValidReqErrorMessageText;
    }
    return null;
  }

  static String? validatePassword(String? value) {
    if (value == null || value.isEmpty) {
      return AppStrings.pwdReqErrorMessageText;
    } else
      return null;
  }

  static String? validateTextField(String? value) {
    if (value == null || value.isEmpty) {
      return AppStrings.textfieldErrorText;
    } else
      return null;
  }
}
