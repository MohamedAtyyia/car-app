import 'package:flutter/material.dart';

class CustomTextFormField extends StatelessWidget {
  const CustomTextFormField({
    super.key,
    required this.onChanged,
    this.validator,
    required this.controller,
    this.keyboardType,
    this.obscureText,
    this.label,
    this.labelstyle,
    this.hint,
    this.fillColor,
    this.focusColor,
    this.maxLines,
    this.maxLength,
    this.prefixIcon,
    this.prefix,
    this.suffixIcon,
    this.suffix,
    this.enableInteractiveSelection,
    this.contentPadding,
    this.enabledBorde,
    this.disabledBorder,
    this.focusedBorder,
    this.colortext,
    this.readOnly,
    this.textAlign,
  });

  final Function(String) onChanged;
  final String? Function(String?)? validator;
  final TextEditingController controller;
  final TextInputType? keyboardType;
  final bool? obscureText;
  final String? label;
  final TextStyle? labelstyle;
  final String? hint;
  final Color? fillColor;
  final Color? focusColor;
  final int? maxLines;
  final int? maxLength;
  final Widget? prefixIcon;
  final Widget? prefix;
  final Widget? suffixIcon;
  final Widget? suffix;
  final bool? enableInteractiveSelection;
  final EdgeInsets? contentPadding;
  final Color? enabledBorde;
  final Color? disabledBorder;
  final Color? focusedBorder;
  final Color? colortext;
  final bool? readOnly;
  final TextAlign? textAlign;
  @override
  Widget build(BuildContext context) {
    return TextFormField(
      textAlign: textAlign ?? TextAlign.start,
      readOnly: readOnly ?? false,
      style: TextStyle(
        fontSize: 16,
        fontWeight: FontWeight.w500,
        color: colortext,
      ),
      decoration: InputDecoration(
        labelText: label,
        labelStyle: labelstyle,
        hint: Center(
          child: Text(
            hint!,
            style: TextStyle(
              fontWeight: FontWeight.w700,
              fontSize: 16,
            ),
          ),
        ),

        suffix: suffix,
        suffixIcon: suffixIcon,
        
        prefix: prefix,
        prefixIcon: prefixIcon,
        filled: true,
        fillColor: fillColor ,
        focusColor: focusColor,
        contentPadding: contentPadding,
        enabledBorder: returnOutLineBorder(borderColor: enabledBorde),
        focusedBorder: returnOutLineBorder(borderColor: focusedBorder),
        errorBorder: returnOutLineBorder(borderColor: Colors.red),

        // when filed is blocked
        disabledBorder: returnOutLineBorder(),
        focusedErrorBorder: returnOutLineBorder(borderColor: Colors.red),
        counterText: '',
      ),
      controller: controller,
      onChanged: onChanged,

      keyboardType: keyboardType ?? TextInputType.text,
      showCursor: true,
      cursorErrorColor: Colors.red,
      cursorHeight: 24,
      cursorOpacityAnimates: true,
      cursorRadius: Radius.circular(50),

      obscureText: obscureText ?? false,
      maxLength: maxLength,
      maxLines: maxLines,
      onTapOutside: (v) {
        FocusScope.of(context).unfocus();
      },
      // stop selsct text
      enableInteractiveSelection: enableInteractiveSelection,
      validator: validator,
    );
  }

  OutlineInputBorder returnOutLineBorder({Color? borderColor}) {
    return OutlineInputBorder(
      borderRadius: BorderRadius.circular(16),

      borderSide: BorderSide(color: borderColor ?? Color(0xffEDEDED)),
    );
  }
}
