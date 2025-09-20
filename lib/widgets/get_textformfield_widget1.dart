import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:mset_application_app/resources/color_manager.dart';
import 'package:mset_application_app/resources/styles_manager.dart';

class GetTextFormFieldWidget1 extends StatefulWidget {
  GetTextFormFieldWidget1({
    Key? key,
    required this.inputcontroller,
    this.hintText,
    this.obscureField = false,
    this.keyBoardType = TextInputType.text,
    this.fieldActive = true,
    this.autoFocus = false,
    this.validator,
    this.fieldType = "Normal",
    this.onChanged,
    this.inputFormat,
    this.maxLines,
    this.maxLength1,
    this.textBoxHeight,
    this.icon,
    this.iconColor,
    this.borderColor,
  }) : super(key: key);
  final TextEditingController inputcontroller;
  final String? hintText;
  bool obscureField;
  TextInputType keyBoardType;
  bool fieldActive;
  bool autoFocus;
  String? Function(String?)? validator;
  String fieldType;
  List<TextInputFormatter>? inputFormat;
  int? maxLines;
  int? maxLength1;
  void Function(String)? onChanged;
  double? textBoxHeight;
  IconData? icon;
  Color? iconColor;
  Color? borderColor;

  @override
  State<GetTextFormFieldWidget1> createState() =>
      _GetTextFormFieldWidget1State();
}

class _GetTextFormFieldWidget1State extends State<GetTextFormFieldWidget1> {
  bool vis = false;

  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.of(context).size.width;
    return SizedBox(
      width: double.maxFinite,
      height: 70,
      child: TextFormField(
        inputFormatters: widget.inputFormat,
        autofocus: widget.autoFocus,
        controller: widget.inputcontroller,
        enabled: widget.fieldActive,
        maxLines: widget.maxLines ?? 1,
        maxLength: widget.maxLength1 ?? null,
        validator: widget.validator,
        onChanged: widget.onChanged,
        onTapOutside: (event) => FocusScope.of(context).unfocus(),
        /*  onTap: () {
          FocusScopeNode currentFocus = FocusScope.of(context);

          if (!currentFocus.hasPrimaryFocus) {
            currentFocus.unfocus();
          }
        }, */
        textAlignVertical: TextAlignVertical.center,
        //textAlign: TextAlign.center,
        obscureText:
            widget.fieldType == "Pwd" && vis == true
                ? false
                : widget.fieldType == "Pwd" && vis == false
                ? true
                : false,
        keyboardType: widget.keyBoardType,
        style: getMediumStyle(
          color: ColorManager.policyTextColor,
          fontSize: 12,
        ),
        decoration: InputDecoration(
          constraints: const BoxConstraints(minHeight: 50),
          errorStyle: getRegularStyle(
            color: ColorManager.rateColor,
            fontSize: 12,
          ),
          errorMaxLines: 1,
          errorBorder: OutlineInputBorder(
            borderSide: BorderSide(color: ColorManager.rateColor),
            borderRadius: BorderRadius.all(Radius.circular(6)),
          ),
          contentPadding: const EdgeInsets.only(top: 21, bottom: 21, left: 16),
          hintText: widget.hintText,
          hintStyle: getMediumStyle(
            color: ColorManager.policyTextColor,
            fontSize: 12,
          ),
          isDense: true,

          fillColor: ColorManager.primary,
          filled: true,
          border: OutlineInputBorder(
            borderSide: BorderSide(
              color: widget.borderColor ?? Colors.transparent,
            ),
            borderRadius: BorderRadius.all(Radius.circular(8)),
          ),
          focusedBorder: OutlineInputBorder(
            borderSide: BorderSide(
              color: widget.borderColor ?? Colors.transparent,
            ),
            borderRadius: const BorderRadius.all(Radius.circular(8)),
          ),
          enabledBorder: OutlineInputBorder(
            borderSide: BorderSide(
              color: widget.borderColor ?? Colors.transparent,
            ),
            borderRadius: const BorderRadius.all(Radius.circular(8)),
          ),
        ),
      ),
    );
  }
}
