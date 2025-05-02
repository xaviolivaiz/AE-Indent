import 'dart:io';

import 'package:ae_indent/src/models/api_models/sales_filter_model.dart';
import 'package:ae_indent/src/res/colors/app_colors.dart';
import 'package:another_flushbar/flushbar.dart';
import 'package:another_flushbar/flushbar_route.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:http/http.dart' as http;
import 'package:intl/intl.dart';
import 'package:path/path.dart';
import 'package:path_provider/path_provider.dart';

class Utils{

  static void fieldFocusChange({required BuildContext context, required FocusNode currentFocus, required FocusNode nextFocus}){

    currentFocus.unfocus();
    FocusScope.of(context).requestFocus(nextFocus);

  }

  static void toastMessage({required String message, required Color bgColor}){

    Fluttertoast.showToast(
        msg: message,
        backgroundColor: bgColor,
        textColor: AppColors.whiteColor
    );

  }

  static void flushBarMessage({required String title, required String message, required BuildContext context, required Color bgColor}){

    showFlushbar(
        context: context,
        flushbar: Flushbar<dynamic>(
            forwardAnimationCurve: Curves.decelerate,
            margin: const EdgeInsets.symmetric(
                vertical: 10,
                horizontal: 10
            ),
            padding: const EdgeInsets.all(15),
            borderRadius: BorderRadius.circular(20),
            reverseAnimationCurve: Curves.easeOut,
            flushbarPosition: FlushbarPosition.TOP,
            positionOffset: 20,
            title: title,
            backgroundColor: bgColor,
            duration: const Duration(
                seconds: 3
            ),
            message: message,
            icon: const Icon(
                Icons.error,
                size: 28,
                color: AppColors.whiteColor
            )
        )..show(context)
    );

  }

  static Future<File> fileFromImageUrl(String url) async {

    final http.Response response = await http.get(Uri.parse(url));

    final Directory documentDirectory = await getApplicationDocumentsDirectory();

    final File file = File(join(documentDirectory.path, url.split('/').last));

    file.writeAsBytesSync(response.bodyBytes);

    return file;

  }

  static int getIndexOfFilteredData(String outletNameToFind, List<Data> data) {

    for (int k = 0; k < data.length; k++) {

      if (data[k].outletName.toString().contains(outletNameToFind)) {

        return k;

      }

    }

    return -1;

  }

  static String formatAmount(double amount) {

    return NumberFormat.currency(
      locale: 'en_IN',
      symbol: '₹',
      decimalDigits: 2
    ).format(amount);

  }

}