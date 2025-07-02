import 'package:ae_indent/l10n/app_localization.dart';
import 'package:ae_indent/src/features/product/bloc/purchased_product_bloc.dart';
import 'package:ae_indent/src/features/product/bloc/purchased_product_event.dart';
import 'package:ae_indent/src/features/product/bloc/purchased_product_state.dart';
import 'package:ae_indent/src/models/api_models/purchased_stocks_data_model.dart';
import 'package:ae_indent/src/models/api_models/stocks_sales_model.dart' as detail_model;
import 'package:ae_indent/src/res/colors/app_colors.dart';
import 'package:ae_indent/src/res/components/appbar_widgets.dart';
import 'package:ae_indent/src/utils/utils.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:google_fonts/google_fonts.dart';

class CounterPurchasedProducts extends StatefulWidget {

  final detail_model.Data data;

  const CounterPurchasedProducts({super.key, required this.data});

  @override
  State<CounterPurchasedProducts> createState() => _CounterPurchasedProductsState();
}

class _CounterPurchasedProductsState extends State<CounterPurchasedProducts> {

  final AppbarWidgets _appbarWidgets = AppbarWidgets();
  final PurchasedProductBloc _purchasedProductBloc = PurchasedProductBloc();

  @override
  void initState() {

    super.initState();

    _purchasedProductBloc.add(
        PurchasedStockFetchEvent(
            products: widget.data.productDetails.toString()
        )
    );

  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(
        backgroundColor: AppColors.whiteColor,
        appBar: AppBar(
            backgroundColor: AppColors.whiteColor,
            leading: _appbarWidgets.leadingBackButton(
                onPressed: ()=> Navigator.pop(context)
            ),
            title: _appbarWidgets.appbarTitle(
                title: AppLocalizations.of(context)!.purchasedDetails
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
                  ListTile(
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
                  Divider(
                      color: AppColors.blackColor.withOpacity(0.2)
                  ),
                  SizedBox(
                      height: MediaQuery.sizeOf(context).height * 0.03
                  ),
                  BlocConsumer<PurchasedProductBloc,PurchasedProductState>(
                      bloc: _purchasedProductBloc,
                      listener: (BuildContext context, PurchasedProductState state){},
                      builder: (BuildContext context, PurchasedProductState state){

                        switch(state.runtimeType){

                          case PurchasedStockLoadingState:
                            return const Center(
                                child: CircularProgressIndicator(
                                    color: AppColors.primaryColor
                                )
                            );

                          case PurchasedStockSuccessState:
                            final PurchasedStockSuccessState successState = state as PurchasedStockSuccessState;
                            return Expanded(
                                child: ListView.builder(
                                    shrinkWrap: true,
                                    itemCount: successState.items.length,
                                    padding: EdgeInsets.symmetric(
                                        vertical: MediaQuery.sizeOf(context).height * 0.013
                                    ),
                                    itemBuilder: (BuildContext context, int index){

                                      final PurchasedStocksDataModel listValue = successState.items[index];

                                      return Padding(
                                          padding: EdgeInsets.symmetric(
                                              vertical: MediaQuery.sizeOf(context).height * 0.013
                                          ),
                                          child: ListTile(
                                              isThreeLine: true,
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
                                              subtitle: Container(
                                                margin: EdgeInsets.symmetric(
                                                    vertical: MediaQuery.sizeOf(context).height * 0.013
                                                ),
                                                child: Wrap(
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
                                                              Utils.formatAmount(double.parse(listValue.totalProductPrice.toString())),
                                                              style: GoogleFonts.inter(
                                                                  fontSize: 16.sp,
                                                                  fontWeight: FontWeight.w700,
                                                                  color: AppColors.blackColor
                                                              )
                                                          )
                                                      )
                                                    ]
                                                ),
                                              )
                                          )
                                      );

                                    }
                                )
                            );

                          case PurchasedStockErrorState:
                            return Center(
                                child: Text(
                                    AppLocalizations.of(context)!.somethingWentWrong
                                )
                            );

                          default:
                            return Container();

                        }

                      }
                  ),
                  SizedBox(
                      height: MediaQuery.sizeOf(context).height / 2.8
                  )
                ]
            )
        ),
        bottomSheet: BlocConsumer<PurchasedProductBloc,PurchasedProductState>(
            bloc: _purchasedProductBloc,
            listener: (BuildContext context, PurchasedProductState state){},
            builder: (BuildContext context, PurchasedProductState state){

              switch(state.runtimeType){

                case PurchasedStockLoadingState:
                  return const Center(
                      child: CircularProgressIndicator(
                          color: AppColors.primaryColor
                      )
                  );

                case PurchasedStockSuccessState:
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
                                          '${AppLocalizations.of(context)!.billTotal} = ${Utils.formatAmount(_purchasedProductBloc.billTotal)}',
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
                                          '${AppLocalizations.of(context)!.outstanding} = ₹${widget.data.outstanding ?? 0}',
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
                                          '${AppLocalizations.of(context)!.tOTAL} = ${Utils.formatAmount(double.parse(widget.data.total.toString()))}',
                                          style: GoogleFonts.inter(
                                              fontSize: 16.sp,
                                              fontWeight: FontWeight.w600,
                                              color: AppColors.blackColor
                                          )
                                      ),
                                      SizedBox(
                                          height: MediaQuery.sizeOf(context).height * 0.01
                                      ),
                                      Text(
                                          '${AppLocalizations.of(context)!.cashReceived} = ${Utils.formatAmount(double.parse(widget.data.cash.toString()))}',
                                          style: GoogleFonts.inter(
                                              fontSize: 16.sp,
                                              fontWeight: FontWeight.w600,
                                              color: AppColors.blackColor
                                          )
                                      ),
                                      SizedBox(
                                          height: MediaQuery.sizeOf(context).height * 0.01
                                      ),
                                      Text(
                                          '${AppLocalizations.of(context)!.remaining} = ${Utils.formatAmount(double.parse(widget.data.balance.toString()))}',
                                          style: GoogleFonts.inter(
                                              fontSize: 16.sp,
                                              fontWeight: FontWeight.w600,
                                              color: AppColors.blackColor
                                          )
                                      )
                                    ]
                                )
                            )
                          ]
                      )
                  );

                case PurchasedStockErrorState:
                  return Center(
                      child: Text(
                          AppLocalizations.of(context)!.somethingWentWrong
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