import 'package:ae_indent/l10n/app_localization.dart';
import 'package:ae_indent/src/features/auth/bloc/auth_bloc.dart';
import 'package:ae_indent/src/features/auth/bloc/auth_event.dart';
import 'package:ae_indent/src/features/auth/bloc/auth_state.dart';
import 'package:ae_indent/src/features/product/bloc/load_bloc.dart';
import 'package:ae_indent/src/features/product/bloc/load_event.dart';
import 'package:ae_indent/src/features/product/bloc/load_state.dart';
import 'package:ae_indent/src/features/product/bloc/product_bloc.dart';
import 'package:ae_indent/src/features/product/bloc/product_event.dart';
import 'package:ae_indent/src/features/product/bloc/product_state.dart';
import 'package:ae_indent/src/models/api_models/add_stock_model.dart';
import 'package:ae_indent/src/models/api_models/products_data_model.dart';
import 'package:ae_indent/src/res/colors/app_colors.dart';
import 'package:ae_indent/src/res/components/appbar_widgets.dart';
import 'package:ae_indent/src/res/components/auth/form_validation.dart';
import 'package:ae_indent/src/res/components/loading_button.dart';
import 'package:ae_indent/src/utils/routes/routes_name.dart';
import 'package:ae_indent/src/utils/utils.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:google_fonts/google_fonts.dart';

class AddCounterLoad extends StatefulWidget {

  final String empId;

  const AddCounterLoad({super.key, required this.empId});

  @override
  State<AddCounterLoad> createState() => _AddCounterLoadState();
}

class _AddCounterLoadState extends State<AddCounterLoad> {

  final AppbarWidgets _appbarWidgets = AppbarWidgets();
  final ProductBloc _productBloc = ProductBloc();
  final FocusNode _passwordFocus = FocusNode();
  final LoadBloc _loadBloc = LoadBloc();
  final TextEditingController _password = TextEditingController();
  final FocusNode _searchFocus = FocusNode();
  final TextEditingController _search = TextEditingController();
  final AuthBloc _authBloc = AuthBloc();

  @override
  void initState() {

    super.initState();

    _productBloc.add(ProductsInitialFetchEvent());

    _authBloc.add(FetchPasswordEvent(
        type: 'products'
    ));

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
            listener: (BuildContext context, LoadState state){

              if(state is LoadSuccessNavigationState){

                Navigator.pushNamed(context, RoutesName.addLoadResponseActivity);

              }

              if(state is LoadFailureToastState){

                Utils.flushBarMessage(
                    title: AppLocalizations.of(context)!.error,
                    message: AppLocalizations.of(context)!.productNotAdded,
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
                          title: AppLocalizations.of(context)!.load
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
                                Text(
                                    AppLocalizations.of(context)!.counterSales,
                                    style: GoogleFonts.inter(
                                        fontSize: 26.sp,
                                        fontWeight: FontWeight.w700,
                                        color: AppColors.primaryColor
                                    )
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
                                            hintText: AppLocalizations.of(context)!.search,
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
                                                                borderRadius: BorderRadius.circular(18),
                                                                color: AppColors.productImageBgColor,
                                                                image: DecorationImage(
                                                                    fit: BoxFit.cover,
                                                                    image: CachedNetworkImageProvider(
                                                                        listValue.image.toString()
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
                                                        subtitle: Text(
                                                            '₹ ${listValue.price}',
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
                                                                  FormValidation.ignoreDots
                                                                ],
                                                                textAlign: TextAlign.center,
                                                                onChanged: (String val){

                                                                  if(val != ''){

                                                                    if(int.parse(val) != 0){

                                                                      _productBloc.add(
                                                                          UpdateCounterLoadProductsValue(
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

                                        case ProductErrorState:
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

                          case ProductLoadingState:
                            return const Center(
                                child: CircularProgressIndicator()
                            );

                          case ProductSuccessState:
                            final ProductSuccessState successState = state as ProductSuccessState;
                            return BlocConsumer<AuthBloc,AuthState>(
                                bloc: _authBloc,
                                listenWhen: (AuthState previous, AuthState current) => current is AuthActionState,
                                buildWhen: (AuthState previous, AuthState current) => current is !AuthActionState,
                                listener: (BuildContext context, AuthState authState){},
                                builder: (BuildContext context, AuthState authState){

                                  switch(authState.runtimeType){

                                    case FetchingPasswordState:
                                      return const Center(
                                          child: CircularProgressIndicator()
                                      );

                                    case FetchedPasswordState:
                                      final FetchedPasswordState authSuccessData = authState as FetchedPasswordState;
                                      return BottomAppBar(
                                          color: AppColors.whiteColor,
                                          shadowColor: AppColors.whiteColor,
                                          elevation: 0,
                                          child: LoadingButton(
                                              title: AppLocalizations.of(context)!.update,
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
                                                                                hintText: AppLocalizations.of(context)!.enterPassword,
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
                                                                        title: AppLocalizations.of(context)!.update,
                                                                        loading: state is AddStockLoadingState ? true : false,
                                                                        onPressed: state is AddStockLoadingState ? (){} :
                                                                            (){

                                                                          if(_password.text == authState.items.data!.password.toString()){

                                                                            if(_productBloc.selectedProductIds.isEmpty){

                                                                              Utils.toastMessage(
                                                                                  message: AppLocalizations.of(context)!.pickAtLeastOneProduct,
                                                                                  bgColor: AppColors.errorBgColor
                                                                              );

                                                                            }else{

                                                                              for(int i=0; i<successState.items.data!.length; i++){

                                                                                if(_productBloc.selectedProductIds.contains(successState.items.data![i].id!.toInt())){

                                                                                  final Map<String,dynamic> data = AddStockModel(
                                                                                      productId: successState.items.data![i].id,
                                                                                      imageUrl: successState.items.data![i].image,
                                                                                      productPrice: successState.items.data![i].price,
                                                                                      productDetails: successState.items.data![i].details,
                                                                                      productCategory: successState.items.data![i].category,
                                                                                      productName: successState.items.data![i].name,
                                                                                      quantity: successState.items.data![i].quantity.toString(),
                                                                                      maximumQuantity: successState.items.data![i].quantity.toString(),
                                                                                      ownerId: widget.empId
                                                                                  ).toJson();

                                                                                  _loadBloc.add(
                                                                                      AddStockEvent(
                                                                                          data: data
                                                                                      )
                                                                                  );

                                                                                }

                                                                              }

                                                                            }

                                                                          }else{

                                                                            Utils.toastMessage(
                                                                                message: AppLocalizations.of(context)!.wrongPassword,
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

                                    case FetchSavedUsersErrorState:
                                      return const Center(
                                          child: CircularProgressIndicator()
                                      );

                                    default:
                                      return const Center(
                                          child: CircularProgressIndicator()
                                      );

                                  }

                                }
                            );

                          case ProductErrorState:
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
        )
    );

  }

}