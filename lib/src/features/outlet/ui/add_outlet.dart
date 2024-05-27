import 'package:ae_indent/src/features/inventory/ui/inventory_layout.dart';
import 'package:ae_indent/src/utils/utils.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class AddOutlet extends StatefulWidget {
  const AddOutlet({super.key});

  @override
  State<AddOutlet> createState() => _AddOutletState();
}

class _AddOutletState extends State<AddOutlet> {

  @override
  Widget build(BuildContext context) {

    Utils.getActivityScreenHeight(context);
    ScreenUtil.init(context);

    return InventoryLayout(
        child: SingleChildScrollView(
          child: Column(
              children: <Widget>[
                Text(
                    'Add outlet',
                    style: TextStyle(
                        fontSize: 16.sp
                    )
                )
              ]
          ),
        )
    );

  }

}