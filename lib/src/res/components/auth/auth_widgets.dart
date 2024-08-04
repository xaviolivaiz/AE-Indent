import 'package:ae_indent/src/res/colors/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';

class AuthWidgets{

  static Widget fullWidthTextField({
    required String label,
    required Widget child,
    required BuildContext context,
    double height = 88,
    Color textColor = AppColors.textFieldLabelColor,
    FontWeight textWeight = FontWeight.w400,
  }){

    ScreenUtil.init(context);

    return Container(
      alignment: Alignment.center,
      margin: const EdgeInsets.only(
          top: 8
      ),
        height: height,
        width: double.infinity,
        decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(8)
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Padding(
                  padding: const EdgeInsets.symmetric(
                      vertical: 6
                  ),
                  child: Text(
                      label,
                      style: GoogleFonts.inter(
                        color: textColor,
                          fontWeight: textWeight,
                        fontSize: 12.sp
                      )
                  )
              ),
              child
            ]
        )
    );

  }

}