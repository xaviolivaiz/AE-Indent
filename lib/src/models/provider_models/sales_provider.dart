import 'package:ae_indent/src/models/api_models/load_products_data_model.dart';
import 'package:flutter/material.dart';

class SalesProvider with ChangeNotifier{

  LoadProductsDataModel _tempItems = LoadProductsDataModel();
  int _totalValue = 0;

  LoadProductsDataModel get tempItems => _tempItems;
  int get totalValue => _totalValue;

  void setTempItems(LoadProductsDataModel value){

    _tempItems = value;
    notifyListeners();

  }

  void setQuantity(int index, String value){

    tempItems.data![index].quantity = int.parse(value);
    notifyListeners();

  }

  void setInitialTotal(List<Data> data){

    for(int i=0; i<data.length; i++){

      _totalValue += int.parse(data[i].totalProductPrice == null ? '0' :data[i].totalProductPrice.toString());

    }

    notifyListeners();

  }

  void setTotalValue(int value){

    _totalValue = value;
    notifyListeners();

  }

  void flushValues(){

    _totalValue = 0;
    notifyListeners();

  }

}