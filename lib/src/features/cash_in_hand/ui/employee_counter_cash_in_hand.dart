import 'package:ae_indent/l10n/app_localization.dart';
import 'package:ae_indent/src/features/sales/bloc/sales_bloc.dart';
import 'package:ae_indent/src/features/sales/bloc/sales_event.dart';
import 'package:ae_indent/src/features/sales/bloc/sales_state.dart';
import 'package:ae_indent/src/res/colors/app_colors.dart';
import 'package:ae_indent/src/res/components/appbar_widgets.dart';
import 'package:ae_indent/src/utils/routes/routes_name.dart';
import 'package:ae_indent/src/utils/utils.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:month_year_picker/month_year_picker.dart';

class EmployeeCounterCashInHand extends StatefulWidget {

  final String empId;

  const EmployeeCounterCashInHand({super.key, required this.empId});

  @override
  State<EmployeeCounterCashInHand> createState() => _EmployeeCounterCashInHandState();
}

class _EmployeeCounterCashInHandState extends State<EmployeeCounterCashInHand> {

  final AppbarWidgets _appbarWidgets = AppbarWidgets();
  final SalesBloc _salesBloc = SalesBloc();

  @override
  void initState() {

    super.initState();

    _salesBloc.add(StocksSalesFilteredProductEvent(
        empId: widget.empId
    ));

  }

