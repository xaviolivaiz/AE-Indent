import 'package:ae_indent/l10n/app_localization.dart';
import 'package:ae_indent/src/features/sales/bloc/sales_bloc.dart';
import 'package:ae_indent/src/features/sales/bloc/sales_event.dart';
import 'package:ae_indent/src/features/sales/bloc/sales_state.dart';
import 'package:ae_indent/src/models/api_models/add_stock_sale_model.dart';
import 'package:ae_indent/src/models/api_models/stocks_data_model.dart';
import 'package:ae_indent/src/res/colors/app_colors.dart';
import 'package:ae_indent/src/res/components/appbar_widgets.dart';
import 'package:ae_indent/src/res/components/auth/form_validation.dart';
import 'package:ae_indent/src/res/components/loading_button.dart';
import 'package:ae_indent/src/utils/date_format.dart';
import 'package:ae_indent/src/utils/routes/routes_name.dart';
import 'package:ae_indent/src/utils/utils.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:google_fonts/google_fonts.dart';

class CounterBillingOverview extends StatefulWidget {

  final AddStockSaleModel data;
  final List<Data> productData;
  final String grandTotal;
  final String pendingTotal;

  const CounterBillingOverview({super.key, required this.data, required this.productData, required this.grandTotal, required this.pendingTotal});

  @override
  State<CounterBillingOverview> createState() => _CounterBillingOverviewState();
}

class _CounterBillingOverviewState extends State<CounterBillingOverview> {

  final AppbarWidgets _appbarWidgets = AppbarWidgets();
  final FocusNode _cashFocus = FocusNode();
  final TextEditingController _cash = TextEditingController();
  final SalesBloc _salesBloc = SalesBloc();

  @override
  void dispose() {

    super.dispose();
    _cashFocus.dispose();
    _cash.dispose();

  }

