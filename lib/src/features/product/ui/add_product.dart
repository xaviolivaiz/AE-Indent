import 'package:ae_indent/src/features/inventory/ui/inventory_layout.dart';
import 'package:ae_indent/src/features/product/bloc/product_bloc.dart';
import 'package:ae_indent/src/features/product/bloc/product_event.dart';
import 'package:ae_indent/src/features/product/bloc/product_state.dart';
import 'package:ae_indent/src/models/product_data_model.dart';
import 'package:ae_indent/src/res/colors/app_colors.dart';
import 'package:ae_indent/src/utils/routes/routes_name.dart';
import 'package:ae_indent/src/utils/utils.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class AddProduct extends StatefulWidget {
  const AddProduct({super.key});

  @override
  State<AddProduct> createState() => _AddProductState();
}

class _AddProductState extends State<AddProduct> {

  final ProductBloc _productBloc = ProductBloc();
  final List<Color> _containerColors = <Color>[AppColors.inventoryBgColor, AppColors.greyColor, AppColors.whiteColor];
  final List<String> _counts = List<String>.generate(20, (int i) => (i + 1).toString());
  String _pickedCount = '1';

  @override
  void initState() {

    super.initState();
    _productBloc.add(ProductInitialFetchEvent());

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
                          'Add Product',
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
                                              Row(
                                                children: <Widget>[
                                                  SizedBox(
                                                    width: screenWidth * 0.1,
                                                  ),
                                                  Text(
                                                      '${successState.items[index].quantity} liter',
                                                      style: TextStyle(
                                                          fontSize: 13.sp,
                                                          color: AppColors.blackColor
                                                      )
                                                  ),
                                                  DropdownButton<String>(
                                                      padding: const EdgeInsets.symmetric(
                                                          horizontal: 20
                                                      ),
                                                      borderRadius: BorderRadius.circular(18),
                                                      value: _pickedCount,
                                                      hint: Text(
                                                          _pickedCount
                                                      ),
                                                      items: _counts.map<DropdownMenuItem<String>>((String val){

                                                        return DropdownMenuItem<String>(
                                                          onTap: (){

                                                            setState(() {

                                                              _pickedCount = val;

                                                            });

                                                          },
                                                            value: val,
                                                            child: Text(
                                                                val
                                                            )
                                                        );

                                                      }).toList(),
                                                      onChanged: (String? val) {

                                                        setState(() {

                                                          _pickedCount = val.toString();

                                                        });

                                                      }
                                                  )
                                                ]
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
                                  InkWell(
                                      onTap: (){

                                          final Map<String,dynamic> data = ProductDataModel(
                                              id: successState.items[index].id.toString(),
                                              name: successState.items[index].name.toString(),
                                              imageUrl: successState.items[index].imageUrl.toString(),
                                              quantity: successState.items[index].quantity.toString(),
                                              price: successState.items[index].price.toString(),
                                              stock: (double.parse(successState.items[index].stock.toString()) + int.parse(_pickedCount)).toInt().toString()
                                          ).toJson();

                                          _productBloc.add(
                                              UpdateProductEvent(
                                                  successState.items[index].id.toString(), data
                                              )
                                          );

                                          Navigator.pushNamed(context, RoutesName.addProductsActivity);

                                      },
                                      child: Container(
                                          decoration: BoxDecoration(
                                              color: AppColors.outletBgColor,
                                              borderRadius: BorderRadius.circular(18)
                                          ),
                                          width: screenWidth * 0.3,
                                          height: screenHeight * 0.05,
                                          padding: const EdgeInsets.all(7),
                                          alignment: Alignment.center,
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

        },
      )
    );

  }

}