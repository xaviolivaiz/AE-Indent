import 'package:ae_indent/src/features/inventory/ui/inventory_layout.dart';
import 'package:ae_indent/src/features/outlet/bloc/outlet_bloc.dart';
import 'package:ae_indent/src/features/outlet/bloc/outlet_event.dart';
import 'package:ae_indent/src/features/product/bloc/product_bloc.dart';
import 'package:ae_indent/src/features/product/bloc/product_event.dart';
import 'package:ae_indent/src/features/product/bloc/product_state.dart';
import 'package:ae_indent/src/models/outlet_data_model.dart';
import 'package:ae_indent/src/models/outlet_product_data_model.dart';
import 'package:ae_indent/src/res/colors/app_colors.dart';
import 'package:ae_indent/src/utils/routes/routes_name.dart';
import 'package:ae_indent/src/utils/utils.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:uuid/uuid.dart';

class DiaryProducts extends StatefulWidget {

  final OutletDataModel data;

  const DiaryProducts({super.key, required this.data});

  @override
  State<DiaryProducts> createState() => _DiaryProductsState();
}

class _DiaryProductsState extends State<DiaryProducts> {

  final ProductBloc _productBloc = ProductBloc();
  final TextEditingController _searchController = TextEditingController();
  final FocusNode _searchFocus = FocusNode();
  final OutletBloc _outletBloc = OutletBloc();
  final Uuid _uuid = const Uuid();

  void _filterProducts() {

    if (_searchController.text.isNotEmpty) {

      _productBloc.add(SearchProductEvent(
          text: _searchController.text.toString()
      ));

    }

  }

  @override
  void initState() {

    super.initState();
    _productBloc.add(ProductInitialFetchEvent());

    _searchController.addListener(() {

      _filterProducts();

    });

  }

  @override
  void dispose() {

    super.dispose();
    _searchController.dispose();
    _searchFocus.dispose();

  }

  @override
  Widget build(BuildContext context) {

    final double screenHeight = Utils.getActivityScreenHeight(context);
    final double screenWidth = Utils.getActivityScreenWidth(context);
    ScreenUtil.init(context);

    return InventoryLayout(
      isSlideShow: false,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            SizedBox(
                height: screenHeight * 0.033
            ),
            Container(
                width: screenWidth,
                height: screenHeight * 0.11,
                alignment: Alignment.center,
                padding: EdgeInsets.symmetric(
                    horizontal: screenWidth * 0.05
                ),
                color: AppColors.outletBgColor,
                child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: <Widget>[
                      InkWell(
                          onTap: ()=> Navigator.pushNamed(context, RoutesName.outletDetailActivity, arguments: widget.data),
                          child: const Icon(
                              Icons.food_bank_outlined,
                              color: AppColors.whiteColor
                          )
                      ),
                      SizedBox(
                          width: screenWidth / 1.55,
                          height: screenHeight * 0.055,
                          child: TextFormField(
                              controller: _searchController,
                              keyboardType: TextInputType.text,
                              textAlignVertical: TextAlignVertical.center,
                              focusNode: _searchFocus,
                              decoration: InputDecoration(
                                  prefixIcon: Image.asset(
                                      'assets/images/search.png'
                                  ),
                                  filled: true,
                                  hintText: 'Search...',
                                  hintStyle: const TextStyle(
                                      color: AppColors.outletBgColor
                                  ),
                                  fillColor: AppColors.whiteColor,
                                  border: const OutlineInputBorder(
                                      borderSide: BorderSide(
                                          color: AppColors.whiteColor
                                      )
                                  ),
                                  enabledBorder: const OutlineInputBorder(
                                      borderSide: BorderSide(
                                          color: AppColors.whiteColor
                                      )
                                  )
                              )
                          )
                      )
                    ]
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
                          padding: EdgeInsets.zero,
                          shrinkWrap: true,
                          physics: const NeverScrollableScrollPhysics(),
                          itemCount: successState.items.length,
                          itemBuilder: (BuildContext context, int index){

                            return Container(
                                height: screenHeight * 0.15,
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

                                            final Map<String,dynamic> data = OutletProductsDataModel(
                                              shopName: widget.data.name,
                                              productName: successState.items[index].name.toString(),
                                              productQuantity: successState.items[index].quantity.toString(),
                                              productPrice: successState.items[index].price.toString(),
                                            ).toJson();

                                            _outletBloc.add(
                                                AddOutletProductEvent(
                                                    data: data,
                                                    shopName: '${widget.data.name} ${ _uuid.v4()}'
                                                )
                                            );

                                          },
                                          child: Container(
                                            width: screenWidth * 0.13,
                                              color: AppColors.yellowBtnColor,
                                              padding: const EdgeInsets.all(7),
                                              child: Text(
                                                  'Add',
                                                  textAlign: TextAlign.center,
                                                  style: TextStyle(
                                                      color: AppColors.whiteColor,
                                                      fontSize: 12.sp
                                                  )
                                              )
                                          )
                                      ),
                                      // CustomizableCounter(
                                      //   showButtonText: false,
                                      //   borderColor: AppColors.whiteColor,
                                      //   borderRadius: 100,
                                      //   backgroundColor: AppColors.whiteColor,
                                      //   textColor: AppColors.blackColor,
                                      //   textSize: 15.sp,
                                      //   maxCount: 10,
                                      //   incrementIcon: Container(
                                      //       padding: const EdgeInsets.all(6),
                                      //       decoration: BoxDecoration(
                                      //           color: AppColors.greyColor,
                                      //           borderRadius: BorderRadius.circular(15)
                                      //       ),
                                      //       child: const Icon(
                                      //           Icons.add,
                                      //           color: AppColors.blackColor,
                                      //           size: 8
                                      //       )
                                      //   ),
                                      //   decrementIcon: Container(
                                      //       decoration: BoxDecoration(
                                      //           color: AppColors.greyColor,
                                      //           borderRadius: BorderRadius.circular(15)
                                      //       ),
                                      //       padding: const EdgeInsets.all(6),
                                      //       child: const Icon(
                                      //           Icons.remove,
                                      //           color: AppColors.blackColor,
                                      //           size: 8
                                      //       )
                                      //   ),
                                      //   onIncrement: (double count) {
                                      //
                                      //
                                      //
                                      //   },
                                      //   onDecrement: (double count) {
                                      //
                                      //   },
                                      // )
                                    ]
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
          ],
        )
    );

  }

}