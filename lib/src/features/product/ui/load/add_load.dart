import 'dart:developer';

import 'package:ae_indent/src/features/product/bloc/load_bloc.dart';
import 'package:ae_indent/src/features/product/bloc/load_event.dart';
import 'package:ae_indent/src/features/product/bloc/load_state.dart';
import 'package:ae_indent/src/features/product/bloc/product_bloc.dart';
import 'package:ae_indent/src/features/product/bloc/product_event.dart';
import 'package:ae_indent/src/features/product/bloc/product_state.dart';
import 'package:ae_indent/src/models/api_models/add_load_product_model.dart';
import 'package:ae_indent/src/models/api_models/stocks_data_model.dart';
import 'package:ae_indent/src/res/colors/app_colors.dart';
import 'package:ae_indent/src/res/components/appbar_widgets.dart';
import 'package:ae_indent/src/res/components/auth/form_validation.dart';
import 'package:ae_indent/src/res/components/loading_button.dart';
import 'package:ae_indent/src/res/data_urls/api_urls.dart';
import 'package:ae_indent/src/utils/date_format.dart';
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

class AddLoad extends StatefulWidget {

  final String date;
  final String shift;
  final String empId;
  final String assignedEmail;

  const AddLoad({super.key, required this.date, required this.shift, required this.empId, required this.assignedEmail});

  @override
  State<AddLoad> createState() => _AddLoadState();
}

class _AddLoadState extends State<AddLoad> {

  final AppbarWidgets _appbarWidgets = AppbarWidgets();
  final ProductBloc _productBloc = ProductBloc();
  final FocusNode _passwordFocus = FocusNode();
  final LoadBloc _loadBloc = LoadBloc();
  final TextEditingController _password = TextEditingController();
  final FocusNode _searchFocus = FocusNode();
  final TextEditingController _search = TextEditingController();

  @override
  void initState() {

    super.initState();

    _productBloc.add(EmployeeStocksInitialFetchEvent(
      assignedEmail: widget.assignedEmail
    ));

    _search.addListener(() {

      if(_search.text == ''){

        _productBloc.add(EmployeeStocksInitialFetchEvent(
            assignedEmail: widget.assignedEmail
        ));

      }else{

        // _productBloc.add(SearchEmployeeStocksEvent(
        //     keyword: _search.text
        // ));

      }

    });

  }

