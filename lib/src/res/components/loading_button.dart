import 'package:ae_indent/src/res/colors/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:loading_animation_widget/loading_animation_widget.dart';

class LoadingButton extends StatelessWidget {

  final String title;
  final bool loading;
  final VoidCallback onPressed;
  final double btnWidth;
  final double btnHeight;
  final double txtFontSize;
  final Color bgColor;

  const LoadingButton({
    super.key,
    required this.title,
    this.loading = false,
    required this.onPressed,
    required this.btnWidth,
    this.btnHeight = 30,
    this.txtFontSize = 16,
    this.bgColor = AppColors.primaryColor
  });

  @override
  Widget build(BuildContext context) {

    return InkWell(
        onTap: onPressed,
        child: Container(
            padding: const EdgeInsets.only(
                left: 8,
                right: 5
            ),
            height: btnHeight,
            width: btnWidth,
            decoration: BoxDecoration(
                color: bgColor,
                borderRadius: BorderRadius.circular(10)
            ),
            child: Padding(
                padding: const EdgeInsets.symmetric(
                    vertical: 8
                ),
                child: Center(
                    child: loading ?
                    LoadingAnimationWidget.horizontalRotatingDots(
                        color: AppColors.whiteColor,
                        size: btnHeight / 1.5
                    ) :
                    Text(
                        title,
                        textAlign: TextAlign.center,
                        style: GoogleFonts.inter(
                            color: AppColors.whiteColor,
                            fontWeight: FontWeight.w600,
                            fontSize: 13.sp
                        )
                    )
                )
            )
        )
    );

  }

}