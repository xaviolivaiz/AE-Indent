import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class AppbarWidgets{

  Widget leadingBackButton({required Function onPressed}){

    return Padding(
        padding: const EdgeInsets.all(8),
        child: InkWell(
            onTap: () => onPressed(),
            child: SvgPicture.asset(
                'assets/images/ic_back.svg'
            )
        )
    );

  }


}