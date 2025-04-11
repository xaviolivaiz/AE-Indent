import 'dart:convert';

import 'package:ae_indent/src/features/auth/reposiory/auth_repository.dart';
import 'package:ae_indent/src/features/product/bloc/load_bloc.dart';
import 'package:ae_indent/src/features/product/bloc/load_event.dart';
import 'package:ae_indent/src/features/product/bloc/load_state.dart';
import 'package:ae_indent/src/features/product/bloc/product_state.dart';
import 'package:ae_indent/src/features/sales/bloc/sales_bloc.dart';
import 'package:ae_indent/src/features/sales/bloc/sales_state.dart';
import 'package:ae_indent/src/models/api_models/add_sale_model.dart';
import 'package:ae_indent/src/models/api_models/load_products_data_model.dart';
import 'package:ae_indent/src/models/api_models/outlets_data_model.dart' as outlet_data;
import 'package:ae_indent/src/models/local_models/user_data_model.dart';
import 'package:ae_indent/src/res/colors/app_colors.dart';
import 'package:ae_indent/src/res/components/appbar_widgets.dart';
import 'package:ae_indent/src/res/components/auth/form_validation.dart';
import 'package:ae_indent/src/res/components/loading_button.dart';
import 'package:ae_indent/src/res/data_urls/api_urls.dart';
import 'package:ae_indent/src/utils/routes/routes_name.dart';
import 'package:ae_indent/src/utils/text_range_validation.dart';
import 'package:ae_indent/src/utils/utils.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:google_fonts/google_fonts.dart';

class BillingProducts extends StatefulWidget {

  final String date;
  final String shift;
  final outlet_data.Data data;

  const BillingProducts({super.key, required this.date, required this.shift, required this.data});

  @override
  State<BillingProducts> createState() => _BillingProductsState();
}

class _BillingProductsState extends State<BillingProducts> {

  final AppbarWidgets _appbarWidgets = AppbarWidgets();
  final LoadBloc _loadBloc = LoadBloc();
  final SalesBloc _salesBloc = SalesBloc();
  final FocusNode _searchFocus = FocusNode();
  final TextEditingController _search = TextEditingController();
  final AuthRepository _authRepository = AuthRepository();

