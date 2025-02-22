import 'package:ae_indent/src/features/sales/bloc/sales_bloc.dart';
import 'package:ae_indent/src/features/sales/bloc/sales_event.dart';
import 'package:ae_indent/src/features/sales/bloc/sales_state.dart';
import 'package:ae_indent/src/res/colors/app_colors.dart';
import 'package:ae_indent/src/res/components/appbar_widgets.dart';
import 'package:ae_indent/src/utils/routes/routes_name.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:table_calendar/table_calendar.dart';

class SalesDate extends StatefulWidget {

  final String empId;

  const SalesDate({super.key, required this.empId});

  @override
  State<SalesDate> createState() => _SalesDateState();
}

class _SalesDateState extends State<SalesDate> {

  final AppbarWidgets _appbarWidgets = AppbarWidgets();
  final SalesBloc _salesBloc = SalesBloc();

  @override
  Widget build(BuildContext context) {

    return PopScope(
        onPopInvoked: (bool val)=> Navigator.pushNamed(context, RoutesName.adminDashboardActivity),
      child: BlocBuilder<SalesBloc,SalesState>(
          bloc: _salesBloc,
          buildWhen: (SalesState previous, SalesState current) => current is !SalesActionState,
          builder: (BuildContext context, SalesState state){

            return Scaffold(
                backgroundColor: AppColors.whiteColor,
                appBar: AppBar(
                    leading: _appbarWidgets.leadingBackButton(
                        onPressed: ()=> Navigator.pushNamed(context, RoutesName.adminDashboardActivity)
                    ),
                    title: _appbarWidgets.appbarTitle(
                        title: 'Sales'
                    ),
                    centerTitle: true,
                    forceMaterialTransparency: true
                ),
                body: Padding(
                    padding: EdgeInsets.symmetric(
                        vertical: MediaQuery.sizeOf(context).height * 0.01,
                        horizontal: MediaQuery.sizeOf(context).width * 0.05
                    ),
                    child: Column(
                        children: <Widget>[
                          Container(
                              width: double.infinity,
                              height: MediaQuery.sizeOf(context).height * 0.055,
                              decoration: BoxDecoration(
                                  color: AppColors.calenderTitleBgColor,
                                  borderRadius: BorderRadius.circular(5)
                              ),
                              margin: EdgeInsets.symmetric(
                                  vertical: MediaQuery.sizeOf(context).height * 0.055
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
                                  vertical: MediaQuery.sizeOf(context).height * 0.01
                              ),
                              child: TableCalendar<dynamic>(
                                  daysOfWeekVisible: false,
                                  onDaySelected: (DateTime date, DateTime events)=> _salesBloc.add(DatePickedEvent(
                                      dateTime: date
                                  )),
                                  currentDay: _salesBloc.chosenDate,
                                  focusedDay: DateTime.now(),
                                  firstDay: DateTime(2023),
                                  lastDay: DateTime(2222)
                              )
                          )
                        ]
                    )
                ),
                floatingActionButton: FloatingActionButton.large(
                    materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                    focusColor: Colors.transparent,
                    backgroundColor: Colors.transparent,
                    elevation: 0,
                    foregroundColor: Colors.transparent,
                    onPressed: ()=> Navigator.pushNamed(context, RoutesName.salesShiftActivity, arguments: <Object>[1, widget.empId]),
                    child: Container(
                        width: MediaQuery.sizeOf(context).width * 0.3,
                        height: MediaQuery.sizeOf(context).height * 0.05,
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
                                  size: MediaQuery.sizeOf(context).width * 0.03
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