  @override
  Widget build(BuildContext context) {

    const OutlineInputBorder outlinedBorder = OutlineInputBorder(
        borderRadius: BorderRadius.all(
            Radius.circular(8)
        ),
        borderSide: BorderSide(
            color: AppColors.outlineBorderColor,
            width: 1.3
        )
    );

    return Scaffold(
        backgroundColor: AppColors.whiteColor,
        appBar: AppBar(
            leading: _appbarWidgets.leadingBackButton(
                onPressed: ()=> Navigator.pop(context)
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
                crossAxisAlignment: CrossAxisAlignment.end,
                children: <Widget>[
                  ListTile(
                      tileColor: AppColors.whiteColor,
                      title: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: <Widget>[
                            Text(
                                widget.data.outletName.toString(),
                                style: GoogleFonts.inter(
                                    fontSize: 12.sp,
                                    fontWeight: FontWeight.w400,
                                    color: AppColors.blackColor
                                )
                            ),
                            Text(
                                widget.data.outletStoreId.toString(),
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
                                widget.data.outletLocation.toString(),
                                style: GoogleFonts.inter(
                                    fontSize: 11.sp,
                                    fontWeight: FontWeight.w400,
                                    color: AppColors.primaryColor
                                )
                            )
                          ]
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
                  Align(
                      alignment: Alignment.centerLeft,
                      child: Text(
                          AppLocalizations.of(context)!.addProducts,
                          style: GoogleFonts.inter(
                              fontSize: 12.sp,
                              fontWeight: FontWeight.w500,
                              color: AppColors.blackColor
                          )
                      )
                  ),
                  Expanded(
                      child: ListView.builder(
                          padding: EdgeInsets.only(
                              bottom: MediaQuery.sizeOf(context).height * 0.013
                          ),
                          shrinkWrap: true,
                          itemCount: widget.productData.length,
                          itemBuilder: (BuildContext context, int index){

                            final Data listValue = widget.productData[index];

                            return listValue.quantity!.toInt() == 0 ?
                            const SizedBox() :
                            Padding(
                                padding: EdgeInsets.symmetric(
                                    vertical: MediaQuery.sizeOf(context).height * 0.013
                                ),
                                child: ListTile(
                                    leading: Container(
                                        width: MediaQuery.sizeOf(context).width * 0.13,
                                        height: double.infinity,
                                        padding: EdgeInsets.symmetric(
                                            vertical: MediaQuery.sizeOf(context).height * 0.01
                                        ),
                                        decoration: BoxDecoration(
                                            borderRadius: BorderRadius.circular(8),
                                            color: AppColors.productImageBgColor,
                                            image: DecorationImage(
                                                fit: BoxFit.cover,
                                                image: CachedNetworkImageProvider(
                                                    listValue.imageUrl.toString()
                                                )
                                            )
                                        )
                                    ),
                                    title: Text(
                                        listValue.productName.toString(),
                                        style: GoogleFonts.inter(
                                            fontSize: 12.sp,
                                            fontWeight: FontWeight.w400,
                                            color: AppColors.blackColor
                                        )
                                    ),
                                    trailing: Wrap(
                                        crossAxisAlignment: WrapCrossAlignment.center,
                                        children: <Widget>[
                                          Container(
                                              padding: EdgeInsets.symmetric(
                                                  vertical: MediaQuery.sizeOf(context).height * 0.01,
                                                  horizontal: MediaQuery.sizeOf(context).width * 0.03
                                              ),
                                              decoration: BoxDecoration(
                                                  borderRadius: BorderRadius.circular(8),
                                                  color: AppColors.greenColor
                                              ),
                                              child: Text(
                                                  listValue.quantity.toString(),
                                                  style: GoogleFonts.inter(
                                                      fontSize: 12.sp,
                                                      fontWeight: FontWeight.w400,
                                                      color: AppColors.whiteColor
                                                  )
                                              )
                                          ),
                                          Padding(
                                              padding: EdgeInsets.symmetric(
                                                  horizontal: MediaQuery.sizeOf(context).width * 0.022
                                              ),
                                              child: Text(
                                                  '*',
                                                  style: GoogleFonts.inter(
                                                      fontSize: 13.sp,
                                                      fontWeight: FontWeight.w400,
                                                      color: AppColors.blackColor
                                                  )
                                              )
                                          ),
                                          Text(
                                              '₹${listValue.productPrice} =',
                                              style: GoogleFonts.inter(
                                                  fontSize: 12.sp,
                                                  fontWeight: FontWeight.w300,
                                                  color: AppColors.blackColor
                                              )
                                          ),
                                          Padding(
                                              padding: EdgeInsets.only(
                                                  left: MediaQuery.sizeOf(context).width * 0.018
                                              ),
                                              child: Text(
                                                  '₹${listValue.quantity!.toInt() * double.parse(listValue.productPrice.toString())}',
                                                  style: GoogleFonts.inter(
                                                      fontSize: 16.sp,
                                                      fontWeight: FontWeight.w700,
                                                      color: AppColors.blackColor
                                                  )
                                              )
                                          )
                                        ]
                                    )
                                )
                            );

                          }
                      )
                  ),
                  SizedBox(
                      height: MediaQuery.sizeOf(context).height / 2.8
                  )
                ]
            )
        ),
        bottomSheet: BlocConsumer<SalesBloc,SalesState>(
            bloc: _salesBloc,
            listenWhen: (SalesState salesPrevious, SalesState salesCurrent) => salesCurrent is SalesActionState,
            buildWhen: (SalesState salesPrevious, SalesState salesCurrent) => salesCurrent is !SalesActionState,
            listener: (BuildContext context , SalesState salesState){

              if(salesState is SalesSuccessNavigationState){

                Navigator.pushNamed(context, RoutesName.updateCounterSalesResponseActivity);

              }

              if(salesState is SalesFailureToastState){

                Utils.flushBarMessage(
                    title: AppLocalizations.of(context)!.error,
                    message: salesState.message,
                    context: context,
                    bgColor: AppColors.errorBgColor
                );

              }

            },
            builder: (BuildContext context, SalesState salesState){

              return BottomAppBar(
                  height: MediaQuery.sizeOf(context).height / 3,
                  color: AppColors.whiteColor,
                  shadowColor: AppColors.whiteColor,
                  elevation: 0,
                  child: Column(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: <Widget>[
                        Align(
                            alignment: Alignment.centerRight,
                            child: Column(
                                crossAxisAlignment: CrossAxisAlignment.end,
                                children: <Widget>[
                                  Text(
                                      '${AppLocalizations.of(context)!.todaySTotal} =   ${Utils.formatAmount(double.parse(widget.grandTotal.toString()))}',
                                      style: GoogleFonts.inter(
                                          fontSize: 14.sp,
                                          fontWeight: FontWeight.w400,
                                          color: AppColors.blackColor
                                      )
                                  ),
                                  SizedBox(
                                      height: MediaQuery.sizeOf(context).height * 0.01
                                  ),
                                  Text(
                                      '${AppLocalizations.of(context)!.outstanding} =   ${Utils.formatAmount(double.parse(widget.pendingTotal.toString()))}',
                                      style: GoogleFonts.inter(
                                          fontSize: 14.sp,
                                          fontWeight: FontWeight.w400,
                                          color: AppColors.blackColor
                                      )
                                  ),
                                  SizedBox(
                                      height: MediaQuery.sizeOf(context).height * 0.01
                                  ),
                                  Text(
                                      '${AppLocalizations.of(context)!.tOTALBILL} =   ${Utils.formatAmount(double.parse(widget.grandTotal) + double.parse(widget.pendingTotal))}',
                                      style: GoogleFonts.inter(
                                          fontSize: 16.sp,
                                          fontWeight: FontWeight.w600,
                                          color: AppColors.blackColor
                                      )
                                  )
                                ]
                            )
                        ),
                        Container(
                            alignment: Alignment.center,
                            height: MediaQuery.sizeOf(context).height * 0.05,
                            child: TextFormField(
                                focusNode: _cashFocus,
                                keyboardType: TextInputType.number,
                                controller: _cash,
                                textInputAction: TextInputAction.done,
                                inputFormatters: <TextInputFormatter>[
                                  FormValidation.allowedIntegers,
                                  FormValidation.ignoreDots
                                ],
                                decoration: InputDecoration(
                                    fillColor: AppColors.outletBgColor,
                                    filled: true,
                                    hintText: AppLocalizations.of(context)!.cashReceived,
                                    hintStyle: GoogleFonts.inter(
                                        color: AppColors.blackColor.withOpacity(0.2),
                                        fontWeight: FontWeight.w400,
                                        fontSize: 12.sp
                                    ),
                                    border: outlinedBorder,
                                    enabledBorder: outlinedBorder,
                                    focusedBorder: outlinedBorder
                                )
                            )
                        ),
                        LoadingButton(
                            title: AppLocalizations.of(context)!.updatePayment,
                            loading: salesState is AddSalesLoadingState ? true : false,
                            onPressed: (){

                              if(FormValidation.isEmpty(_cash.text)){

                                Utils.toastMessage(
                                    message: AppLocalizations.of(context)!.enterCashReceived,
                                    bgColor: AppColors.errorBgColor
                                );

                              }else if(int.parse(_cash.text) > (double.parse(widget.grandTotal) + double.parse(widget.pendingTotal))){

                                Utils.toastMessage(
                                    message: AppLocalizations.of(context)!.receivedCashCannotBeHigherThanTotalAmount,
                                    bgColor: AppColors.errorBgColor
                                );

                              }else{

                                final AddStockSaleModel data = AddStockSaleModel(
                                    productDetails: widget.data.productDetails,
                                    outletName: widget.data.outletName,
                                    outletNumber: widget.data.outletNumber,
                                    outletLocation: widget.data.outletLocation,
                                    outletStoreId: widget.data.outletStoreId,
                                    cash: _cash.text,
                                    date: DateFormat.changeDateFormat(DateTime.now().toString().split(' ').first),
                                    balance: (double.parse(widget.data.balance.toString()) - int.parse(_cash.text)).toString(),
                                    total: widget.data.total,
                                    empId: widget.data.empId,
                                    outstanding: widget.data.outstanding
                                );

                                _salesBloc.add(AddStockSalesEvent(
                                    data: data
                                ));

                              }

                            },
                            btnWidth: double.infinity,
                            btnHeight: MediaQuery.sizeOf(context).height * 0.066
                        )
                      ]
                  )
              );

            }
        )
    );

  }

}