  @override
  Widget build(BuildContext context) {

    return PopScope(
        canPop: false,
        onPopInvokedWithResult: (bool val, Object? res)=> Navigator.pushNamed(context, RoutesName.counterEmployeeHomeActivity),
        child: BlocConsumer<SalesBloc,SalesState>(
            bloc: _salesBloc,
            listener: (BuildContext context, SalesState state){},
            builder: (BuildContext context, SalesState state){

              switch(state.runtimeType){

                case StocksSalesFilteredProductLoadingState:
                  return const Scaffold(
                      backgroundColor: AppColors.whiteColor,
                      body: Center(
                          child: CircularProgressIndicator()
                      )
                  );

                case StocksSalesFilteredProductSuccessState:

                  final StocksSalesFilteredProductSuccessState successState = state as StocksSalesFilteredProductSuccessState;

                  return Scaffold(
                      backgroundColor: AppColors.whiteColor,
                      appBar: AppBar(
                          leading: _appbarWidgets.leadingBackButton(
                              onPressed: ()=> Navigator.pushNamed(context, RoutesName.counterEmployeeHomeActivity)
                          ),
                          title: _appbarWidgets.appbarTitle(
                              title: AppLocalizations.of(context)!.cashInHand
                          ),
                          centerTitle: true,
                          forceMaterialTransparency: true
                      ),
                      body: Padding(
                          padding: EdgeInsets.symmetric(
                              horizontal: MediaQuery.sizeOf(context).width * 0.05,
                              vertical: MediaQuery.sizeOf(context).height * 0.033
                          ),
                          child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: <Widget>[
                                Container(
                                    decoration: BoxDecoration(
                                        color: AppColors.whiteColor,
                                        borderRadius: BorderRadius.circular(16),
                                        border: Border.all(
                                            color: AppColors.blackColor.withOpacity(0.3)
                                        ),
                                        boxShadow: <BoxShadow>[
                                          BoxShadow(
                                              color: AppColors.blackColor.withOpacity(0.3),
                                              offset: const Offset(0, 1),
                                              blurRadius: 3
                                          )
                                        ]
                                    ),
                                    width: double.infinity,
                                    margin: EdgeInsets.only(
                                        bottom: MediaQuery.sizeOf(context).height * 0.03
                                    ),
                                    padding: EdgeInsets.symmetric(
                                        horizontal: MediaQuery.sizeOf(context).width * 0.03,
                                        vertical: MediaQuery.sizeOf(context).height * 0.018
                                    ),
                                    child: Column(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: <Widget>[
                                          Text(
                                              AppLocalizations.of(context)!.overallCashInHand,
                                              style: GoogleFonts.inter(
                                                  fontSize: 14.sp,
                                                  fontWeight: FontWeight.w500,
                                                  color: AppColors.blackColor
                                              )
                                          ),
                                          SizedBox(
                                              height: MediaQuery.sizeOf(context).height * 0.007
                                          ),
                                          Text(
                                              Utils.formatAmount(double.parse(_salesBloc.cashTotal.toString())),
                                              style: GoogleFonts.inter(
                                                  fontSize: 36.sp,
                                                  fontWeight: FontWeight.w700,
                                                  color: AppColors.primaryColor
                                              )
                                          ),
                                          SizedBox(
                                              height: MediaQuery.sizeOf(context).height * 0.007
                                          ),
                                          Row(
                                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                              children: <Widget>[
                                                Container(
                                                    decoration: BoxDecoration(
                                                        color: AppColors.primaryColor,
                                                        borderRadius: BorderRadius.circular(18)
                                                    ),
                                                    padding: EdgeInsets.symmetric(
                                                        horizontal: MediaQuery.sizeOf(context).width * 0.022,
                                                        vertical: MediaQuery.sizeOf(context).height * 0.008
                                                    ),
                                                    child: InkWell(
                                                        onTap: () async{

                                                          final DateTime? pickedDate = await showDatePicker(
                                                              context: context,
                                                              initialDate: _salesBloc.chosenDate,
                                                              firstDate: DateTime(2023),
                                                              lastDate: DateTime(2222)
                                                          );

                                                          if(pickedDate != null) {

                                                            _salesBloc.add(StockSalesDateFilteredProductEvent(
                                                                date: pickedDate,
                                                                empId: widget.empId
                                                            ));

                                                          }

                                                        },
                                                        child: Row(
                                                            children: <Widget>[
                                                              Text(
                                                                  AppLocalizations.of(context)!.selectDate,
                                                                  style: GoogleFonts.inter(
                                                                      fontSize: 10.sp,
                                                                      fontWeight: FontWeight.w500,
                                                                      color: AppColors.whiteColor
                                                                  )
                                                              ),
                                                              SizedBox(
                                                                  width: MediaQuery.sizeOf(context).width * 0.01
                                                              ),
                                                              Icon(
                                                                  Icons.calendar_month,
                                                                  color: AppColors.whiteColor,
                                                                  size: MediaQuery.sizeOf(context).height * 0.02
                                                              )
                                                            ]
                                                        )
                                                    )
                                                ),
                                                Container(
                                                    decoration: BoxDecoration(
                                                        color: AppColors.primaryColor,
                                                        borderRadius: BorderRadius.circular(18)
                                                    ),
                                                    padding: EdgeInsets.symmetric(
                                                        horizontal: MediaQuery.sizeOf(context).width * 0.022,
                                                        vertical: MediaQuery.sizeOf(context).height * 0.008
                                                    ),
                                                    child: InkWell(
                                                        onTap: () async{

                                                          final DateTime? selected = await showMonthYearPicker(
                                                            context: context,
                                                            initialDate: DateTime.now(),
                                                            firstDate: DateTime(2024),
                                                            lastDate: DateTime(2222),
                                                          );

                                                          if(selected != null) {

                                                            _salesBloc.add(StockSalesMonthFilteredProductEvent(
                                                                month: selected.month,
                                                                year: selected.year,
                                                                empId: widget.empId
                                                            ));

                                                          }

                                                        },
                                                        child: Row(
                                                            children: <Widget>[
                                                              Text(
                                                                  AppLocalizations.of(context)!.selectMonth,
                                                                  style: GoogleFonts.inter(
                                                                      fontSize: 10.sp,
                                                                      fontWeight: FontWeight.w500,
                                                                      color: AppColors.whiteColor
                                                                  )
                                                              ),
                                                              SizedBox(
                                                                  width: MediaQuery.sizeOf(context).width * 0.01
                                                              ),
                                                              Icon(
                                                                  Icons.calendar_month,
                                                                  color: AppColors.whiteColor,
                                                                  size: MediaQuery.sizeOf(context).height * 0.02
                                                              )
                                                            ]
                                                        )
                                                    )
                                                )
                                              ]
                                          )
                                        ]
                                    )
                                ),
                                Text(
                                    AppLocalizations.of(context)!.byStore,
                                    style: GoogleFonts.inter(
                                        fontSize: 12.sp,
                                        fontWeight: FontWeight.w400,
                                        color: AppColors.blackColor.withOpacity(0.5)
                                    )
                                ),
                                Expanded(
                                    child: ListView.builder(
                                        shrinkWrap: true,
                                        padding: EdgeInsets.symmetric(
                                            vertical: MediaQuery.sizeOf(context).height * 0.022
                                        ),
                                        itemCount: successState.items.data!.length,
                                        itemBuilder: (BuildContext context, int index){

                                          return Padding(
                                              padding: EdgeInsets.symmetric(
                                                  vertical: MediaQuery.sizeOf(context).height * 0.013
                                              ),
                                              child: ListTile(
                                                  onTap: ()=> Navigator.pushNamed(context, RoutesName.counterCashInHandDetailActivity, arguments: <Object>[successState.items.data![index], widget.empId]),
                                                  tileColor: AppColors.outletBgColor,
                                                  title: Row(
                                                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                                      children: <Widget>[
                                                        Text(
                                                            successState.items.data![index].outletName.toString(),
                                                            style: GoogleFonts.inter(
                                                                fontSize: 12.sp,
                                                                fontWeight: FontWeight.w400,
                                                                color: AppColors.blackColor
                                                            )
                                                        ),
                                                        Text(
                                                            Utils.formatAmount(double.parse(successState.items.data![index].cash.toString())),
                                                            style: GoogleFonts.inter(
                                                                fontSize: 12.sp,
                                                                fontWeight: FontWeight.w400,
                                                                color: AppColors.blackColor.withOpacity(0.6)
                                                            )
                                                        )
                                                      ]
                                                  ),
                                                  subtitle: Row(
                                                      children: <Widget>[
                                                        SvgPicture.asset(
                                                            'assets/images/location_navigator.svg'
                                                        ),
                                                        Text(
                                                            successState.items.data![index].outletLocation.toString(),
                                                            style: GoogleFonts.inter(
                                                                fontSize: 11.sp,
                                                                fontWeight: FontWeight.w400,
                                                                color: AppColors.primaryColor
                                                            )
                                                        )
                                                      ]
                                                  )
                                              )
                                          );

                                        }
                                    )
                                )
                              ]
                          )
                      )
                  );

                case StocksSalesFilteredProductErrorState:
                  return Scaffold(
                      backgroundColor: AppColors.whiteColor,
                      body: Center(
                          child: Text(
                              AppLocalizations.of(context)!.somethingWentWrong
                          )
                      )
                  );

                default:
                  return Container();

              }

            }
        )
    );

  }

}