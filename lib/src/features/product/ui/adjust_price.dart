import 'package:ae_indent/src/features/product/bloc/adjust_price_bloc.dart';
import 'package:ae_indent/src/features/product/bloc/adjust_price_event.dart';
import 'package:ae_indent/src/features/product/bloc/adjust_price_state.dart';
import 'package:ae_indent/src/features/product/bloc/product_bloc.dart';
import 'package:ae_indent/src/features/product/bloc/product_event.dart';
import 'package:ae_indent/src/models/api_models/adjust_price_model.dart';
import 'package:ae_indent/src/models/api_models/products_data_model.dart';
import 'package:ae_indent/src/res/colors/app_colors.dart';
import 'package:ae_indent/src/res/components/appbar_widgets.dart';
import 'package:ae_indent/src/res/components/auth/form_validation.dart';
import 'package:ae_indent/src/res/data_urls/api_urls.dart';
import 'package:ae_indent/src/utils/routes/routes_name.dart';
import 'package:ae_indent/src/utils/utils.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';

class AdjustPrice extends StatefulWidget {

  final String outletName;

  const AdjustPrice({super.key, required this.outletName});

  @override
  State<AdjustPrice> createState() => _AdjustPriceState();
}

class _AdjustPriceState extends State<AdjustPrice> {

  final AppbarWidgets _appbarWidgets = AppbarWidgets();
  final ProductBloc _productBloc = ProductBloc();
  final AdjustPriceBloc _adjustPriceBloc = AdjustPriceBloc();

  @override
  void initState() {

    super.initState();

    _adjustPriceBloc.add(AdjustedProductsInitialFetchEvent(
        isAdmin: true,
        outletName: widget.outletName
    ));

  }

