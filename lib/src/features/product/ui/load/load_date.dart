import 'package:ae_indent/src/features/product/bloc/load_bloc.dart';
import 'package:ae_indent/src/features/product/bloc/load_event.dart';
import 'package:ae_indent/src/features/product/bloc/load_state.dart';
import 'package:ae_indent/src/res/colors/app_colors.dart';
import 'package:ae_indent/src/res/components/appbar_widgets.dart';
import 'package:ae_indent/src/utils/routes/routes_name.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:table_calendar/table_calendar.dart';

class LoadDate extends StatefulWidget {

  final String empId;

  const LoadDate({super.key, required this.empId});

  @override
  State<LoadDate> createState() => _LoadDateState();
}

class _LoadDateState extends State<LoadDate> {

  final AppbarWidgets _appbarWidgets = AppbarWidgets();
  final LoadBloc _loadBloc = LoadBloc();

  @override
  Widget build(BuildContext context) {

    return PopScope(
      onPopInvoked: (bool val)=> Navigator.pushNamed(context, RoutesName.adminDashboardActivity),
      child: BlocBuilder<LoadBloc,LoadState>(
          bloc: _loadBloc,
          buildWhen: (LoadState previous, LoadState current) => current is !LoadActionState,
          builder: (BuildContext context, LoadState state){

            return Scaffold(
                backgroundColor: AppColors.whiteColor,
                appBar: AppBar(
                    leading: _appbarWidgets.leadingBackButton(
                        onPressed: ()=> Navigator.pushNamed(context, RoutesName.adminDashboardActivity, arguments: widget.empId)
                    ),
                    title: _appbarWidgets.appbarTitle(
                        title: 'Load'
                    ),
                    actions: <Widget>[
                      InkWell(
                        onTap: ()=> Navigator.pushNamed(context, RoutesName.loadActivity),
                        child: const Icon(
                            Icons.list,
                            color: AppColors.primaryColor
                        )
                      ),
                      SizedBox(
                          width: MediaQuery.sizeOf(context).width * 0.05
                      )
                    ],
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
                                  onDaySelected: (DateTime date, DateTime events)=> _loadBloc.add(AddLoadDatePickedEvent(
                                      dateTime: date
                                  )),
                                  currentDay: _loadBloc.chosenDate,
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
                    onPressed: ()=> Navigator.pushNamed(context, RoutesName.loadShiftActivity, arguments: _loadBloc.chosenDate.toString().split(' ').first),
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