import 'package:ae_indent/src/features/inventory/ui/inventory_layout.dart';
import 'package:ae_indent/src/features/outlet/bloc/outlet_bloc.dart';
import 'package:ae_indent/src/features/outlet/bloc/outlet_event.dart';
import 'package:ae_indent/src/features/outlet/bloc/outlet_state.dart';
import 'package:ae_indent/src/features/product/bloc/product_bloc.dart';
import 'package:ae_indent/src/features/product/bloc/product_event.dart';
import 'package:ae_indent/src/features/product/bloc/product_state.dart';
import 'package:ae_indent/src/models/outlet_data_model.dart';
import 'package:ae_indent/src/models/outlet_product_data_model.dart';
import 'package:ae_indent/src/models/product_data_model.dart';
import 'package:ae_indent/src/res/colors/app_colors.dart';
import 'package:ae_indent/src/utils/routes/routes_name.dart';
import 'package:ae_indent/src/utils/utils.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:dropdown_search/dropdown_search.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:uuid/uuid.dart';

class AddOutletProduct extends StatefulWidget {
  const AddOutletProduct({super.key});

  @override
  State<AddOutletProduct> createState() => _AddOutletProductState();
}

class _AddOutletProductState extends State<AddOutletProduct> {

  final ProductBloc _productBloc = ProductBloc();
  final OutletBloc _outletBloc = OutletBloc();
  final List<Color> _containerColors = <Color>[AppColors.inventoryBgColor, AppColors.greyColor, AppColors.whiteColor];
  String _pickedStore = '';
  final Uuid _uuid = const Uuid();

  @override
  void initState() {

    super.initState();
    _productBloc.add(ProductInitialFetchEvent());
    _outletBloc.add(OutletInitialFetchEvent());

  }

  @override
  void dispose() {

    super.dispose();
    _pickedStore = '';

  }

