import 'package:ae_indent/src/features/cash/bloc/cash_bloc.dart';
import 'package:ae_indent/src/res/colors/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CashInHandInfo extends StatelessWidget {

  final double screenHeight;
  final double screenWidth;
  final CashBloc cashBloc;

  const CashInHandInfo({super.key, required this.screenHeight, required this.cashBloc, required this.screenWidth});

  @override
  Widget build(BuildContext context) {

    ScreenUtil.init(context);

    return Container(
      decoration: const BoxDecoration(
          color: AppColors.outletBgColor,
          borderRadius: BorderRadius.vertical(
              top: Radius.circular(18),
              bottom: Radius.circular(18)
          )
      ),
      padding: EdgeInsets.symmetric(
        horizontal: screenWidth * 0.055,
        vertical: screenHeight * 0.03
      ),
      height: screenHeight / 3,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: <Widget>[
          Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: <Widget>[
                SizedBox(
                    width: screenWidth * 0.36,
                    child: Text(
                        'Total No of Store',
                        style: TextStyle(
                            fontSize: 13.sp,
                            color: AppColors.whiteColor
                        )
                    )
                ),
                Container(
                    width: screenWidth * 0.22,
                    height: screenHeight * 0.05,
                    decoration: BoxDecoration(
                        border: Border.all(
                            color: AppColors.totalInfoBorderColor,
                            width: 3
                        )
                    ),
                    alignment: Alignment.center,
                    child: Text(
                        cashBloc.outLets.length.toString(),
                        style: TextStyle(
                            fontSize: 13.sp,
                            color: AppColors.whiteColor
                        )
                    )
                )
              ]
          ),
          Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: <Widget>[
                SizedBox(
                    width: screenWidth * 0.36,
                    child: Text(
                        'Total Price',
                        style: TextStyle(
                            fontSize: 13.sp,
                            color: AppColors.whiteColor
                        )
                    )
                ),
                Container(
                    width: screenWidth * 0.22,
                    height: screenHeight * 0.05,
                    decoration: BoxDecoration(
                        border: Border.all(
                            color: AppColors.totalInfoBorderColor,
                            width: 3
                        )
                    ),
                    alignment: Alignment.center,
                    child: Text(
                        cashBloc.totalPrice.toString(),
                        style: TextStyle(
                            fontSize: 13.sp,
                            color: AppColors.whiteColor
                        )
                    )
                )
              ]
          ),
          Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: <Widget>[
                SizedBox(
                    width: screenWidth * 0.36,
                    child: Text(
                        'Total Unpaid',
                        style: TextStyle(
                            fontSize: 13.sp,
                            color: AppColors.whiteColor
                        )
                    )
                ),
                Container(
                    width: screenWidth * 0.22,
                    height: screenHeight * 0.05,
                    decoration: BoxDecoration(
                        border: Border.all(
                            color: AppColors.totalInfoBorderColor,
                            width: 3
                        )
                    ),
                    alignment: Alignment.center,
                    child: Text(
                        cashBloc.unPaidTotal.toString(),
                        style: TextStyle(
                            fontSize: 13.sp,
                            color: AppColors.whiteColor
                        )
                    )
                )
              ]
          )
        ]
      )
    );

  }

}