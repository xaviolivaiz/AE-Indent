import 'package:ae_indent/src/features/product/bloc/purchased_product_bloc.dart';
import 'package:ae_indent/src/features/product/bloc/purchased_product_event.dart';
import 'package:ae_indent/src/features/product/bloc/purchased_product_state.dart';
import 'package:ae_indent/src/models/api_models/outlets_data_model.dart' as outlet_model;
import 'package:ae_indent/src/models/api_models/purchased_product_detail_model.dart';
import 'package:ae_indent/src/res/colors/app_colors.dart';
import 'package:ae_indent/src/res/components/appbar_widgets.dart';
import 'package:ae_indent/src/utils/routes/routes_name.dart';
import 'package:ae_indent/src/utils/utils.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:google_fonts/google_fonts.dart';

class CounterPurchasedDetails extends StatefulWidget {

  final outlet_model.Data data;

  const CounterPurchasedDetails({super.key, required this.data});

  @override
  State<CounterPurchasedDetails> createState() => _CounterPurchasedDetailsState();
}

class _CounterPurchasedDetailsState extends State<CounterPurchasedDetails> {

  final AppbarWidgets _appbarWidgets = AppbarWidgets();
  final PurchasedProductBloc _purchasedProductBloc = PurchasedProductBloc();

  @override
  void initState() {

    super.initState();

    _purchasedProductBloc.add(PurchasedProductDetailFetchEvent(
        outlet: widget.data.name.toString()
    ));

  }

  @override
  Widget build(BuildContext context) {

    return PopScope(
        canPop: false,
        onPopInvokedWithResult: (bool val, Object? res)=> Navigator.pushNamed(context, RoutesName.counterPurchasedOutletsActivity),
        child: Scaffold(
            backgroundColor: AppColors.whiteColor,
            appBar: AppBar(
                backgroundColor: AppColors.whiteColor,
                leading: _appbarWidgets.leadingBackButton(
                    onPressed: ()=> Navigator.pushNamed(context, RoutesName.counterPurchasedOutletsActivity)
                ),
                title: _appbarWidgets.appbarTitle(
                    title: 'Purchased details'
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
                                    widget.data.name.toString(),
                                    style: GoogleFonts.inter(
                                        fontSize: 12.sp,
                                        fontWeight: FontWeight.w400,
                                        color: AppColors.blackColor
                                    )
                                ),
                                Text(
                                    widget.data.storeId.toString(),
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
                                    widget.data.location.toString(),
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
                      Row(
                          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                          children: <Widget>[
                            Text(
                                'Date',
                                style: GoogleFonts.inter(
                                    color: AppColors.blackColor,
                                    fontWeight: FontWeight.w500,
                                    fontSize: 14.sp
                                )
                            ),
                            Text(
                                'Bill Amount',
                                style: GoogleFonts.inter(
                                    color: AppColors.blackColor,
                                    fontWeight: FontWeight.w500,
                                    fontSize: 14.sp
                                )
                            ),
                            Text(
                                'Cash Received',
                                style: GoogleFonts.inter(
                                    color: AppColors.blackColor,
                                    fontWeight: FontWeight.w500,
                                    fontSize: 14.sp
                                )
                            )
                          ]
                      ),
                      SizedBox(
                          height: MediaQuery.sizeOf(context).height * 0.018
                      ),
                      BlocConsumer<PurchasedProductBloc,PurchasedProductState>(
                          bloc: _purchasedProductBloc,
                          listener: (BuildContext context, PurchasedProductState state){},
                          builder: (BuildContext context, PurchasedProductState state){

                            switch(state.runtimeType){

                              case PurchasedProductDetailLoadingState:
                                return const Center(
                                    child: CircularProgressIndicator(
                                        color: AppColors.primaryColor
                                    )
                                );

                              case PurchasedProductDetailSuccessState:
                                final PurchasedProductDetailSuccessState successState = state as PurchasedProductDetailSuccessState;
                                return Expanded(
                                    child: ListView.builder(
                                        shrinkWrap: true,
                                        itemCount: successState.items.data!.length,
                                        padding: EdgeInsets.symmetric(
                                            vertical: MediaQuery.sizeOf(context).height * 0.013
                                        ),
                                        itemBuilder: (BuildContext context, int index){

                                          final Data listValue = successState.items.data![index];

                                          return Padding(
                                              padding: EdgeInsets.symmetric(
                                                  vertical: MediaQuery.sizeOf(context).height * 0.008
                                              ),
                                              child: InkWell(
                                                  onTap: ()=> Navigator.pushNamed(context, RoutesName.counterPurchasedProductsActivity, arguments: listValue),
                                                  child: Container(
                                                      alignment: Alignment.center,
                                                      color: AppColors.outletBgColor,
                                                      padding: EdgeInsets.symmetric(
                                                          vertical: MediaQuery.sizeOf(context).height * 0.01
                                                      ),
                                                      child: Row(
                                                          mainAxisAlignment: MainAxisAlignment.spaceAround,
                                                          children: <Widget>[
                                                            Text(
                                                                listValue.date.toString(),
                                                                style: GoogleFonts.inter(
                                                                    color: AppColors.blackColor,
                                                                    fontWeight: FontWeight.w500,
                                                                    fontSize: 13.sp
                                                                )
                                                            ),
                                                            Flexible(
                                                                child: Text(
                                                                    Utils.formatAmount(double.parse(listValue.total.toString())),
                                                                    style: GoogleFonts.inter(
                                                                        color: AppColors.blackColor,
                                                                        fontWeight: FontWeight.w700,
                                                                        fontSize: 16.sp
                                                                    )
                                                                )
                                                            ),
                                                            Flexible(
                                                                child: Text(
                                                                    Utils.formatAmount(double.parse(listValue.cash.toString())),
                                                                    style: GoogleFonts.inter(
                                                                        color: AppColors.blackColor,
                                                                        fontWeight: FontWeight.w700,
                                                                        fontSize: 16.sp
                                                                    )
                                                                )
                                                            )
                                                          ]
                                                      )
                                                  )
                                              )
                                          );

                                        }
                                    )
                                );

                              case PurchasedProductDetailErrorState:
                                return const Center(
                                    child: Text(
                                        'something went wrong'
                                    )
                                );

                              default:
                                return Container();

                            }

                          }
                      )
                    ]
                )
            )
        )
    );

  }

}