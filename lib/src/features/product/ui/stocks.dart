import 'package:ae_indent/src/features/inventory/ui/inventory_layout.dart';
import 'package:ae_indent/src/features/product/bloc/product_bloc.dart';
import 'package:ae_indent/src/features/product/bloc/product_event.dart';
import 'package:ae_indent/src/features/product/bloc/product_state.dart';
import 'package:ae_indent/src/features/product/ui/stock_details.dart';
import 'package:ae_indent/src/res/colors/app_colors.dart';
import 'package:ae_indent/src/utils/utils.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';

class Stocks extends StatefulWidget {
  const Stocks({super.key});

  @override
  State<Stocks> createState() => _StocksState();
}

class _StocksState extends State<Stocks> {

  final ProductBloc _productBloc = ProductBloc();
  final List<Color> _containerColors = <Color>[AppColors.inventoryBgColor, AppColors.addProductTileColor];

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
                      padding: EdgeInsets.symmetric(
                          horizontal: screenWidth * 0.05
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: <Widget>[
                          Text(
                              'Stocks',
                              style: GoogleFonts.workSans(
                                  color: AppColors.blackColor,
                                  fontSize: 14.sp,
                                  fontWeight: FontWeight.w500
                              )
                          ),
                          Text(
                              'Total Product : ${successState.items.length}',
                              style: GoogleFonts.workSans(
                                  color: AppColors.blackColor,
                                  fontSize: 14.sp,
                                  fontWeight: FontWeight.w500
                              )
                          )
                        ]
                      )
                  ),
                  SizedBox(
                      height: screenHeight * 0.033
                  ),
                  Container(
                      width: screenWidth,
                      height: screenHeight * 0.033,
                      color: AppColors.outletBgColor
                  ),
                  ListView.builder(
                      padding: EdgeInsets.zero,
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      itemCount: successState.items.length,
                      itemBuilder: (BuildContext context, int index){

                        return Container(
                            height: screenHeight * 0.15,
                            color: _containerColors[index % _containerColors.length],
                            padding: EdgeInsets.symmetric(
                              horizontal: screenWidth * 0.088
                            ),
                            child: Row(
                                children: <Widget>[
                                  CachedNetworkImage(
                                      imageUrl: successState.items[index].imageUrl.toString(),
                                      placeholder: (BuildContext context, String url) => const CircularProgressIndicator(),
                                      errorWidget: (BuildContext context, String url, Object error) => const Icon(
                                          Icons.error
                                      )
                                  ),
                                  SizedBox(
                                      width: screenWidth * 0.045
                                  ),
                                  Column(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                      children: <Widget>[
                                        RichText(
                                            text: TextSpan(
                                              text: '${successState.items[index].quantity} liter',
                                                style: GoogleFonts.workSans(
                                                    fontSize: 14.sp,
                                                    color: AppColors.blackColor,
                                                    fontWeight: FontWeight.w500
                                                ),
                                              children: <InlineSpan>[
                                                TextSpan(
                                                  text: '(${successState.items[index].stock})',
                                                    style: GoogleFonts.workSans(
                                                        fontSize: 12.sp,
                                                        color: AppColors.subTextColor,
                                                        fontWeight: FontWeight.w500
                                                    )
                                                )
                                              ]
                                            )
                                        ),
                                        SizedBox(
                                            height: screenHeight * 0.0066
                                        ),
                                        Container(
                                            width: screenWidth * 0.2,
                                            height: screenHeight * 0.03,
                                            color: AppColors.purpleColor,
                                            alignment: Alignment.center,
                                            child: Text(
                                                'RS.${successState.items[index].price}',
                                                style: GoogleFonts.workSans(
                                                    fontSize: 12.sp,
                                                    color: AppColors.greyBgColor,
                                                    fontWeight: FontWeight.w500
                                                )
                                            )
                                        )
                                      ]
                                  ),
                                  const Spacer(),
                                  InkWell(
                                      onTap: (){

                                        showDialog(
                                            context: context,
                                            builder: (BuildContext context){

                                              return Dialog(
                                                child: SizedBox(
                                                  height: screenHeight / 2.5,
                                                  child: StockDetails(
                                                      screenWidth: screenWidth,
                                                    data: successState.items[index],
                                                    screenHeight: screenHeight
                                                  )
                                                )
                                              );

                                            }
                                        );

                                        // final Map<String,dynamic> data = ProductDataModel(
                                        //     id: successState.items[index].id.toString(),
                                        //     name: successState.items[index].name.toString(),
                                        //     imageUrl: successState.items[index].imageUrl.toString(),
                                        //     quantity: successState.items[index].quantity.toString(),
                                        //     price: successState.items[index].price.toString(),
                                        //     stock: (double.parse(successState.items[index].stock.toString()) + int.parse('1')).toInt().toString()
                                        // ).toJson();
                                        //
                                        // _productBloc.add(
                                        //     UpdateProductEvent(
                                        //         successState.items[index].id.toString(), data
                                        //     )
                                        // );
                                        //
                                        // Navigator.pushNamed(context, RoutesName.addProductsActivity);

                                      },
                                      child: Container(
                                          decoration: BoxDecoration(
                                              color: AppColors.outletBgColor,
                                              borderRadius: BorderRadius.circular(28)
                                          ),
                                          width: screenWidth * 0.3,
                                          height: screenHeight * 0.05,
                                          alignment: Alignment.center,
                                          child: Text(
                                              'Stock Details',
                                              style: GoogleFonts.workSans(
                                                  color: AppColors.greyColor,
                                                  fontSize: 11.sp,
                                                  fontWeight: FontWeight.w500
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

        }
      )
    );

  }

}