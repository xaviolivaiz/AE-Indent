import 'package:ae_indent/src/features/product/bloc/remaining_products_bloc.dart';
import 'package:ae_indent/src/features/product/bloc/remaining_products_event.dart';
import 'package:ae_indent/src/features/product/bloc/remaining_products_state.dart';
import 'package:ae_indent/src/res/colors/app_colors.dart';
import 'package:ae_indent/src/res/components/appbar_widgets.dart';
import 'package:ae_indent/src/utils/routes/routes_name.dart';
import 'package:ae_indent/src/utils/utils.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:table_calendar/table_calendar.dart';

class RemainingProductsDate extends StatefulWidget {
  const RemainingProductsDate({super.key});

  @override
  State<RemainingProductsDate> createState() => _RemainingProductsDateState();
}

class _RemainingProductsDateState extends State<RemainingProductsDate> {

  final AppbarWidgets _appbarWidgets = AppbarWidgets();
  final RemainingProductsBloc _remainingProductsBloc = RemainingProductsBloc();

  @override
  Widget build(BuildContext context) {

    final double screenHeight = Utils.getActivityScreenHeight(context);
    final double screenWidth = Utils.getActivityScreenWidth(context);

    return PopScope(
      onPopInvoked: (bool val)=> Navigator.pushNamed(context, RoutesName.homeActivity),
      child: BlocBuilder<RemainingProductsBloc,RemainingProductsState>(
          bloc: _remainingProductsBloc,
          buildWhen: (RemainingProductsState previous, RemainingProductsState current) => current is !RemainingProductsActionState,
          builder: (BuildContext context, RemainingProductsState state){

            return Scaffold(
                backgroundColor: AppColors.whiteColor,
                appBar: AppBar(
                    leading: _appbarWidgets.leadingBackButton(
                        onPressed: ()=> Navigator.pushNamed(context, RoutesName.homeActivity)
                    ),
                    title: _appbarWidgets.appbarTitle(
                        title: 'Remaining Product'
                    ),
                    centerTitle: true,
                    forceMaterialTransparency: true
                ),
                body: Padding(
                    padding: EdgeInsets.symmetric(
                        vertical: screenHeight * 0.01,
                        horizontal: screenWidth * 0.05
                    ),
                    child: Column(
                        children: <Widget>[
                          Container(
                              width: double.infinity,
                              height: screenHeight * 0.055,
                              decoration: BoxDecoration(
                                  color: AppColors.calenderTitleBgColor,
                                  borderRadius: BorderRadius.circular(5)
                              ),
                              margin: EdgeInsets.symmetric(
                                  vertical: screenHeight * 0.055
                              ),
                              alignment: Alignment.center,
                              child: Text(
                                  'Select Date',
                                  style: GoogleFonts.inter(
                                      color: AppColors.blackColor,
                                      fontWeight: FontWeight.w400,
                                      fontSize: 12.sp
                                  )
                              )
                          ),
                          Container(
                              decoration: BoxDecoration(
                                  color: AppColors.whiteColor,
                                  borderRadius: BorderRadius.circular(10),
                                  boxShadow: <BoxShadow>[
                                    BoxShadow(
                                        color: AppColors.calenderShadowColor.withOpacity(0.2),
                                        offset: const Offset(0, 3),
                                        blurRadius: 23
                                    )
                                  ]
                              ),
                              padding: EdgeInsets.symmetric(
                                  vertical: screenHeight * 0.01
                              ),
                              child: TableCalendar<dynamic>(
                                  daysOfWeekVisible: false,
                                  onDaySelected: (DateTime date, DateTime events)=> _remainingProductsBloc.add(DatePickedEvent(
                                      dateTime: date
                                  )),
                                  currentDay: _remainingProductsBloc.chosenDate,
                                  focusedDay: DateTime.now(),
                                  firstDay: DateTime(2023),
                                  lastDay: DateTime(2222)
                              )
                          )
                        ]
                    )
                ),
                floatingActionButton: FloatingActionButton.large(
                    focusColor: Colors.transparent,
                    backgroundColor: Colors.transparent,
                    elevation: 0,
                    foregroundColor: Colors.transparent,
                    onPressed: ()=> Navigator.pushNamed(context, RoutesName.remainingProductShiftActivity, arguments: _remainingProductsBloc.chosenDate.toString().split(' ').first),
                    child: Container(
                        width: screenWidth * 0.3,
                        height: screenHeight * 0.05,
                        decoration: BoxDecoration(
                            color: AppColors.primaryColor,
                            borderRadius: BorderRadius.circular(8)
                        ),
                        child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceAround,
                            children: <Widget>[
                              Text(
                                  'Continue',
                                  style: GoogleFonts.inter(
                                      color: AppColors.whiteColor,
                                      fontWeight: FontWeight.w400,
                                      fontSize: 12.sp
                                  )
                              ),
                              Icon(
                                  Icons.arrow_forward_ios,
                                  color: AppColors.whiteColor,
                                  size: screenWidth * 0.03
                              )
                            ]
                        )
                    )
                )
            );

          }
      )
    );

  }

}