  @override
  void dispose() {

    super.dispose();
    _passwordFocus.dispose();
    _password.dispose();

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
        onPopInvokedWithResult: (bool val, Object? res)=> Navigator.pushNamed(context, RoutesName.adminHomeActivity),
      child: BlocConsumer<LoadBloc,LoadState>(
          bloc: _loadBloc,
          buildWhen: (LoadState previous, LoadState current) => current is !LoadActionState,
          listener: (BuildContext context , LoadState state){

            if(state is LoadSuccessNavigationState){

              Navigator.pushNamed(context, RoutesName.addLoadResponseActivity);

            }

            if(state is LoadFailureToastState){

              Utils.flushBarMessage(
                  title: 'Error',
                  message: 'Product not added',
                  context: context,
                  bgColor: AppColors.errorBgColor
              );

            }

          },
          builder: (BuildContext context, LoadState state){

            return Scaffold(
                backgroundColor: AppColors.whiteColor,
                appBar: AppBar(
                    leading: _appbarWidgets.leadingBackButton(
                      onPressed: ()=> Navigator.pushNamed(context, RoutesName.adminHomeActivity)
                    ),
                    title: _appbarWidgets.appbarTitle(
                        title: 'Load'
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
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: <Widget>[
                                Text(
                                    widget.shift == '3' ?
                                    'Counter Sales' : 'Shift ${widget.shift}',
                                    style: GoogleFonts.inter(
                                        fontSize: 26.sp,
                                        fontWeight: FontWeight.w700,
                                        color: AppColors.primaryColor
                                    )
                                ),
                                Text(
                                    DateFormat.changeDateFormat(widget.date),
                                    style: GoogleFonts.inter(
                                        fontSize: 24.sp,
                                        fontWeight: FontWeight.w600,
                                        color: AppColors.primaryColor
                                    )
                                )
                              ]
                            ),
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
                                    )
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
                            BlocConsumer<ProductBloc,ProductState>(
                                bloc: _productBloc,
                                listener: (BuildContext context, ProductState state){},
                                builder: (BuildContext context, ProductState state){

                                  switch(state.runtimeType){

                                    case EmployeeStocksLoadingState:
                                      return const Center(
                                          child: CircularProgressIndicator()
                                      );

                                    case EmployeeStocksSuccessState:
                                      final EmployeeStocksSuccessState successState = state as EmployeeStocksSuccessState;
                                      return ListView.builder(
                                          shrinkWrap: true,
                                          physics: const NeverScrollableScrollPhysics(),
                                          itemCount: successState.items.data!.length,
                                          itemBuilder: (BuildContext context, int index){

                                            final Data listValue = successState.items.data![index];

                                            return Padding(
                                                padding: EdgeInsets.symmetric(
                                                    vertical: MediaQuery.sizeOf(context).height * 0.013
                                                ),
                                                child: listValue.maxQuantity!.toInt() <= 0 ?
                                                const SizedBox() :
                                                ListTile(
                                                    leading: Container(
                                                        width: MediaQuery.sizeOf(context).width * 0.13,
                                                        height: double.infinity,
                                                        padding: EdgeInsets.symmetric(
                                                            vertical: MediaQuery.sizeOf(context).height * 0.01
                                                        ),
                                                        decoration: BoxDecoration(
                                                            borderRadius: BorderRadius.circular(18),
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
                                                    subtitle: Text(
                                                        '₹ ${listValue.productPrice}',
                                                        style: GoogleFonts.inter(
                                                            fontSize: 16.sp,
                                                            fontWeight: FontWeight.w700,
                                                            color: AppColors.primaryColor
                                                        )
                                                    ),
                                                    trailing: Container(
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
                                                          maxLength: 4,
                                                            keyboardType: TextInputType.number,
                                                            textInputAction: TextInputAction.next,
                                                            inputFormatters: <TextInputFormatter>[
                                                              FormValidation.allowedIntegers,
                                                              FormValidation.ignoreDots,
                                                              TextFieldRangeValidation(0, int.parse(listValue.maxQuantity.toString()))
                                                            ],
                                                            textAlign: TextAlign.center,
                                                            onChanged: (String val){

                                                              if(val != ''){

                                                                if(int.parse(val) != 0){

                                                                  _productBloc.add(
                                                                      UpdateLoadProductsValue(
                                                                          itemId: listValue.id!.toInt(),
                                                                          newQuantity: int.parse(val)
                                                                      )
                                                                  );

                                                                }

                                                              }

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
                                            );

                                          }
                                      );

                                    case EmployeeStocksErrorState:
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
                            SizedBox(
                                height: MediaQuery.sizeOf(context).height * 0.1
                            )
                          ]
                      )
                  )
                ),
                bottomSheet: BlocBuilder<ProductBloc,ProductState>(
                  bloc: _productBloc,
                  buildWhen: (ProductState previous, ProductState current) => current is !ProductActionState,
                  builder: (BuildContext context, ProductState state){

                    switch(state.runtimeType){

                      case EmployeeStocksLoadingState:
                        return const Center(
                            child: CircularProgressIndicator()
                        );

                      case EmployeeStocksSuccessState:
                        final EmployeeStocksSuccessState successState = state as EmployeeStocksSuccessState;
                        return BottomAppBar(
                            color: AppColors.whiteColor,
                            shadowColor: AppColors.whiteColor,
                            elevation: 0,
                            child: LoadingButton(
                                title: 'Update',
                                btnWidth: double.infinity,
                                loading: state is AddLoadProductLoadingState ? true : false,
                                onPressed: (){

                                  showAdaptiveDialog(
                                      context: context,
                                      builder: (BuildContext context){

                                        return Dialog(
                                            shape: RoundedRectangleBorder(
                                                borderRadius: BorderRadius.circular(18)
                                            ),
                                            child: Container(
                                                height: MediaQuery.sizeOf(context).height / 4,
                                                decoration: BoxDecoration(
                                                    color: AppColors.whiteColor,
                                                    borderRadius: BorderRadius.circular(18)
                                                ),
                                                width: MediaQuery.sizeOf(context).width / 1.2,
                                                padding: EdgeInsets.symmetric(
                                                    horizontal: MediaQuery.sizeOf(context).width * 0.03
                                                ),
                                                child: Column(
                                                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                                                    children: <Widget>[
                                                      SizedBox(
                                                          height: MediaQuery.sizeOf(context).height * 0.066,
                                                          child: TextFormField(
                                                              focusNode: _passwordFocus,
                                                              controller: _password,
                                                              keyboardType: TextInputType.text,
                                                              textInputAction: TextInputAction.done,
                                                              inputFormatters: <TextInputFormatter>[
                                                                FormValidation.ignoreDots
                                                              ],
                                                              decoration: InputDecoration(
                                                                  filled: true,
                                                                  fillColor: AppColors.outletBgColor,
                                                                  hintText: 'Enter your password',
                                                                  hintStyle: GoogleFonts.inter(
                                                                      color: AppColors.blackColor.withOpacity(0.5),
                                                                      fontWeight: FontWeight.w400,
                                                                      fontSize: 12.sp
                                                                  ),
                                                                  border: OutlineInputBorder(
                                                                      borderRadius: const BorderRadius.all(
                                                                          Radius.circular(8)
                                                                      ),
                                                                      borderSide: BorderSide(
                                                                          color: AppColors.blackColor.withOpacity(0.2),
                                                                          width: 1.3
                                                                      )
                                                                  ),
                                                                  enabledBorder: OutlineInputBorder(
                                                                      borderRadius: const BorderRadius.all(
                                                                          Radius.circular(8)
                                                                      ),
                                                                      borderSide: BorderSide(
                                                                          color: AppColors.blackColor.withOpacity(0.2),
                                                                          width: 1.3
                                                                      )
                                                                  ),
                                                                  focusedBorder: OutlineInputBorder(
                                                                      borderRadius: const BorderRadius.all(
                                                                          Radius.circular(8)
                                                                      ),
                                                                      borderSide: BorderSide(
                                                                          color: AppColors.blackColor.withOpacity(0.2),
                                                                          width: 1.3
                                                                      )
                                                                  )
                                                              )
                                                          )
                                                      ),
                                                      LoadingButton(
                                                          title: 'Update',
                                                          loading: state is AddLoadProductLoadingState ? true : false,
                                                          onPressed: state is AddLoadProductLoadingState ? (){} :
                                                              (){

                                                            if(_password.text == 'ae123'){

                                                              log(_productBloc.selectedProductIds.length.toString());

                                                              if(_productBloc.selectedProductIds.isEmpty){

                                                                Utils.toastMessage(
                                                                    message: 'Pick atleast one product',
                                                                    bgColor: AppColors.errorBgColor
                                                                );

                                                              }else{

                                                                for(int i=0; i<successState.items.data!.length; i++){

                                                                  if(_productBloc.selectedProductIds.contains(successState.items.data![i].id!.toInt())){

                                                                    final Map<String,dynamic> data = AddLoadProductModel(
                                                                        id: successState.items.data![i].id,
                                                                        shift: int.parse(widget.shift),
                                                                        imageUrl: successState.items.data![i].imageUrl,
                                                                        productPrice: successState.items.data![i].productPrice,
                                                                        productDetails: successState.items.data![i].productDetails,
                                                                        productCategory: successState.items.data![i].productCategory,
                                                                        productName: successState.items.data![i].productName,
                                                                        date: DateFormat.changeDateFormat(widget.date),
                                                                        quantity: successState.items.data![i].quantity.toString(),
                                                                        maximumQuantity: successState.items.data![i].quantity.toString(),
                                                                        empId: widget.empId.toString()
                                                                    ).toJson();

                                                                    _loadBloc.add(
                                                                        AddLoadProductEvent(
                                                                            data: data
                                                                        )
                                                                    );

                                                                  }

                                                                }

                                                              }

                                                            }else{

                                                              Utils.toastMessage(
                                                                  message: 'Wrong Password',
                                                                  bgColor: AppColors.errorBgColor
                                                              );

                                                            }

                                                          },
                                                          btnWidth: double.infinity,
                                                          btnHeight: MediaQuery.sizeOf(context).height * 0.07
                                                      )
                                                    ]
                                                )
                                            )
                                        );

                                      }
                                  );

                                }
                            )
                        );

                      case EmployeeStocksErrorState:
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
            );

          }
      )
    );

  }

}