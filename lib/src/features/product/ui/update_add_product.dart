import 'package:ae_indent/src/features/product/bloc/product_bloc.dart';
import 'package:ae_indent/src/features/product/bloc/product_event.dart';
import 'package:ae_indent/src/features/product/bloc/product_state.dart';
import 'package:ae_indent/src/models/add_load_product_model.dart';
import 'package:ae_indent/src/models/products_data_model.dart';
import 'package:ae_indent/src/res/colors/app_colors.dart';
import 'package:ae_indent/src/res/components/appbar_widgets.dart';
import 'package:ae_indent/src/res/components/auth/form_validation.dart';
import 'package:ae_indent/src/res/components/loading_button.dart';
import 'package:ae_indent/src/res/data_urls/api_urls.dart';
import 'package:ae_indent/src/utils/routes/routes_name.dart';
import 'package:ae_indent/src/utils/utils.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:group_button/group_button.dart';

class UpdateAddProduct extends StatefulWidget {

  final String date;
  final String shift;

  const UpdateAddProduct({super.key, required this.date, required this.shift});

  @override
  State<UpdateAddProduct> createState() => _UpdateAddProductState();
}

class _UpdateAddProductState extends State<UpdateAddProduct> {

  final AppbarWidgets _appbarWidgets = AppbarWidgets();
  final String _selectedFormat = 'L';
  final List<String> _ddLists = <String>['L', 'Gm'];
  String _selectedCategory = '';
  final ProductBloc _productBloc = ProductBloc();
  final FocusNode _passwordFocus = FocusNode();
  final TextEditingController _password = TextEditingController();

  @override
  void initState() {

    super.initState();

    _productBloc.add(CategoryInitialFetchEvent());

    _productBloc.add(ProductsInitialFetchEvent());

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

    return Scaffold(
      backgroundColor: AppColors.whiteColor,
      appBar: AppBar(
          leading: _appbarWidgets.leadingBackButton(
              onPressed: ()=> Navigator.pushNamed(context, RoutesName.updateProductShiftActivity)
          ),
          title: _appbarWidgets.appbarTitle(
              title: 'Product Update'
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

                      case CategoryLoadingState:
                        return const Center(
                            child: CircularProgressIndicator()
                        );

                      case CategorySuccessState:
                        final CategorySuccessState successState = state as CategorySuccessState;
                        return GroupButton<String>(
                            buttons: successState.items.data!.map((String ele) => ele.toString()).toList(),
                            onSelected: (String val, int index, bool isSelected){

                              setState(() {
                                _selectedCategory = val;
                              });

                            },
                            options: GroupButtonOptions(
                                selectedBorderColor: AppColors.primaryColor,
                                selectedShadow: <BoxShadow>[],
                                unselectedShadow: <BoxShadow>[],
                                buttonWidth: screenWidth * 0.18,
                                borderRadius: BorderRadius.circular(25),
                                unselectedBorderColor: AppColors.blackColor,
                                selectedColor: AppColors.primaryColor,
                                unselectedColor: AppColors.whiteColor,
                                selectedTextStyle: TextStyle(
                                    color: AppColors.whiteColor,
                                    fontWeight: FontWeight.w300,
                                    fontSize: 12.sp
                                ),
                                unselectedTextStyle: TextStyle(
                                    color: AppColors.blackColor,
                                    fontWeight: FontWeight.w300,
                                    fontSize: 12.sp
                                )
                            )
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
                        return Padding(
                            padding: EdgeInsets.symmetric(
                                horizontal: screenWidth * 0.05,
                                vertical: screenHeight * 0.033
                            ),
                            child: ListView.builder(
                                padding: EdgeInsets.symmetric(
                                    vertical: screenHeight * 0.022
                                ),
                                shrinkWrap: true,
                                physics: const NeverScrollableScrollPhysics(),
                                itemCount: successState.items.data!.length,
                                itemBuilder: (BuildContext context, int index){

                                  final Data listValue = successState.items.data![index];

                                  Padding(
                                      padding: EdgeInsets.symmetric(
                                          vertical: screenHeight * 0.013
                                      ),
                                      child: ListTile(
                                          onTap: ()=> Navigator.pushNamed(context, RoutesName.outletDetailActivity),
                                          tileColor: AppColors.productTileColor,
                                          leading: Container(
                                              width: screenWidth * 0.13,
                                              height: double.infinity,
                                              padding: EdgeInsets.symmetric(
                                                  vertical: screenHeight * 0.01
                                              ),
                                              decoration: BoxDecoration(
                                                  borderRadius: BorderRadius.circular(18),
                                                  color: AppColors.productImageBgColor
                                              ),
                                              child: CachedNetworkImage(
                                                  imageUrl: '${ApiUrls.imageUrl}/${listValue.image}'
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
                                              '₹${listValue.price}',
                                              style: GoogleFonts.inter(
                                                  fontSize: 16.sp,
                                                  fontWeight: FontWeight.w700,
                                                  color: AppColors.primaryColor
                                              )
                                          ),
                                          trailing: Container(
                                              decoration: BoxDecoration(
                                                  color: AppColors.primaryColor,
                                                  borderRadius: BorderRadius.circular(8)
                                              ),
                                              child: DropdownButton<String>(
                                                  underline: const SizedBox(),
                                                  value: _selectedFormat,
                                                  isDense: true,
                                                  icon: const Icon(
                                                      Icons.keyboard_arrow_down,
                                                      color: AppColors.whiteColor
                                                  ),
                                                  style: GoogleFonts.inter(
                                                      fontWeight: FontWeight.w500,
                                                      fontSize: 11.84.sp,
                                                      color: AppColors.whiteColor
                                                  ),
                                                  alignment: Alignment.center,
                                                  hint: Text(
                                                      'Qty',
                                                      style: GoogleFonts.inter(
                                                          fontWeight: FontWeight.w500,
                                                          fontSize: 11.84.sp,
                                                          color: AppColors.whiteColor
                                                      )
                                                  ),
                                                  items: _ddLists.map<DropdownMenuItem<String>>((String val){

                                                    return DropdownMenuItem<String>(
                                                        value: val,
                                                        child: Text(
                                                            val
                                                        )
                                                    );

                                                  }).toList(),
                                                  onChanged: (String? value) {}
                                              )
                                          )
                                      )
                                  );

                                }
                            )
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
        bottomSheet: BlocConsumer<ProductBloc,ProductState>(
          bloc: _productBloc,
          listenWhen: (ProductState previous, ProductState current) => current is ProductActionState,
          buildWhen: (ProductState previous, ProductState current) => current is !ProductActionState,
          listener: (BuildContext context , ProductState state){

            if(state is SuccessNavigationState){

              Navigator.pushNamed(context, RoutesName.updateProductResponseActivity);

            }

            if(state is FailureToastState){

              Utils.flushBarMessage(
                  title: 'Error',
                  message: 'Product not added',
                  context: context,
                  bgColor: AppColors.errorBgColor
              );

            }

          },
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
                                              onPressed: (){

                                                final Map<String,dynamic> data = AddLoadProductModel(
                                                   shift: int.parse(widget.shift),
                                                  imageUrl: '',
                                                  productPrice: '',
                                                  productDetails: '',
                                                  productCategory: '',
                                                  productName: '',
                                                  date: ''
                                                ).toJson();

                                                _productBloc.add(
                                                    AddLoadProductEvent(
                                                        data: data
                                                    )
                                                );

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

          },
        )
    );

  }

}