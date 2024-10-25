import 'dart:developer';

import 'package:ae_indent/src/features/product/bloc/load_bloc.dart';
import 'package:ae_indent/src/features/product/bloc/load_event.dart';
import 'package:ae_indent/src/features/product/bloc/load_state.dart';
import 'package:ae_indent/src/features/product/bloc/product_bloc.dart';
import 'package:ae_indent/src/features/product/bloc/product_event.dart';
import 'package:ae_indent/src/features/product/bloc/product_state.dart';
import 'package:ae_indent/src/models/api_models/add_load_product_model.dart';
import 'package:ae_indent/src/models/api_models/products_data_model.dart';
import 'package:ae_indent/src/res/colors/app_colors.dart';
import 'package:ae_indent/src/res/components/appbar_widgets.dart';
import 'package:ae_indent/src/res/components/auth/form_validation.dart';
import 'package:ae_indent/src/res/components/loading_button.dart';
import 'package:ae_indent/src/res/data_urls/api_urls.dart';
import 'package:ae_indent/src/utils/date_format.dart';
import 'package:ae_indent/src/utils/extensions.dart';
import 'package:ae_indent/src/utils/routes/routes_name.dart';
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

  const AddLoad({super.key, required this.date, required this.shift});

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

    _productBloc.add(ProductsInitialFetchEvent());

    _search.addListener(() {

      if(_search.text == ''){

        _productBloc.add(ProductsInitialFetchEvent());

      }else{

        _productBloc.add(SearchProductsEvent(
            keyword: _search.text
        ));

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

    final double screenHeight = Utils.getActivityScreenHeight(context);
    final double screenWidth = Utils.getActivityScreenWidth(context);
    ScreenUtil.init(context);
    const OutlineInputBorder outlinedBorder =  OutlineInputBorder(
        borderRadius: BorderRadius.all(
            Radius.circular(8)
        ),
        borderSide: BorderSide(
            color: AppColors.outlineBorderColor,
            width: 1.3
        )
    );

    return BlocConsumer<LoadBloc,LoadState>(
        bloc: _loadBloc,
        buildWhen: (LoadState previous, LoadState current) => current is !LoadActionState,
        listener: (BuildContext context , LoadState state){

          if(state is LoadSuccessNavigationState){

            Navigator.pushNamed(context, RoutesName.updateProductResponseActivity);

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
                      onPressed: ()=> Navigator.pushNamed(context, RoutesName.homeActivity)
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
                          vertical: screenHeight * 0.01,
                          horizontal: screenWidth * 0.05
                      ),
                      child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: <Widget>[
                            SizedBox(
                                height: screenHeight * 0.03
                            ),
                            Text(
                                'Shift ${widget.shift}',
                                style: GoogleFonts.inter(
                                    fontSize: 26.sp,
                                    fontWeight: FontWeight.w700,
                                    color: AppColors.primaryColor
                                )
                            ),
                            SizedBox(
                                height: screenHeight * 0.03
                            ),
                            SizedBox(
                                height: screenHeight * 0.066,
                                child: TextFormField(
                                    focusNode: _searchFocus,
                                    keyboardType: TextInputType.text,
                                    controller: _search,
                                    textInputAction: TextInputAction.done,
                                    decoration: InputDecoration(
                                        prefixIcon: Padding(
                                          padding: EdgeInsets.symmetric(
                                              vertical: screenHeight * 0.013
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
                            Padding(
                                padding: EdgeInsets.symmetric(
                                    vertical: screenHeight * 0.015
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

                                    case ProductLoadingState:
                                      return const Center(
                                          child: CircularProgressIndicator()
                                      );

                                    case ProductSuccessState:
                                      final ProductSuccessState successState = state as ProductSuccessState;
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
                                                    onTap: ()=> _loadBloc.add(AddLoadSelectedProductEvent(
                                                        index: index,
                                                        products: listValue
                                                    )),
                                                    tileColor: _loadBloc.selectedIndexes.contains(index) ? AppColors.greenColor : AppColors.productTileColor,
                                                    leading: Container(
                                                        width: screenWidth * 0.13,
                                                        height: double.infinity,
                                                        padding: EdgeInsets.symmetric(
                                                            vertical: screenHeight * 0.01
                                                        ),
                                                        decoration: BoxDecoration(
                                                            borderRadius: BorderRadius.circular(18),
                                                            color: AppColors.productImageBgColor,
                                                          image: DecorationImage(
                                                            fit: BoxFit.cover,
                                                              image: CachedNetworkImageProvider(
                                                                  '${ApiUrls.imageUrl}${listValue.image}'
                                                              )
                                                          )
                                                        )
                                                    ),
                                                    title: Text(
                                                        listValue.name.toString(),
                                                        style: GoogleFonts.inter(
                                                            fontSize: 12.sp,
                                                            fontWeight: FontWeight.w400,
                                                            color: AppColors.blackColor
                                                        )
                                                    ),
                                                    subtitle: RichText(
                                                        text: TextSpan(
                                                            text: '1',
                                                            style: GoogleFonts.inter(
                                                                fontSize: 16.sp,
                                                                fontWeight: FontWeight.w700,
                                                                color: AppColors.primaryColor
                                                            ),
                                                            children: <InlineSpan>[
                                                              TextSpan(
                                                                  text: ' ${int.parse(listValue.price.toString()).inRupeesFormat()}',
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
                                                      decoration: BoxDecoration(
                                                        borderRadius: BorderRadius.circular(8),
                                                        border: Border.all(
                                                            color: AppColors.outlineBorderColor,
                                                            width: 1.3
                                                        )
                                                      ),
                                                      width: screenWidth * 0.18,
                                                        alignment: Alignment.center,
                                                        height: screenHeight * 0.05,
                                                        child: TextFormField(
                                                          maxLength: 2,
                                                            keyboardType: TextInputType.number,
                                                            textInputAction: TextInputAction.next,
                                                            inputFormatters: <TextInputFormatter>[
                                                              FormValidation.allowedIntegers
                                                            ],
                                                            textAlign: TextAlign.center,
                                                            onChanged: (String val){

                                                              _productBloc.add(
                                                                UpdateLoadProductsValue(
                                                                    itemId: listValue.id!.toInt(), 
                                                                    newQuantity: val == '' ? 1 : int.parse(val)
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
              bottomSheet: BlocBuilder<ProductBloc,ProductState>(
                bloc: _productBloc,
                buildWhen: (ProductState previous, ProductState current) => current is !ProductActionState,
                builder: (BuildContext context, ProductState state){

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
                                          height: screenHeight / 4,
                                          decoration: BoxDecoration(
                                              color: AppColors.whiteColor,
                                              borderRadius: BorderRadius.circular(18)
                                          ),
                                          width: screenWidth / 1.2,
                                          padding: EdgeInsets.symmetric(
                                              horizontal: screenWidth * 0.03
                                          ),
                                          child: Column(
                                              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                                              children: <Widget>[
                                                SizedBox(
                                                    height: screenHeight * 0.066,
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
                                                    loading: state is AddProductLoadingState ? true : false,
                                                    onPressed: (){

                                                      if(_password.text == 'ae123'){

                                                        if(_loadBloc.selectedIndexes.isEmpty){

                                                          Utils.toastMessage(
                                                              message: 'Pick atleast one product',
                                                              bgColor: AppColors.errorBgColor
                                                          );

                                                        }else{

                                                          for(int i=0; i<_loadBloc.selectedProducts.length; i++){

                                                            final Map<String,dynamic> data = AddLoadProductModel(
                                                              id: _loadBloc.selectedProducts[i].id,
                                                                shift: int.parse(widget.shift),
                                                                imageUrl: _loadBloc.selectedProducts[i].image,
                                                                productPrice: _loadBloc.selectedProducts[i].price,
                                                                productDetails: _loadBloc.selectedProducts[i].details,
                                                                productCategory: _loadBloc.selectedProducts[i].category,
                                                                productName: _loadBloc.selectedProducts[i].name,
                                                                date: DateFormat.changeDateFormat(widget.date),
                                                                quantity: _loadBloc.selectedProducts[i].quantity.toString(),
                                                              maximumQuantity: _loadBloc.selectedProducts[i].quantity.toString()
                                                            ).toJson();

                                                            _loadBloc.add(
                                                                AddLoadProductEvent(
                                                                    data: data
                                                                )
                                                            );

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
                                                    btnHeight: screenHeight * 0.07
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

                }
              )
          );

        }
    );

  }

}