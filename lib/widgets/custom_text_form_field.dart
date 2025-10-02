import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../presentation/resources/index_manager.dart';

// ignore: must_be_immutable
class CustomeTextFormField extends StatefulWidget {
  String? hintText;
  String? labelText;
  bool obscureText;
  double horizontalMergin;
  bool readOnly ;
  Function()? onTap;
  int maxLines;
  Color? fillColor;
  TextInputType? keyboardType;
  TextEditingController? controller;
  Widget? suffixIcon;
  FocusNode? focusNode;
  TextStyle? hintStyle;
  TextStyle? labelStyle;
  Widget? prefixIcon;
  String? Function(String?)? validator;
  List<TextInputFormatter>? inputFormatters;
  Function(String)? onChanged;

  CustomeTextFormField({
    Key? key,
    this.hintText,
    this.labelStyle,
    this.labelText,
    this.validator,
    this.readOnly=false,
    this.fillColor ,
    this.onTap,
    this.keyboardType,
    this.focusNode,
    this.maxLines = 1,
    this.suffixIcon,
    this.prefixIcon,
     this.hintStyle,
    this.horizontalMergin = 0.06,
    this.controller,
    this.obscureText = false,
    this.inputFormatters,
    this.onChanged,

  }) : super(key: key);

  @override
  State<CustomeTextFormField> createState() => _CustomeTextFormFieldState();
}

class _CustomeTextFormFieldState extends State<CustomeTextFormField> {
  late bool _pwShow;
  @override
  void initState() {
    _pwShow = widget.obscureText;
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(
          horizontal: AppSize.sizeWidth(context) * widget.horizontalMergin),
      child: TextFormField(
        onChanged:widget.onChanged ,
        inputFormatters:widget.inputFormatters,
        onTap: widget.onTap,
        readOnly: widget.readOnly,
        keyboardType: widget.keyboardType,
        validator: widget.validator,
        obscureText: _pwShow,
        focusNode: widget.focusNode,
        controller: widget.controller,
        maxLines: widget.maxLines,
        style: getRegularStyle(color: ColorManager.kWhiteColor),
        decoration: InputDecoration(
          filled: true,
          errorMaxLines: 2,
          alignLabelWithHint: true,  // important for multiline alignment
          //isCollapsed: true,
          fillColor: widget.fillColor??ColorManager.kTextFieldFillColor,
          labelText: widget.labelText,
          hintText: widget.hintText,
          prefixIcon: widget.prefixIcon ?? null,
          labelStyle: widget.labelStyle??getlightStyle(color: ColorManager.kHintTextColor,),
         hintStyle: widget.hintStyle??getlightStyle(color: ColorManager.kHintTextColor,),
          contentPadding: const EdgeInsets.fromLTRB(14, 14.0, 14.0, 14.0),
          enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10.0),
              borderSide:
              BorderSide(color: ColorManager.kHintTextColor, width: 1.5)),
          focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10.0),
              borderSide:
              BorderSide(color: ColorManager.kHintTextColor, width: 1.5)),
          focusedErrorBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10.0),
              borderSide: BorderSide(color: ColorManager.primary, width: 1.5)),
          errorBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10.0),
              borderSide: BorderSide(color: ColorManager.kRedColor, width: 1.5)),
          suffixIcon: widget.suffixIcon ??
              Visibility(
                visible: widget.obscureText,
                child: InkWell(
                  onTap: () {
                    setState(() {
                      _pwShow = !_pwShow;
                    });
                  },
                  child: _pwShow
                      ? Icon(
                    Icons.visibility_off,
                    color: ColorManager.primary,
                  )
                      : Icon(
                    Icons.visibility,
                    color: ColorManager.primary,
                  ),
                ),
              ),
        ),
      ),
    );
  }
}
