import 'package:flutter/material.dart';


Widget Textfield(TextEditingController controller, String labelText,{
  int maxLines = 1,
}

) {
  return Container(
    width: 360,
    // height: 40,
    child: TextFormField(
      controller: controller,
      maxLines: maxLines,
      decoration: InputDecoration(
        labelText: labelText,

        filled: true,
        fillColor: Colors.white,

        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(4),
          borderSide: BorderSide.none,
          
        ),

        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(4),
          borderSide: BorderSide.none,
          
        ),

        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(4),
          borderSide: BorderSide.none,
          
        ),
      ),
      validator: (v) {
        if (v == null || v.isEmpty) {
          return "Field is empty";
        } else {
          return null;
        }
      },
    ),
  );
}


Widget CustomTextField(
  TextEditingController controller,
  String labelText, {
  int maxLines = 1,
  double? height,
  Color fillColor = Colors.white,
  Color borderColor = Colors.transparent,
  double borderRadius = 4,
  String? hintText,
}) {
  return Container(
    width: 360,
    height: height ?? (maxLines == 1 ? 40 : null),
    child: TextFormField(
      controller: controller,
      maxLines: maxLines,
      decoration: InputDecoration(
        labelText: labelText,
        hintText: hintText,
        filled: true,
        fillColor: fillColor,

        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(borderRadius),
          borderSide: BorderSide(color: borderColor),
        ),

        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(borderRadius),
          borderSide: BorderSide(color: borderColor),
        ),

        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(borderRadius),
          borderSide: BorderSide(color: borderColor, width: 1.5),
        ),
      ),

      validator: (v) {
        if (v == null || v.isEmpty) {
          return "Field is empty";
        }
        return null;
      },
    ),
  );
}
