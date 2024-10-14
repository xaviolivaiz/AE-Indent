import 'package:ae_indent/src/models/api_models/sales_filter_model.dart';
import 'package:flutter/material.dart';

class OutstandingBalanceProvider with ChangeNotifier{

  int _totalValue = 0;

  int get totalValue => _totalValue;

  void setInitialTotal(List<Data> data){

    for(int i=0; i<data.length; i++){

      _totalValue += int.parse(data[i].balance.toString());

    }

    notifyListeners();

  }

  void flushValues(){

    _totalValue = 0;
    notifyListeners();

  }

}