  @override
  Widget build(BuildContext context) {

    final double screenHeight = Utils.getActivityScreenHeight(context);
    final double screenWidth = Utils.getActivityScreenWidth(context);
    ScreenUtil.init(context);

    return InventoryLayout(
        child: BlocConsumer<ProductBloc,ProductState>(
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
                return BlocConsumer<OutletBloc,OutletState>(
                  bloc: _outletBloc,
                    listener: (BuildContext context, OutletState outletState){},
                    builder: (BuildContext context, OutletState outletState){

                      switch(outletState.runtimeType){

                        case OutletLoadingState:
                          return const Center(
                              child: CircularProgressIndicator()
                          );

                        case OutletSuccessState:
                          final OutletSuccessState outletSuccessState = outletState as OutletSuccessState;

                          return Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: <Widget>[
                                SizedBox(
                                    height: screenHeight * 0.033
                                ),
                                Padding(
                                  padding: EdgeInsets.only(
                                    left: screenWidth * 0.05
                                  ),
                                  child: Text(
                                      'Append Items',
                                      style: TextStyle(
                                          color: AppColors.blackColor,
                                          fontSize: 15.sp
                                      )
                                  )
                                ),
                                SizedBox(
                                    height: screenHeight * 0.033
                                ),
                                Container(
                                    width: screenWidth,
                                    height: screenHeight * 0.088,
                                    color: AppColors.outletBgColor,
                                    padding: EdgeInsets.symmetric(
                                        horizontal: screenWidth * 0.05,
                                        vertical: screenHeight * 0.013
                                    ),
                                    alignment: Alignment.centerLeft,
                                    child: Text(
                                        'Total Product : ${successState.items.length}',
                                        style: TextStyle(
                                            color: AppColors.whiteColor,
                                            fontSize: 15.sp
                                        )
                                    )
                                ),
                                ListView.builder(
                                  padding: EdgeInsets.zero,
                                  shrinkWrap: true,
                                    physics: const NeverScrollableScrollPhysics(),
                                    itemCount: successState.items.length,
                                    itemBuilder: (BuildContext context, int index){

                                      return Container(
                                        height: screenHeight * 0.24,
                                        color: _containerColors[index % _containerColors.length],
                                        child: Column(
                                          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                                          children: <Widget>[
                                            Row(
                                              mainAxisAlignment: MainAxisAlignment.center,
                                              children: <Widget>[
                                                CachedNetworkImage(
                                                  imageUrl: successState.items[index].imageUrl.toString(),
                                                    placeholder: (BuildContext context, String url) => const CircularProgressIndicator(),
                                                  errorWidget: (BuildContext context, String url, Object error) => const Icon(
                                                      Icons.error
                                                  )
                                                ),
                                                SizedBox(
                                                  width: screenWidth * 0.033
                                                ),
                                                Column(
                                                  children: <Widget>[
                                                    Text(
                                                      '${successState.items[index].quantity} liter',
                                                      style: TextStyle(
                                                        fontSize: 15.sp,
                                                        color: AppColors.blackColor
                                                      )
                                                    ),
                                                    Container(
                                                      padding: const EdgeInsets.all(7),
                                                      color: AppColors.greenColor,
                                                      child: Text(
                                                        'RS.${successState.items[index].price}',
                                                          style: TextStyle(
                                                              fontSize: 15.sp,
                                                              color: AppColors.greyBgColor
                                                          )
                                                      )
                                                    )
                                                  ]
                                                )
                                              ]
                                            ),
                                            Row(
                                              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                                              children: <Widget>[
                                                SizedBox(
                                                  width: screenWidth * 0.39,
                                                  child: DropdownSearch<String>(
                                                    items: outletSuccessState.items.map((OutletDataModel item) => item.name.toString()).toList(),
                                                    dropdownButtonProps: const DropdownButtonProps(
                                                      padding: EdgeInsets.zero,
                                                    ),
                                                    onChanged: (String? val){

                                                      setState(() {

                                                        _pickedStore = val.toString();

                                                      });

                                                      Utils.toastMessage(
                                                          message: '$val picked',
                                                          bgColor: AppColors.primaryColor
                                                      );

                                                    },
                                                    dropdownDecoratorProps: DropDownDecoratorProps(
                                                      dropdownSearchDecoration: InputDecoration(
                                                        contentPadding: const EdgeInsets.only(
                                                          left: 8
                                                        ),
                                                        suffixIconColor: AppColors.whiteColor,
                                                        suffixIcon: Image.asset(
                                                            'assets/images/dd_down.png'
                                                        ),
                                                        isDense: false,
                                                        fillColor: AppColors.outletBgColor,
                                                        filled: true,
                                                        floatingLabelBehavior: FloatingLabelBehavior.never,
                                                        enabledBorder: const OutlineInputBorder(
                                                          borderRadius: BorderRadius.zero,
                                                          borderSide: BorderSide(
                                                              color: AppColors.outletBgColor
                                                          )
                                                        ),
                                                        border: const OutlineInputBorder(
                                                            borderRadius: BorderRadius.zero,
                                                            borderSide: BorderSide(
                                                                color: AppColors.outletBgColor
                                                            )
                                                        ),
                                                        focusedBorder: const OutlineInputBorder(
                                                            borderRadius: BorderRadius.zero,
                                                            borderSide: BorderSide(
                                                                color: AppColors.outletBgColor
                                                            )
                                                        ),
                                                        label: const Text(
                                                            'Store Name'
                                                        ),
                                                        labelStyle: TextStyle(
                                                          fontSize: 13.sp,
                                                          color: AppColors.whiteColor
                                                        )
                                                      )
                                                    ),
                                                    popupProps: const PopupProps<String>.menu(
                                                      showSearchBox: true,
                                                      fit: FlexFit.loose,
                                                      menuProps: MenuProps(
                                                        backgroundColor: AppColors.inventoryBgColor
                                                      )
                                                    )
                                                  )
                                                ),
                                                InkWell(
                                                    onTap: ()=> Navigator.pushNamed(context, RoutesName.addProductsActivity),
                                                    child: Container(
                                                        color: AppColors.yellowBtnColor,
                                                        padding: const EdgeInsets.all(7),
                                                        child: Text(
                                                            'Update',
                                                            style: TextStyle(
                                                                color: AppColors.whiteColor,
                                                                fontSize: 12.sp
                                                            )
                                                        )
                                                    )
                                                ),
                                                InkWell(
                                                  onTap: (){

                                                   if(_pickedStore != ''){

                                                     final Map<String,dynamic> data = OutletProductsDataModel(
                                                       shopName: _pickedStore.trim(),
                                                       productName: successState.items[index].name.toString(),
                                                       productQuantity: successState.items[index].quantity.toString(),
                                                       productPrice: successState.items[index].price.toString()
                                                     ).toJson();

                                                     final Map<String,dynamic> productData = ProductDataModel(
                                                         id: successState.items[index].id.toString(),
                                                         name: successState.items[index].name.toString(),
                                                         imageUrl: successState.items[index].imageUrl.toString(),
                                                         quantity: successState.items[index].quantity.toString(),
                                                       price: successState.items[index].price.toString(),
                                                       stock: (double.parse(successState.items[index].stock.toString()) - 1).toInt().toString()
                                                     ).toJson();

                                                     _outletBloc.add(
                                                         AddOutletProductEvent(
                                                             data: data,
                                                             shopName: '${_pickedStore.trim()} ${ _uuid.v4()}'
                                                         )
                                                     );

                                                     _productBloc.add(
                                                         UpdateProductEvent(
                                                             successState.items[index].id.toString(), productData
                                                         )
                                                     );

                                                     Navigator.pushNamed(context, RoutesName.outletActivity);

                                                   }else{

                                                     Utils.toastMessage(
                                                         message: 'Pick the store',
                                                         bgColor: AppColors.errorBgColor
                                                     );

                                                   }

                                                  },
                                                  child: Container(
                                                    decoration: BoxDecoration(
                                                      color: AppColors.outletBgColor,
                                                      borderRadius: BorderRadius.circular(18)
                                                    ),
                                                    padding: const EdgeInsets.all(7),
                                                    child: Text(
                                                      'Add Product',
                                                      style: TextStyle(
                                                        color: AppColors.greyColor,
                                                        fontSize: 11.sp
                                                      )
                                                    )
                                                  )
                                                )
                                              ]
                                            )
                                          ]
                                        )
                                      );

                                    }
                                )
                              ]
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
    );

  }

}