  @override
  Widget build(BuildContext context) {

    return PopScope(
        canPop: false,
        onPopInvoked: (bool val)=> Navigator.pushNamed(context, RoutesName.adminHomeActivity),
        child: BlocConsumer<AdjustPriceBloc,AdjustPriceState>(
            bloc: _adjustPriceBloc,
            listenWhen: (AdjustPriceState previous, AdjustPriceState current) => current is AdjustPriceActionState,
            buildWhen: (AdjustPriceState previous, AdjustPriceState current) => current is !AdjustPriceActionState,
            listener: (BuildContext context, AdjustPriceState state){

              if(state is SuccessNavigationState){

                Navigator.pushNamed(context, RoutesName.productsActivity);

              }

              if(state is FailureToastState){

                Utils.flushBarMessage(
                    title: 'Error',
                    message: state.message,
                    context: context,
                    bgColor: AppColors.errorBgColor
                );

              }

            },
            builder: (BuildContext context, AdjustPriceState state){

              switch(state.runtimeType){

                case AdjustProductsLoadingState:
                  return const Scaffold(
                    body: Center(
                        child: CircularProgressIndicator()
                    )
                  );

                case AdjustProductsSuccessState:
                  final AdjustProductsSuccessState successState = state as AdjustProductsSuccessState;
                  return Scaffold(
                      appBar: AppBar(
                          leading: _appbarWidgets.leadingBackButton(
                              onPressed: ()=> Navigator.pushNamed(context, RoutesName.adminHomeActivity)
                          ),
                          title: _appbarWidgets.appbarTitle(
                              title: 'Products'
                          ),
                          centerTitle: true,
                          forceMaterialTransparency: true
                      ),
                      body: GridView.builder(
                          shrinkWrap: true,
                          padding: EdgeInsets.symmetric(
                              horizontal: MediaQuery.sizeOf(context).width * 0.05,
                              vertical: MediaQuery.sizeOf(context).height * 0.05
                          ),
                          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                              crossAxisCount: 2,
                              childAspectRatio: 0.7
                          ),
                          itemCount: successState.items.data!.length,
                          itemBuilder: (BuildContext context, int index){

                            final Data listValue = successState.items.data![index];

                            return Container(
                                margin: EdgeInsets.fromLTRB(0, MediaQuery.sizeOf(context).height * 0.013, MediaQuery.sizeOf(context).width * 0.03, MediaQuery.sizeOf(context).height * 0.013),
                                decoration: BoxDecoration(
                                    color: AppColors.whiteColor,
                                    borderRadius: BorderRadius.circular(8),
                                    boxShadow: <BoxShadow>[
                                      BoxShadow(
                                          color: AppColors.blackColor.withOpacity(0.1),
                                          offset: const Offset(0, 1),
                                          blurRadius: 3
                                      )
                                    ],
                                    border: Border.all(
                                        color: AppColors.blackColor.withOpacity(0.1)
                                    )
                                ),
                                child: Column(
                                    children: <Widget>[
                                      Container(
                                          width: double.infinity,
                                          height: MediaQuery.sizeOf(context).height * 0.13,
                                          margin: EdgeInsets.symmetric(
                                              horizontal: MediaQuery.sizeOf(context).width * 0.015,
                                              vertical: MediaQuery.sizeOf(context).height * 0.01
                                          ),
                                          padding: EdgeInsets.symmetric(
                                              vertical: MediaQuery.sizeOf(context).height * 0.011,
                                              horizontal: MediaQuery.sizeOf(context).width * 0.01
                                          ),
                                          decoration: BoxDecoration(
                                              color: AppColors.productBgColor,
                                              borderRadius: BorderRadius.circular(8)
                                          ),
                                          child: Stack(
                                              children: <Widget>[
                                                const SizedBox(),
                                                Align(
                                                    child: CachedNetworkImage(
                                                        imageUrl: '${ApiUrls.imageUrl}${listValue.image}'
                                                    )
                                                )
                                              ]
                                          )
                                      ),
                                      ListTile(
                                          title: Text(
                                              listValue.name.toString(),
                                              style: GoogleFonts.inter(
                                                  fontSize: 12.sp,
                                                  fontWeight: FontWeight.w400,
                                                  color: AppColors.blackColor
                                              )
                                          ),
                                          subtitle: Row(
                                              children: <Widget>[
                                                Text(
                                                    '₹',
                                                    style: GoogleFonts.inter(
                                                        fontSize: 16.sp,
                                                        fontWeight: FontWeight.w700,
                                                        color: AppColors.primaryColor
                                                    )
                                                ),
                                                SizedBox(
                                                    width: MediaQuery.sizeOf(context).width * 0.018
                                                ),
                                                Container(
                                                    margin: EdgeInsets.symmetric(
                                                        vertical: MediaQuery.sizeOf(context).height * 0.01
                                                    ),
                                                    decoration: BoxDecoration(
                                                        borderRadius: BorderRadius.circular(8),
                                                        border: Border.all(
                                                            color: AppColors.outlineBorderColor,
                                                            width: 1.3
                                                        )
                                                    ),
                                                    width: MediaQuery.sizeOf(context).width * 0.18,
                                                    alignment: Alignment.center,
                                                    height: MediaQuery.sizeOf(context).height * 0.045,
                                                    child: TextFormField(
                                                        maxLength: 3,
                                                        keyboardType: TextInputType.number,
                                                        textInputAction: TextInputAction.next,
                                                        inputFormatters: <TextInputFormatter>[
                                                          FormValidation.allowedIntegers,
                                                          FormValidation.ignoreDots
                                                        ],
                                                        initialValue: listValue.price,
                                                        textAlign: TextAlign.center,
                                                        onChanged: (String val){

                                                          _productBloc.add(
                                                              UpdateProductsPrice(
                                                                  itemId: listValue.id!.toInt(),
                                                                  newPrice: val == '' ? '0' : val
                                                              )
                                                          );

                                                        },
                                                        decoration: InputDecoration(
                                                            counterText: '',
                                                            hintText: 'price',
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
                                              ]
                                          )
                                      )
                                    ]
                                )
                            );

                          }
                      ),
                      floatingActionButton: FloatingActionButton(
                        backgroundColor: AppColors.primaryColor,
                          onPressed: (){

                            if(_productBloc.changedProductPriceIds.isEmpty){

                              Utils.toastMessage(
                                  message: 'Pick atleast one product',
                                  bgColor: AppColors.errorBgColor
                              );

                            }else{

                              for(int i=0; i<successState.items.data!.length; i++){

                                if(_productBloc.changedProductPriceIds.contains(successState.items.data![i].id!.toInt())){

                                  final Map<String,dynamic> data = AdjustPriceModel(
                                      outletName: widget.outletName,
                                      price: successState.items.data![i].price,
                                      name: successState.items.data![i].name,
                                      empId: successState.items.data![i].ownerId
                                  ).toJson();

                                  _adjustPriceBloc.add(
                                      UpdateProductPriceEvent(
                                          data: data
                                      )
                                  );

                                }

                              }

                            }

                          },
                        child: const Icon(
                            Icons.done_all,
                            color: AppColors.whiteColor
                        )
                      )
                  );

                case AdjustProductsErrorState:
                  return const Scaffold(
                    body: Center(
                        child: Text(
                            'something went wrong'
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