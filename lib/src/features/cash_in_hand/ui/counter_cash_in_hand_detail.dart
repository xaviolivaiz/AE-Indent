import 'package:ae_indent/l10n/app_localization.dart';
import 'package:ae_indent/src/features/sales/bloc/sales_bloc.dart';
import 'package:ae_indent/src/features/sales/bloc/sales_event.dart';
import 'package:ae_indent/src/features/sales/bloc/sales_state.dart';
import 'package:ae_indent/src/models/api_models/stocks_sales_model.dart';
import 'package:ae_indent/src/res/colors/app_colors.dart';
import 'package:ae_indent/src/res/components/appbar_widgets.dart';
import 'package:ae_indent/src/utils/utils.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:google_fonts/google_fonts.dart';

class CounterCashInHandDetail extends StatefulWidget {

  final Data data;
  final String empId;

  const CounterCashInHandDetail({super.key, required this.data, required this.empId});

  @override
  State<CounterCashInHandDetail> createState() => _CounterCashInHandDetailState();
}

class _CounterCashInHandDetailState extends State<CounterCashInHandDetail> {

  final AppbarWidgets _appbarWidgets = AppbarWidgets();
  final SalesBloc _salesBloc = SalesBloc();

  @override
  void initState() {

    super.initState();
    _salesBloc.add(StocksSalesOutletDetailEvent(
        outletName: widget.data.outletName.toString(),
        empId: widget.empId
    ));

  }

