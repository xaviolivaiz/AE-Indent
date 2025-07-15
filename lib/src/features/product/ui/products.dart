import 'package:ae_indent/l10n/app_localization.dart';
import 'package:ae_indent/src/features/auth/bloc/auth_bloc.dart';
import 'package:ae_indent/src/features/auth/bloc/auth_event.dart';
import 'package:ae_indent/src/features/auth/bloc/auth_state.dart';
import 'package:ae_indent/src/features/product/bloc/product_bloc.dart';
import 'package:ae_indent/src/features/product/bloc/product_event.dart';
import 'package:ae_indent/src/features/product/bloc/product_state.dart';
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
import 'package:flutter_svg/flutter_svg.dart';
import 'package:google_fonts/google_fonts.dart';

class Products extends StatefulWidget {

  const Products({super.key});

  @override
  State<Products> createState() => _ProductsState();
}

class _ProductsState extends State<Products> {

  final AppbarWidgets _appbarWidgets = AppbarWidgets();
  final FocusNode _searchFocus = FocusNode();
  final TextEditingController _search = TextEditingController();
  final ProductBloc _productBloc = ProductBloc();
  final FocusNode _passwordFocus = FocusNode();
  final TextEditingController _password = TextEditingController();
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
    _search.dispose();
    _searchFocus.dispose();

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
      child: Scaffold(
          appBar: AppBar(
              leading: _appbarWidgets.leadingBackButton(
                  onPressed: ()=> Navigator.pushNamed(context, RoutesName.adminHomeActivity)
              ),
              title: _appbarWidgets.appbarTitle(
                  title: AppLocalizations.of(context)!.products
              ),
              centerTitle: true,
              forceMaterialTransparency: true
          ),
          body: Padding(
              padding: EdgeInsets.symmetric(
                  horizontal: MediaQuery.sizeOf(context).width * 0.05,
                  vertical: MediaQuery.sizeOf(context).height * 0.033
              ),
              child: Column(
                  children: <Widget>[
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
                    BlocConsumer<ProductBloc,ProductState>(
                        bloc: _productBloc,
                        listenWhen: (ProductState previous, ProductState current) => current is ProductActionState,
                        buildWhen: (ProductState previous, ProductState current) => current is !ProductActionState,
                        listener: (BuildContext context, ProductState state){

                          if(state is SuccessNavigationState){

                            Navigator.pushNamed(context, RoutesName.productsActivity);

                          }

                          if(state is FailureToastState){

                            Utils.flushBarMessage(
                                title: AppLocalizations.of(context)!.error,
                                message: state.message,
                                context: context,
                                bgColor: AppColors.errorBgColor
                            );

                          }

                        },
                        builder: (BuildContext context, ProductState state){

                          switch(state.runtimeType){

                            case ProductLoadingState:
                              return const Center(
                                  child: CircularProgressIndicator()
                              );

                            case ProductSuccessState:
                              final ProductSuccessState successState = state as ProductSuccessState;
                              return Expanded(
                                  child: GridView.builder(
                                      padding: EdgeInsets.symmetric(
                                          vertical: MediaQuery.sizeOf(context).height * 0.016
                                      ),
                                      shrinkWrap: true,
                                      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                                          crossAxisCount: 2,
                                          childAspectRatio: 0.77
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
                                            child: InkWell(
                                              onTap: ()=> Navigator.pushNamed(context, RoutesName.updateProductActivity, arguments: listValue),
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
                                                                      imageUrl: listValue.image.toString()
                                                                  )
                                                              ),
                                                              BlocConsumer<AuthBloc,AuthState>(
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
                                                                        return Positioned(
                                                                            top: 1,
                                                                            right: 3,
                                                                            child: InkWell(
                                                                                onTap: (){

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
                                                                                                          title: AppLocalizations.of(context)!.delete,
                                                                                                          loading: state is DeleteProductLoadingState ? true : false,
                                                                                                          onPressed: (){

                                                                                                            if(_password.text == authSuccessData.items.data!.password.toString()){

                                                                                                              _productBloc.add(
                                                                                                                  DeleteProductEvent(
                                                                                                                      id: listValue.id.toString()
                                                                                                                  )
                                                                                                              );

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

                                                                                },
                                                                                child: state is DeleteProductLoadingState ?
                                                                                const CircularProgressIndicator()  :
                                                                                SvgPicture.asset(
                                                                                    'assets/images/ic_delete.svg',
                                                                                    width: MediaQuery.sizeOf(context).width * 0.05
                                                                                )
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
                                                              )
                                                            ]
                                                        )
                                                    ),
                                                    ListTile(
                                                        title: Row(
                                                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                                            children: <Widget>[
                                                              Flexible(
                                                                child: Text(
                                                                    listValue.name.toString(),
                                                                    maxLines: 1,
                                                                    overflow: TextOverflow.ellipsis,
                                                                    style: GoogleFonts.inter(
                                                                        fontSize: 16.sp,
                                                                        fontWeight: FontWeight.w700,
                                                                        color: AppColors.primaryColor
                                                                    )
                                                                )
                                                              ),
                                                              Text(
                                                                  listValue.details.toString(),
                                                                  style: GoogleFonts.inter(
                                                                      fontSize: 12.sp,
                                                                      fontWeight: FontWeight.w400,
                                                                      color: AppColors.blackColor.withOpacity(0.5)
                                                                  )
                                                              )
                                                            ]
                                                        ),
                                                        subtitle: Text(
                                                            '₹ ${listValue.price}',
                                                            style: GoogleFonts.inter(
                                                                fontSize: 12.sp,
                                                                fontWeight: FontWeight.w400,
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
                  ]
              )
          ),
          floatingActionButton: FloatingActionButton(
              elevation: 0,
              backgroundColor: Colors.transparent,
              shape: const CircleBorder(),
              onPressed: ()=> Navigator.pushNamed(context, RoutesName.addProductActivity),
              child: SvgPicture.asset(
                  'assets/images/ic_add.svg'
              )
          )
      )
    );

  }

}