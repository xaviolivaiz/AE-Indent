import 'dart:convert';

import 'package:ae_indent/src/features/product/bloc/load_bloc.dart';
import 'package:ae_indent/src/features/product/bloc/load_event.dart';
import 'package:ae_indent/src/features/product/bloc/load_state.dart';
import 'package:ae_indent/src/features/product/bloc/product_state.dart';
import 'package:ae_indent/src/features/sales/bloc/sales_bloc.dart';
import 'package:ae_indent/src/features/sales/bloc/sales_event.dart';
import 'package:ae_indent/src/features/sales/bloc/sales_state.dart';
import 'package:ae_indent/src/models/api_models/add_sale_model.dart';
import 'package:ae_indent/src/models/api_models/load_products_data_model.dart';
import 'package:ae_indent/src/models/api_models/outlets_data_model.dart' as outlet_data;
import 'package:ae_indent/src/models/provider_models/sales_provider.dart';
import 'package:ae_indent/src/res/colors/app_colors.dart';
import 'package:ae_indent/src/res/components/appbar_widgets.dart';
import 'package:ae_indent/src/res/components/auth/form_validation.dart';
import 'package:ae_indent/src/res/components/loading_button.dart';
import 'package:ae_indent/src/res/data_urls/api_urls.dart';
import 'package:ae_indent/src/utils/date_format.dart';
import 'package:ae_indent/src/utils/routes/routes_name.dart';
import 'package:ae_indent/src/utils/utils.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class SalesProduct extends StatefulWidget {

  final String date;
  final String shift;
  final outlet_data.Data data;

  const SalesProduct({super.key, required this.date, required this.shift, required this.data});

  @override
  State<SalesProduct> createState() => _SalesProductState();
}

class _SalesProductState extends State<SalesProduct> {

  final AppbarWidgets _appbarWidgets = AppbarWidgets();
  final FocusNode _cashFocus = FocusNode();
  final TextEditingController _cash = TextEditingController();
  final LoadBloc _loadBloc = LoadBloc();
  bool _loaded = false;
  final SalesBloc _salesBloc = SalesBloc();

  @override
  void initState() {

    super.initState();

    _loadBloc.add(LoadProductsFetchEvent(
        category: 'All'
    ));

  }

  @override
  void dispose() {

    super.dispose();
    _cashFocus.dispose();
    _cash.dispose();

  }

