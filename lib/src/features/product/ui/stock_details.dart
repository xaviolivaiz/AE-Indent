import 'package:ae_indent/src/features/product/bloc/product_bloc.dart';
import 'package:ae_indent/src/features/product/bloc/product_event.dart';
import 'package:ae_indent/src/models/product_data_model.dart';
import 'package:ae_indent/src/res/colors/app_colors.dart';
import 'package:ae_indent/src/res/components/form_validation.dart';
import 'package:ae_indent/src/utils/routes/routes_name.dart';
import 'package:ae_indent/src/utils/utils.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';

class StockDetails extends StatefulWidget {

  final double screenWidth;
  final double screenHeight;
  final ProductDataModel data;

  const StockDetails({super.key, required this.screenWidth, required this.data, required this.screenHeight});

  @override
  State<StockDetails> createState() => _StockDetailsState();
}

class _StockDetailsState extends State<StockDetails> {

  final TextEditingController _productCount = TextEditingController();
  final TextEditingController _updatePrice = TextEditingController();
  final ProductBloc _productBloc = ProductBloc();

  @override
  Widget build(BuildContext context) {

    ScreenUtil.init(context);

    return Container(
      color: AppColors.outletBgColor,
      padding: EdgeInsets.symmetric(
        horizontal: widget.screenWidth * 0.05
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: <Widget>[
          Text(
            'Stock Details',
            style: GoogleFonts.workSans(
              fontWeight: FontWeight.w500,
              fontSize: 16.sp,
              color: AppColors.stockTextColor
            )
          ),
          const Divider(
            height: 0,
            color: AppColors.stockTextColor
          ),
          Text(
              'Total Stock : 23',
              style: GoogleFonts.workSans(
                  fontWeight: FontWeight.w500,
                  fontSize: 14.sp,
                  color: AppColors.stockTextColor
              )
          ),
          Text(
              'Remaining Stock : ${widget.data.stock}',
              style: GoogleFonts.workSans(
                  fontWeight: FontWeight.w500,
                  fontSize: 14.sp,
                  color: AppColors.stockTextColor
              )
          ),
          Text(
              'Current price : ${widget.data.price}',
              style: GoogleFonts.workSans(
                  fontWeight: FontWeight.w500,
                  fontSize: 14.sp,
                  color: AppColors.stockTextColor
              )
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: <Widget>[
              Row(
                children: <Widget>[
                  Text(
                      'Add Product',
                      style: GoogleFonts.workSans(
                          fontWeight: FontWeight.w500,
                          fontSize: 14.sp,
                          color: AppColors.stockTextColor
                      )
                  ),
                  SizedBox(
                    width: widget.screenWidth * 0.033
                  ),
                  SizedBox(
                    width: widget.screenWidth * 0.13,
                    height: widget.screenHeight * 0.045,
                    child: TextFormField(
                      decoration: const InputDecoration(
                        fillColor: AppColors.whiteColor,
                        filled: true
                      ),
                      controller: _productCount,
                      keyboardType: TextInputType.number,
                      textInputAction: TextInputAction.done,
                      inputFormatters: <TextInputFormatter>[
                        FormValidation.allowedIntegers,
                        FormValidation.ignoreDots
                      ]
                    )
                  )
                ]
              ),
              Row(
                  children: <Widget>[
                    Text(
                        'Price',
                        style: GoogleFonts.workSans(
                            fontWeight: FontWeight.w500,
                            fontSize: 14.sp,
                            color: AppColors.stockTextColor
                        )
                    ),
                    SizedBox(
                        width: widget.screenWidth * 0.033
                    ),
                    SizedBox(
                        width: widget.screenWidth * 0.13,
                        height: widget.screenHeight * 0.045,
                        child: TextFormField(
                          decoration: const InputDecoration(
                              fillColor: AppColors.whiteColor,
                              filled: true
                          ),
                          controller: _updatePrice,
                            keyboardType: TextInputType.number,
                            textInputAction: TextInputAction.done,
                            inputFormatters: <TextInputFormatter>[
                              FormValidation.allowedIntegers,
                              FormValidation.ignoreDots
                            ]
                        )
                    )
                  ]
              )
            ]
          ),
          Row(
              children: <Widget>[
                InkWell(
                  onTap: (){

                    if(_productCount.text.isEmpty){

                      Utils.toastMessage(
                          message: 'Enter the product count',
                          bgColor: AppColors.errorBgColor
                      );

                    }else{

                      final Map<String,dynamic> productData = ProductDataModel(
                          id: widget.data.id.toString(),
                          name: widget.data.name.toString(),
                          imageUrl: widget.data.imageUrl.toString(),
                          quantity: widget.data.quantity.toString(),
                          price: widget.data.price.toString(),
                          stock: (double.parse(widget.data.stock.toString()) + int.parse(_productCount.text)).toInt().toString()
                      ).toJson();

                      _productBloc.add(
                          UpdateProductEvent(
                              widget.data.id.toString(), productData
                          )
                      );

                      Navigator.pushNamed(context, RoutesName.stocksActivity);

                    }

                  },
                  child: Container(
                    decoration: BoxDecoration(
                      color: AppColors.stockTextColor,
                      borderRadius: BorderRadius.circular(18)
                    ),
                    width: widget.screenWidth * 0.17,
                    height: widget.screenHeight * 0.04,
                    alignment: Alignment.center,
                    child: Text(
                        'Add',
                        style: GoogleFonts.workSans(
                            fontWeight: FontWeight.w500,
                            fontSize: 12.sp,
                            color: AppColors.blackColor
                        )
                    )
                  )
                ),
                SizedBox(
                    width: widget.screenWidth * 0.033
                ),
                InkWell(
                  onTap: (){

                    if(_updatePrice.text.isEmpty){

                      Utils.toastMessage(
                          message: 'Enter the price to reset',
                          bgColor: AppColors.errorBgColor
                      );

                    }else{

                      final Map<String,dynamic> productData = ProductDataModel(
                          id: widget.data.id.toString(),
                          name: widget.data.name.toString(),
                          imageUrl: widget.data.imageUrl.toString(),
                          quantity: widget.data.quantity.toString(),
                          price: _updatePrice.text,
                          stock: widget.data.stock.toString()
                      ).toJson();

                      _productBloc.add(
                          UpdateProductEvent(
                              widget.data.id.toString(), productData
                          )
                      );

                      Navigator.pushNamed(context, RoutesName.stocksActivity);

                    }

                  },
                  child: Text(
                      'Reset',
                      style: GoogleFonts.workSans(
                          fontWeight: FontWeight.w500,
                          fontSize: 14.sp,
                          color: AppColors.textButtonColor
                      )
                  )
                )
              ]
          )
        ]
      )
    );

  }

}