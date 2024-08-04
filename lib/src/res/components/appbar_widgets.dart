import 'package:ae_indent/src/res/colors/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:google_fonts/google_fonts.dart';

class AppbarWidgets{

  Widget leadingBackButton({required Function onPressed}){

    return Padding(
        padding: const EdgeInsets.all(8),
        child: InkWell(
            onTap: () => onPressed(),
            child: SvgPicture.asset(
                'assets/images/ic_back.svg'
            )
        )
    );

  }

  Widget appbarTitle({required String title}){

    return Text(
        title,
        style: GoogleFonts.inter(
            color: AppColors.blackColor,
            fontWeight: FontWeight.w400,
            fontSize: 14.sp
        )
    );

  }

}