  @override
  Widget build(BuildContext context) {

    final double screenHeight = Utils.getActivityScreenHeight(context);
    final double screenWidth = Utils.getActivityScreenWidth(context);
    ScreenUtil.init(context);
    const OutlineInputBorder outlinedBorder = OutlineInputBorder(
        borderRadius: BorderRadius.all(
            Radius.circular(8)
        ),
        borderSide: BorderSide(
            color: AppColors.outlineBorderColor,
            width: 1.3
        )
    );
    final SalesProvider salesProvider = Provider.of<SalesProvider>(context);

    return PopScope(
      onPopInvoked: (bool res) => salesProvider.flushValues(),
      child: Scaffold(
          backgroundColor: AppColors.whiteColor,
          appBar: AppBar(
              leading: _appbarWidgets.leadingBackButton(
                  onPressed: () {

                    salesProvider.flushValues();
                    Navigator.pushNamed(context, RoutesName.salesOutletActivity, arguments: <String>[widget.date, widget.shift]);

                  }
              ),
              centerTitle: true,
              forceMaterialTransparency: true
          ),
          body: SingleChildScrollView(
              child: Padding(
                  padding: EdgeInsets.symmetric(
                      vertical: screenHeight * 0.01,
                      horizontal: screenWidth * 0.05
                  ),
                  child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: <Widget>[
                        SizedBox(
                            height: screenHeight * 0.03
                        ),
                        ListTile(
                            tileColor: AppColors.whiteColor,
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
                        Padding(
                            padding: EdgeInsets.symmetric(
                                vertical: screenHeight * 0.015
                            ),
                            child: Divider(
                                color: AppColors.blackColor.withOpacity(0.2)
                            )
                        ),
                        Text(
                            'Add Products',
                            style: GoogleFonts.inter(
                                fontSize: 12.sp,
                                fontWeight: FontWeight.w500,
                                color: AppColors.blackColor
                            )
                        ),
                        BlocConsumer<LoadBloc,LoadState>(
                            bloc: _loadBloc,
                            listener: (BuildContext context, LoadState state){},
                            builder: (BuildContext context, LoadState state){

                              switch(state.runtimeType){

                                case ProductLoadingState:
                                  return const Center(
                                      child: CircularProgressIndicator()
                                  );

                                case LoadProductsSuccessState:
                                  final LoadProductsSuccessState successState = state as LoadProductsSuccessState;

                                  WidgetsBinding.instance.addPostFrameCallback((_) {

                                    if(!_loaded){

                                      salesProvider.setTempItems(successState.items);
                                      salesProvider.setInitialTotal(successState.items.data as List<Data>);

                                    }

                                    _loaded = true;

                                  });

                                  return ListView.builder(
                                      shrinkWrap: true,
                                      physics: const NeverScrollableScrollPhysics(),
                                      itemCount: successState.items.data!.length,
                                      itemBuilder: (BuildContext context, int index){

                                        final Data listValue = successState.items.data![index];

                                        return Padding(
                                            padding: EdgeInsets.symmetric(
                                                vertical: screenHeight * 0.013
                                            ),
                                            child: ListTile(
                                                leading: Container(
                                                    width: screenWidth * 0.13,
                                                    height: double.infinity,
                                                    padding: EdgeInsets.symmetric(
                                                        vertical: screenHeight * 0.01
                                                    ),
                                                    decoration: BoxDecoration(
                                                        borderRadius: BorderRadius.circular(8),
                                                        color: AppColors.productImageBgColor
                                                    ),
                                                    child: CachedNetworkImage(
                                                        imageUrl: '${ApiUrls.imageUrl}/${listValue.imageUrl}'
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
                                                subtitle: RichText(
                                                    text: TextSpan(
                                                        text: listValue.productDetails,
                                                        style: GoogleFonts.inter(
                                                            fontSize: 16.sp,
                                                            fontWeight: FontWeight.w700,
                                                            color: AppColors.primaryColor
                                                        ),
                                                        children: <InlineSpan>[
                                                          TextSpan(
                                                              text: ' ₹${listValue.productPrice}',
                                                              style: GoogleFonts.inter(
                                                                  fontSize: 12.sp,
                                                                  fontWeight: FontWeight.w400,
                                                                  color: AppColors.primaryColor
                                                              )
                                                          )
                                                        ]
                                                    )
                                                ),
                                                trailing: Container(
                                                    width: screenWidth * 0.18,
                                                    alignment: Alignment.center,
                                                    height: screenHeight * 0.05,
                                                    child: Row(
                                                      children: <Widget>[
                                                        InkWell(
                                                          onTap: (){

                                                            if(int.parse(salesProvider.tempItems.data![index].quantity.toString()) > 0){

                                                              salesProvider.setQuantity(index, (int.parse(salesProvider.tempItems.data![index].quantity.toString()) - 1).toString());
                                                              salesProvider.setTotalValue(salesProvider.totalValue - (int.parse(salesProvider.tempItems.data![index].productPrice.toString())));

                                                            }

                                                          },
                                                          child: const Icon(
                                                            Icons.remove_circle_outline_sharp,
                                                            color: AppColors.primaryColor,
                                                            size: 16
                                                          )
                                                        ),
                                                        SizedBox(
                                                          width: screenWidth * 0.01
                                                        ),
                                                        Text(
                                                            _loadBloc.tempItems.data![index].quantity ?? '1',
                                                            style: GoogleFonts.inter(
                                                                color: AppColors.blackColor,
                                                                fontWeight: FontWeight.w500,
                                                                fontSize: 11.sp
                                                            )
                                                        ),
                                                        SizedBox(
                                                            width: screenWidth * 0.01
                                                        ),
                                                        InkWell(
                                                          onTap: (){

                                                            if(int.parse(salesProvider.tempItems.data![index].quantity.toString()) < int.parse(successState.items.data![index].quantity.toString())){

                                                              salesProvider.setQuantity(index, (int.parse(salesProvider.tempItems.data![index].quantity.toString()) + 1).toString());
                                                              salesProvider.setTotalValue(salesProvider.totalValue + (int.parse(salesProvider.tempItems.data![index].productPrice.toString())));

                                                            }

                                                          },
                                                          child: const Icon(
                                                              Icons.add_box_outlined,
                                                              color: AppColors.primaryColor,
                                                              size: 16
                                                          )
                                                        )
                                                      ]
                                                    )
                                                )
                                            )
                                        );

                                      }
                                  );

                                case ProductErrorState:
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
          ),
          bottomSheet: BlocConsumer<SalesBloc,SalesState>(
              bloc: _salesBloc,
              listenWhen: (SalesState previous, SalesState current) => current is SalesActionState,
              buildWhen: (SalesState previous, SalesState current) => current is !SalesActionState,
              listener: (BuildContext context , SalesState state){

                if(state is SalesSuccessNavigationState){

                  Navigator.pushNamed(context, RoutesName.updateSalesResponseActivity);

                }

                if(state is SalesFailureToastState){

                  Utils.flushBarMessage(
                      title: 'Error',
                      message: state.message,
                      context: context,
                      bgColor: AppColors.errorBgColor
                  );

                }

              },
              builder: (BuildContext context, SalesState state){

                return BottomAppBar(
                    height: screenHeight * 0.25,
                    color: AppColors.whiteColor,
                    shadowColor: AppColors.whiteColor,
                    elevation: 0,
                    child: Column(
                        mainAxisAlignment: MainAxisAlignment.spaceAround,
                        children: <Widget>[
                          Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: <Widget>[
                                Text(
                                    'Total',
                                    style: GoogleFonts.inter(
                                        fontWeight: FontWeight.w500,
                                        fontSize: 16.sp,
                                        color: AppColors.blackColor
                                    )
                                ),
                                Text(
                                    '₹ ${salesProvider.totalValue}',
                                    style: GoogleFonts.inter(
                                        fontWeight: FontWeight.w500,
                                        fontSize: 16.sp,
                                        color: AppColors.blackColor
                                    )
                                )
                              ]
                          ),
                          Container(
                              alignment: Alignment.center,
                              height: screenHeight * 0.05,
                              child: TextFormField(
                                  focusNode: _cashFocus,
                                  keyboardType: TextInputType.text,
                                  controller: _cash,
                                  textInputAction: TextInputAction.done,
                                  decoration: InputDecoration(
                                      fillColor: AppColors.productTileColor,
                                      filled: true,
                                      hintText: 'Cash Received',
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
                              title: 'Update Payment',
                              loading: state is AddSalesLoadingState ? true : false,
                              onPressed: (){

                                if(FormValidation.isEmpty(_cash.text)){

                                  Utils.toastMessage(
                                      message: 'Enter cash received',
                                      bgColor: AppColors.errorBgColor
                                  );

                                }else if(int.parse(_cash.text) > salesProvider.totalValue){

                                  Utils.toastMessage(
                                      message: 'Received cash cannot be higher than total amount',
                                      bgColor: AppColors.errorBgColor
                                  );

                                }else{

                                  final Map<String,dynamic> data = AddSaleModel(
                                      productDetails: jsonEncode(salesProvider.tempItems.data),
                                      date: DateFormat.changeDateFormat(widget.date),
                                      outletName: widget.data.name,
                                      outletNumber: widget.data.number,
                                      outletLocation: widget.data.location,
                                      outletStoreId: widget.data.storeId,
                                      cash: _cash.text,
                                      shift: widget.shift,
                                      balance: (salesProvider.totalValue - int.parse(_cash.text)).toString(),
                                      total: salesProvider.totalValue.toString()
                                  ).toJson();

                                  _salesBloc.add(AddSalesEvent(
                                      data: data
                                  ));

                                }

                              },
                              btnWidth: double.infinity,
                              btnHeight: screenHeight * 0.066
                          )
                        ]
                    )
                );

              }
          )
      )
    );

  }

}