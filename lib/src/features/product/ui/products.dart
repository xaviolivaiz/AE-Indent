import 'package:ae_indent/src/res/colors/app_colors.dart';
import 'package:ae_indent/src/res/components/appbar_widgets.dart';
import 'package:ae_indent/src/utils/routes/routes_name.dart';
import 'package:ae_indent/src/utils/utils.dart';
import 'package:flutter/material.dart';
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
  final List<Map<String,String>> _data = <Map<String, String>>[
    <String, String>{
      'image' : 'milk-1.png',
      'price' : '210',
      'quantity' : '100g',
      'name' : 'Milk'
    },
    <String, String>{
      'image' : 'milk-2.png',
      'price' : '170',
      'quantity' : '1L',
      'name' : 'Yogu'
    }
  ];

  @override
  void dispose() {

    super.dispose();
    _search.dispose();
    _searchFocus.dispose();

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

    return Scaffold(
      appBar: AppBar(
        leading: _appbarWidgets.leadingBackButton(
            onPressed: ()=> Navigator.pushNamed(context, RoutesName.homeActivity)
        ),
        title: _appbarWidgets.appbarTitle(
            title: 'Add Product'
        ),
        centerTitle: true,
        forceMaterialTransparency: true
      ),
      body: Padding(
        padding: EdgeInsets.symmetric(
          horizontal: screenWidth * 0.05,
          vertical: screenHeight * 0.033
        ),
        child: Column(
          children: <Widget>[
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
                        ),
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
            GridView.builder(
              padding: EdgeInsets.symmetric(
                  vertical: screenHeight * 0.016
              ),
              shrinkWrap: true,
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    childAspectRatio: 0.8
                ),
                itemCount: _data.length,
                itemBuilder: (BuildContext context, int index){

                  return Container(
                      margin: EdgeInsets.fromLTRB(0, screenHeight * 0.013, screenWidth * 0.03, screenHeight * 0.013
                      ),
                      height: screenHeight * 0.16,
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
                                height: screenHeight * 0.13,
                                margin: EdgeInsets.symmetric(
                                    horizontal: screenWidth * 0.015,
                                    vertical: screenHeight * 0.01
                                ),
                              padding: EdgeInsets.symmetric(
                                vertical: screenHeight * 0.011,
                                horizontal: screenWidth * 0.01
                              ),
                              decoration: BoxDecoration(
                                color: AppColors.productBgColor,
                                borderRadius: BorderRadius.circular(8)
                              ),
                              child: Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: <Widget>[
                                  const SizedBox(),
                                  Image.asset(
                                      'assets/images/${_data[index]['image']}'
                                  ),
                                  SvgPicture.asset(
                                    'assets/images/ic_delete.svg',
                                    width: screenWidth * 0.05
                                  )
                                ]
                              )
                            ),
                            ListTile(
                              title: Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: <Text>[
                                  Text(
                                      '₹${_data[index]['price']}',
                                      style: GoogleFonts.inter(
                                          fontSize: 16.sp,
                                          fontWeight: FontWeight.w700,
                                          color: AppColors.primaryColor
                                      )
                                  ),
                                  Text(
                                      _data[index]['quantity'].toString(),
                                      style: GoogleFonts.inter(
                                          fontSize: 12.sp,
                                          fontWeight: FontWeight.w400,
                                          color: AppColors.blackColor.withOpacity(0.5)
                                      )
                                  )
                                ]
                              ),
                              subtitle: Text(
                                  _data[index]['name'].toString(),
                                  style: GoogleFonts.inter(
                                      fontSize: 12.sp,
                                      fontWeight: FontWeight.w400,
                                      color: AppColors.blackColor
                                  )
                              )
                            )
                          ]
                      )
                  );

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
    );

  }

}