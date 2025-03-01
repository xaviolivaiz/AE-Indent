import 'package:ae_indent/src/features/sales/bloc/sales_bloc.dart';
import 'package:ae_indent/src/features/sales/bloc/sales_event.dart';
import 'package:ae_indent/src/features/sales/bloc/sales_state.dart';
import 'package:ae_indent/src/res/colors/app_colors.dart';
import 'package:ae_indent/src/res/components/appbar_widgets.dart';
import 'package:ae_indent/src/utils/date_format.dart';
import 'package:ae_indent/src/utils/routes/routes_name.dart';
import 'package:ae_indent/src/utils/utils.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:table_calendar/table_calendar.dart';

class BillingSelection extends StatefulWidget {
  const BillingSelection({super.key});

  @override
  State<BillingSelection> createState() => _BillingSelectionState();
}

class _BillingSelectionState extends State<BillingSelection> {

  final SalesBloc _salesBloc = SalesBloc();
  final AppbarWidgets _appbarWidgets = AppbarWidgets();

  @override
  Widget build(BuildContext context) {

    return BlocBuilder<SalesBloc,SalesState>(
        bloc: _salesBloc,
        buildWhen: (SalesState previous, SalesState current) => current is !SalesActionState,
        builder: (BuildContext context, SalesState state){

          return Scaffold(
              backgroundColor: AppColors.whiteColor,
              appBar: AppBar(
                  leading: _appbarWidgets.leadingBackButton(
                      onPressed: ()=> Navigator.pushNamed(context, RoutesName.employeeHomeActivity)
                  ),
                  title: _appbarWidgets.appbarTitle(
                      title: 'Billing'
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
                            margin: EdgeInsets.symmetric(
                                vertical: MediaQuery.sizeOf(context).height * 0.045
                            ),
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
                        ),
                        ListTile(
                            onTap: (){

                              if(DateFormat.changeDateFormat(_salesBloc.chosenDate.toString().split(' ').first) == ''){

                                Utils.toastMessage(
                                    message: 'Pick date first',
                                    bgColor: AppColors.errorBgColor
                                );

                              }else{

                                Navigator.pushNamed(context, RoutesName.billingOutletsActivity, arguments: <String>[DateFormat.changeDateFormat(_salesBloc.chosenDate.toString().split(' ').first), '1']);

                              }

                            },
                            shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(15)
                            ),
                            tileColor: AppColors.primaryColor,
                            title: Text(
                                'Shift 1',
                                style: GoogleFonts.inter(
                                    color: AppColors.whiteColor,
                                    fontWeight: FontWeight.w400,
                                    fontSize: 13.sp
                                )
                            ),
                            trailing: const Icon(
                                Icons.arrow_forward_ios,
                                color: AppColors.whiteColor
                            )
                        ),
                        SizedBox(
                            height: MediaQuery.sizeOf(context).height * 0.03
                        ),
                        ListTile(
                            onTap: (){

                              if(DateFormat.changeDateFormat(_salesBloc.chosenDate.toString().split(' ').first) == ''){

                                Utils.toastMessage(
                                    message: 'Pick date first',
                                    bgColor: AppColors.errorBgColor
                                );

                              }else{

                                Navigator.pushNamed(context, RoutesName.billingOutletsActivity, arguments: <String>[DateFormat.changeDateFormat(_salesBloc.chosenDate.toString().split(' ').first), '2']);

                              }

                            },
                            shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(15)
                            ),
                            tileColor: AppColors.primaryColor,
                            title: Text(
                                'Shift 2',
                                style: GoogleFonts.inter(
                                    color: AppColors.whiteColor,
                                    fontWeight: FontWeight.w400,
                                    fontSize: 13.sp
                                )
                            ),
                            trailing: const Icon(
                                Icons.arrow_forward_ios,
                                color: AppColors.whiteColor
                            )
                        )
                      ]
                  )
              )
          );

        }
    );

  }

}