  @override
  Widget build(BuildContext context) {

    return BlocConsumer<SalesBloc,SalesState>(
        bloc: _salesBloc,
        listener: (BuildContext context, SalesState state){},
        builder: (BuildContext context, SalesState state){

          switch(state.runtimeType){

            case StocksSalesOutletDetailLoadingState:
              return const Scaffold(
                  backgroundColor: AppColors.whiteColor,
                  body: Center(
                      child: CircularProgressIndicator()
                  )
              );

            case StocksSalesOutletDetailSuccessState:
              final StocksSalesOutletDetailSuccessState successState = state as StocksSalesOutletDetailSuccessState;
              return Scaffold(
                  backgroundColor: AppColors.whiteColor,
                  appBar: AppBar(
                      leading: _appbarWidgets.leadingBackButton(
                          onPressed: ()=> Navigator.pop(context)
                      ),
                      title: _appbarWidgets.appbarTitle(
                          title: AppLocalizations.of(context)!.cashInHand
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
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: <Widget>[
                            SizedBox(
                                height: MediaQuery.sizeOf(context).height * 0.03
                            ),
                            Text(
                                widget.data.outletName.toString(),
                                style: GoogleFonts.inter(
                                    fontSize: 26.sp,
                                    fontWeight: FontWeight.w700,
                                    color: AppColors.primaryColor
                                )
                            ),
                            Padding(
                                padding: EdgeInsets.symmetric(
                                    vertical: MediaQuery.sizeOf(context).height * 0.015
                                ),
                                child: Divider(
                                    color: AppColors.blackColor.withOpacity(0.2)
                                )
                            ),
                            Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: <Widget>[
                                  Text(
                                      AppLocalizations.of(context)!.storeID,
                                      style: GoogleFonts.inter(
                                          fontSize: 12.sp,
                                          fontWeight: FontWeight.w400,
                                          color: AppColors.blackColor.withOpacity(0.5)
                                      )
                                  ),
                                  Text(
                                      widget.data.outletStoreId.toString(),
                                      style: GoogleFonts.inter(
                                          fontSize: 12.sp,
                                          fontWeight: FontWeight.w400,
                                          color: AppColors.blackColor
                                      )
                                  )
                                ]
                            ),
                            SizedBox(
                                height: MediaQuery.sizeOf(context).height * 0.03
                            ),
                            Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: <Widget>[
                                  Text(
                                      AppLocalizations.of(context)!.location,
                                      style: GoogleFonts.inter(
                                          fontSize: 12.sp,
                                          fontWeight: FontWeight.w400,
                                          color: AppColors.blackColor.withOpacity(0.5)
                                      )
                                  ),
                                  Row(
                                      children: <Widget>[
                                        SvgPicture.asset(
                                          'assets/images/location_navigator.svg',
                                          colorFilter: const ColorFilter.mode(AppColors.blackColor, BlendMode.srcIn),
                                        ),
                                        Text(
                                            widget.data.outletLocation.toString(),
                                            style: GoogleFonts.inter(
                                                fontSize: 12.sp,
                                                fontWeight: FontWeight.w400,
                                                color: AppColors.blackColor
                                            )
                                        )
                                      ]
                                  )
                                ]
                            ),
                            SizedBox(
                                height: MediaQuery.sizeOf(context).height * 0.03
                            ),
                            Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: <Widget>[
                                  Text(
                                      AppLocalizations.of(context)!.phoneNumber,
                                      style: GoogleFonts.inter(
                                          fontSize: 12.sp,
                                          fontWeight: FontWeight.w400,
                                          color: AppColors.blackColor.withOpacity(0.5)
                                      )
                                  ),
                                  Text(
                                      widget.data.outletNumber.toString(),
                                      style: GoogleFonts.inter(
                                          fontSize: 12.sp,
                                          fontWeight: FontWeight.w400,
                                          color: AppColors.blackColor
                                      )
                                  )
                                ]
                            ),
                            SizedBox(
                                height: MediaQuery.sizeOf(context).height * 0.045
                            ),
                            Text(
                                AppLocalizations.of(context)!.paymentDetails,
                                style: GoogleFonts.inter(
                                    fontSize: 13.sp,
                                    fontWeight: FontWeight.w400,
                                    color: AppColors.blackColor
                                )
                            ),
                            SizedBox(
                                height: MediaQuery.sizeOf(context).height * 0.03
                            ),
                            SizedBox(
                                height: MediaQuery.sizeOf(context).height / 2.1,
                                child: ListView.builder(
                                    shrinkWrap: true,
                                    itemCount: successState.items.data!.length,
                                    itemBuilder: (BuildContext context, int index){

                                      return Column(
                                          children: <Widget>[
                                            ListTile(
                                                title: Text(
                                                    '${AppLocalizations.of(context)!.cashInHandOn} ${successState.items.data![index].date}',
                                                    style: GoogleFonts.inter(
                                                        fontSize: 12.sp,
                                                        fontWeight: FontWeight.w400,
                                                        color: AppColors.blackColor
                                                    )
                                                ),
                                                trailing: Text(
                                                    '₹ ${successState.items.data![index].cash}',
                                                    style: GoogleFonts.inter(
                                                        fontSize: 12.sp,
                                                        fontWeight: FontWeight.w700,
                                                        color: AppColors.primaryColor
                                                    )
                                                )
                                            ),
                                            Divider(
                                                color: AppColors.blackColor.withOpacity(0.2)
                                            )
                                          ]
                                      );

                                    }
                                )
                            )
                          ]
                      )
                  ),
                  floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
                  floatingActionButton: Container(
                      height: MediaQuery.sizeOf(context).height * 0.07,
                      decoration: BoxDecoration(
                          color: AppColors.primaryColor,
                          borderRadius: BorderRadius.circular(8)
                      ),
                      width: MediaQuery.sizeOf(context).width / 1.1,
                      padding: EdgeInsets.symmetric(
                          horizontal: MediaQuery.sizeOf(context).width * 0.03
                      ),
                      child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: <Widget>[
                            Text(
                                AppLocalizations.of(context)!.total,
                                style: GoogleFonts.inter(
                                    fontSize: 16.sp,
                                    fontWeight: FontWeight.w500,
                                    color: AppColors.whiteColor
                                )
                            ),
                            Text(
                                Utils.formatAmount(double.parse(_salesBloc.cashTotal.toString())),
                                style: GoogleFonts.inter(
                                    fontSize: 16.sp,
                                    fontWeight: FontWeight.w500,
                                    color: AppColors.whiteColor
                                )
                            )
                          ]
                      )
                  )
              );

            case StocksSalesOutletDetailErrorState:
              return Scaffold(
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
    );

  }

}