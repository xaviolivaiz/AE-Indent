import 'package:ae_indent/src/features/inventory/ui/inventory_layout.dart';
import 'package:ae_indent/src/features/outlet/bloc/outlet_bloc.dart';
import 'package:ae_indent/src/features/outlet/bloc/outlet_event.dart';
import 'package:ae_indent/src/models/outlet_data_model.dart';
import 'package:ae_indent/src/res/colors/app_colors.dart';
import 'package:ae_indent/src/utils/utils.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class OutletDetail extends StatefulWidget {

  final OutletDataModel data;

  const OutletDetail({super.key, required this.data});

  @override
  State<OutletDetail> createState() => _OutletDetailState();
}

class _OutletDetailState extends State<OutletDetail> {

  final OutletBloc _outletBloc = OutletBloc();

  @override
  void initState() {

    super.initState();
    _outletBloc.add(OutletProductsInitialFetchEvent(
        outletId: widget.data.id.toString()
    ));

  }

  @override
  Widget build(BuildContext context) {

    final double screenHeight = Utils.getActivityScreenHeight(context);
    final double screenWidth = Utils.getActivityScreenWidth(context);
    ScreenUtil.init(context);

    return InventoryLayout(
      child: Column(
        children: <Widget>[
          Padding(
            padding: EdgeInsets.symmetric(
              vertical: screenHeight * 0.045,
              horizontal: screenWidth * 0.03
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: <Widget>[
                Text(
                  widget.data.name.toString().toUpperCase(),
                  style: TextStyle(
                    color: AppColors.outletBgColor,
                    fontSize: 16.sp
                  )
                ),
                Text(
                  widget.data.location.toString().toUpperCase(),
                    style: TextStyle(
                        color: AppColors.outletBgColor,
                        fontSize: 16.sp
                    )
                )
              ]
            )
          )
        ]
      )
    );

  }

}