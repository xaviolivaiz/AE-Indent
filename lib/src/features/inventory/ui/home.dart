import 'package:ae_indent/src/res/colors/app_colors.dart';
import 'package:ae_indent/src/res/custom_fonts.dart';
import 'package:ae_indent/src/utils/routes/routes_name.dart';
import 'package:ae_indent/src/utils/utils.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {

  int _selectedIndex = -1;
  final List<Map<String,String>> _widgetData = <Map<String, String>>[
    <String, String>{
      'image' : 'cash_in_hand.png',
      'name' : 'Cash in hand',
      'navigation' : RoutesName.cashInHandActivity
    },
    <String, String>{
      'image' : 'add_outlet.png',
      'name' : 'Add Outlet',
      'navigation' : RoutesName.outletActivity
    },
    <String, String>{
      'image' : 'sales.png',
      'name' : 'Sales',
      'navigation' : RoutesName.saleDateActivity
    },
    <String, String>{
      'image' : 'add_product.png',
      'name' : 'Add Products',
      'navigation' : RoutesName.productsActivity
    },
    <String, String>{
      'image' : 'outstanding_balance.png',
      'name' : 'OutStanding balance',
      'navigation' : RoutesName.outstandingBalanceActivity
    },
    <String, String>{
      'image' : 'update_product.png',
      'name' : 'Load',
      'navigation' : RoutesName.loadDateActivity
    },
    <String, String>{
      'image' : 'remaining_product.png',
      'name' : 'Remaining Products',
      'navigation' : RoutesName.remainingProductDateActivity
    }
  ];

  @override
  Widget build(BuildContext context) {

    final double screenHeight = Utils.getActivityScreenHeight(context);
    final double screenWidth = Utils.getActivityScreenWidth(context);

    return PopScope(
      onPopInvoked: (bool val)=> SystemChannels.platform.invokeMethod('SystemNavigator.pop'),
      child: Scaffold(
        backgroundColor: AppColors.whiteColor,
        appBar: AppBar(
          toolbarHeight: screenHeight * 0.11,
          backgroundColor: AppColors.primaryColor,
          automaticallyImplyLeading: false,
          centerTitle: false,
          title: Text(
              'Hi, Rohit 👋',
              style: TextStyle(
                  fontSize: 16.sp,
                  fontFamily: CustomFonts.airbnbCerealWBk,
                  fontWeight: FontWeight.w400,
                  color: AppColors.whiteColor
              )
          ),
          actions: <Widget>[
            const CircleAvatar(
              backgroundImage: AssetImage(
                'assets/images/user_profile.png'
              )
            ),
            SizedBox(
              width: screenWidth * 0.03
            )
          ],
          shape: const RoundedRectangleBorder(
            borderRadius: BorderRadius.vertical(
              bottom: Radius.circular(22)
            )
          )
        ),
        body: GridView.builder(
          padding: EdgeInsets.symmetric(
            vertical: screenHeight * 0.03,
            horizontal: screenWidth * 0.03
          ),
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              childAspectRatio: 1.03
          ),
          itemCount: _widgetData.length,
            itemBuilder: (BuildContext context, int index){

              return GestureDetector(
                onTap: (){

                  setState(() {

                    _selectedIndex = index;

                  });

                  Navigator.pushNamed(context, _widgetData[index]['navigation'].toString());

                },
                child: Container(
                  margin: EdgeInsets.symmetric(
                    horizontal: screenWidth * 0.018,
                    vertical: screenHeight * 0.013
                  ),
                  height: screenHeight * 0.16,
                  decoration: _selectedIndex == index ?
                  BoxDecoration(
                    color: AppColors.primaryColor,
                    borderRadius: BorderRadius.circular(8)
                  ) :
                  BoxDecoration(
                    color: AppColors.whiteColor,
                    boxShadow: <BoxShadow>[
                      BoxShadow(
                        color: AppColors.blackColor.withOpacity(0.2),
                        offset: const Offset(0, 1),
                        blurRadius: 5
                      )
                    ],
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(
                      color: AppColors.blackColor.withOpacity(0.1)
                    )
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: <Widget>[
                      Image.asset(
                        'assets/images/${_widgetData[index]['image']}',
                        height: screenHeight * 0.088
                      ),
                      Text(
                          _widgetData[index]['name'].toString(),
                          style: _selectedIndex == index ?
                          GoogleFonts.inter(
                              fontSize: 13.sp,
                              fontWeight: FontWeight.w800,
                              color: AppColors.whiteColor
                          ) :
                          GoogleFonts.inter(
                              fontSize: 13.sp,
                              fontWeight: FontWeight.w400,
                              color: AppColors.blackColor
                          )
                      )
                    ]
                  )
                )
              );

            }
        )
      )
    );

  }

}