  @override
  void initState() {

    super.initState();
    
    _authRepository.fetchSavedUser().then((UserDataModel value) {

      _loadBloc.add(LoadBillingProductsFetchEvent(
        date: widget.date,
          shift: widget.shift,
          outlet: widget.data.name,
          empId: value.empId.toString()
      ));

      _search.addListener(() {

        if(_search.text != ''){

          _loadBloc.add(SearchBillingProductsEvent(
            keyword: _search.text,
              date: widget.date,
              shift: widget.shift,
              outlet: widget.data.name,
              empId: value.empId.toString()
          ));

        }else{

          _loadBloc.add(LoadBillingProductsFetchEvent(
              date: widget.date,
              shift: widget.shift,
              outlet: widget.data.name,
              empId: value.empId.toString()
          ));

        }

      });

    });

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

    return PopScope(
        canPop: false,
        onPopInvoked: (bool val)=> Navigator.pushNamed(context, RoutesName.billingOutletsActivity, arguments: <String>[widget.date, widget.shift]),
        child: Scaffold(
            backgroundColor: AppColors.whiteColor,
            appBar: AppBar(
                leading: _appbarWidgets.leadingBackButton(
                    onPressed: ()=> Navigator.pushNamed(context, RoutesName.billingOutletsActivity, arguments: <String>[widget.date, widget.shift])
                ),
                centerTitle: true,
                forceMaterialTransparency: true
            ),
            body: SingleChildScrollView(
                child: Padding(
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
                          SizedBox(
                              height: MediaQuery.sizeOf(context).height * 0.066,
                              child: TextFormField(
                                  focusNode: _searchFocus,
                                  keyboardType: TextInputType.text,
                                  controller: _search,
                                  textInputAction: TextInputAction.done,
                                  decoration: InputDecoration(
                                      prefixIcon: Padding(
                                          padding: EdgeInsets.symmetric(
                                              vertical: MediaQuery.sizeOf(context).height * 0.013
                                          ),
                                          child: SvgPicture.asset(
                                              'assets/images/ic_search.svg'
                                          )
                                      ),
                                      hintText: 'Search',
                                      hintStyle: GoogleFonts.inter(
                                          color: AppColors.outlineBorderColor,
                                          fontWeight: FontWeight.w400,
                                          fontSize: 12.sp
                                      ),
                                      border: outlinedBorder,
                                      enabledBorder: outlinedBorder,
                                      focusedBorder: outlinedBorder
                                  ),
                                  onFieldSubmitted: (String val){}
                              )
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
                                  vertical: MediaQuery.sizeOf(context).height * 0.015
                              ),
                              child: Divider(
                                  color: AppColors.blackColor.withOpacity(0.2)
                              )
                          ),
                          Text(
                              'Products List',
                              style: GoogleFonts.inter(
                                  fontSize: 12.sp,
                                  fontWeight: FontWeight.w500,
                                  color: AppColors.blackColor
                              )
                          ),
                          BlocConsumer<LoadBloc,LoadState>(
                              bloc: _loadBloc,
                              listenWhen: (LoadState previous,LoadState current) => current is LoadActionState,
                              buildWhen: (LoadState previous,LoadState current) => current is !LoadActionState,
                              listener: (BuildContext context, LoadState state){},
                              builder: (BuildContext context, LoadState state){

                                switch(state.runtimeType){

                                  case ProductLoadingState:
                                    return const Center(
                                        child: CircularProgressIndicator()
                                    );

                                  case LoadProductsSuccessState:

                                    final LoadProductsSuccessState successState = state as LoadProductsSuccessState;

                                    return ListView.builder(
                                        padding: EdgeInsets.only(
                                            bottom: MediaQuery.sizeOf(context).height * 0.013
                                        ),
                                        shrinkWrap: true,
                                        physics: const NeverScrollableScrollPhysics(),
                                        itemCount: successState.items.data!.length,
                                        itemBuilder: (BuildContext context, int index){

                                          final Data listValue = successState.items.data![index];

                                          return listValue.maxQuantity!.toInt() <= 0 ?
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
                                                                  '${ApiUrls.imageUrl}${listValue.imageUrl}'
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
                                                      width: MediaQuery.sizeOf(context).width * 0.18,
                                                      alignment: Alignment.center,
                                                      height: MediaQuery.sizeOf(context).height * 0.05,
                                                      child: Container(
                                                          decoration: BoxDecoration(
                                                              borderRadius: BorderRadius.circular(8),
                                                              border: Border.all(
                                                                  color: AppColors.outlineBorderColor,
                                                                  width: 1.3
                                                              )
                                                          ),
                                                          width: MediaQuery.sizeOf(context).width * 0.18,
                                                          alignment: Alignment.center,
                                                          height: MediaQuery.sizeOf(context).height * 0.05,
                                                          child: TextFormField(
                                                              maxLength: 3,
                                                              keyboardType: TextInputType.number,
                                                              textInputAction: TextInputAction.next,
                                                              inputFormatters: <TextInputFormatter>[
                                                                FormValidation.allowedIntegers,
                                                                FormValidation.ignoreDots,
                                                                TextFieldRangeValidation(0, int.parse(listValue.maxQuantity.toString()))
                                                              ],
                                                              textAlign: TextAlign.center,
                                                              onChanged: (String val){

                                                                _loadBloc.add(
                                                                    UpdateSalesLoadProductsValue(
                                                                        itemId: listValue.id!.toInt(),
                                                                        newQuantity: val == '' || val == '0' ? 0 : int.parse(val),
                                                                        totalProductPrice: int.parse(val == '' || val == '0' ? '0' : val) * int.parse(listValue.productPrice.toString())
                                                                    )
                                                                );

                                                              },
                                                              decoration: InputDecoration(
                                                                  counterText: '',
                                                                  hintText: 'qty',
                                                                  hintStyle: GoogleFonts.inter(
                                                                      color: AppColors.blackColor.withOpacity(0.5),
                                                                      fontWeight: FontWeight.w400,
                                                                      fontSize: 11.sp
                                                                  ),
                                                                  border: InputBorder.none,
                                                                  enabledBorder: InputBorder.none
                                                              )
                                                          )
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
                          ),
                          BlocConsumer<SalesBloc,SalesState>(
                              bloc: _salesBloc,
                              listenWhen: (SalesState salesPrevious, SalesState salesCurrent) => salesCurrent is SalesActionState,
                              buildWhen: (SalesState salesPrevious, SalesState salesCurrent) => salesCurrent is !SalesActionState,
                              listener: (BuildContext context , SalesState salesState){

                                if(salesState is SalesSuccessNavigationState){

                                  Navigator.pushNamed(context, RoutesName.updateSalesResponseActivity);

                                }

                                if(salesState is SalesFailureToastState){

                                  Utils.flushBarMessage(
                                      title: 'Error',
                                      message: salesState.message,
                                      context: context,
                                      bgColor: AppColors.errorBgColor
                                  );

                                }

                              },
                              builder: (BuildContext context, SalesState salesState){

                                return BlocConsumer<LoadBloc,LoadState>(
                                    bloc: _loadBloc,
                                    listenWhen: (LoadState previous,LoadState current) => current is LoadActionState,
                                    buildWhen: (LoadState previous,LoadState current) => current is !LoadActionState,
                                    listener: (BuildContext context, LoadState state){},
                                    builder: (BuildContext context, LoadState state){

                                      switch(state.runtimeType){

                                        case ProductLoadingState:
                                          return const Center(
                                              child: CircularProgressIndicator()
                                          );

                                        case LoadProductsSuccessState:

                                          final LoadProductsSuccessState successState = state as LoadProductsSuccessState;

                                          return LoadingButton(
                                              title: 'Next',
                                              onPressed: (){

                                                final List<Data> productData = <Data>[];

                                                for(int i=0; i<successState.items.data!.length; i++){

                                                  if(_loadBloc.selectedSaleIds.contains(successState.items.data![i].id!.toInt())){

                                                    productData.add(successState.items.data![i]);

                                                  }

                                                }

                                                _authRepository.fetchSavedUser().then((UserDataModel val){

                                                  final AddSaleModel data = AddSaleModel(
                                                      productDetails: jsonEncode(productData),
                                                      date: widget.date,
                                                      outletName: widget.data.name,
                                                      outletNumber: widget.data.number,
                                                      outletLocation: widget.data.location,
                                                      outletStoreId: widget.data.storeId,
                                                      cash: '',
                                                      shift: widget.shift,
                                                      balance: (_loadBloc.grandTotal + _loadBloc.pendingAmount).toString(),
                                                      total: (_loadBloc.grandTotal + _loadBloc.pendingAmount).toString(),
                                                      empId: val.empId
                                                  );

                                                  Navigator.pushNamed(context, RoutesName.billingOverviewActivity, arguments: <dynamic>[data, productData, _loadBloc.grandTotal.toString(), _loadBloc.pendingAmount.toString()]);

                                                });

                                              },
                                              btnWidth: double.infinity,
                                              btnHeight: MediaQuery.sizeOf(context).height * 0.066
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
                                );

                              }
                          )
                        ]
                    )
                )
            )
        )
    );

  }

}