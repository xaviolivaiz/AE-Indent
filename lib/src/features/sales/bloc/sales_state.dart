import 'package:ae_indent/src/models/api_models/sales_filter_model.dart';
import 'package:ae_indent/src/models/api_models/sales_outlet_detail_model.dart';
import 'package:ae_indent/src/models/api_models/sales_outlet_product_detail_model.dart';
import 'package:ae_indent/src/models/api_models/stocks_sales_model.dart';
import 'package:meta/meta.dart';

@immutable
abstract class SalesState{}

abstract class SalesActionState extends SalesState{}

class SalesInitialState extends SalesState{}

class DateSelectedState extends SalesState{}

class AddSalesLoadingState extends SalesState{}

class AddSalesSuccessState extends SalesState{}

class AddSalesErrorState extends SalesState{}

class SalesSuccessNavigationState extends SalesActionState{}

class SalesFailureToastState extends SalesActionState{

  final String message;

  SalesFailureToastState({required this.message});

}

class SalesFilteredProductFetchState extends SalesState{}

class SalesFilteredProductLoadingState extends SalesState{}

class SalesFilteredProductSuccessState extends SalesState{

  final SalesFilterModel items;

  SalesFilteredProductSuccessState({required this.items});

}

class SalesFilteredProductErrorState extends SalesState{

  final String message;

  SalesFilteredProductErrorState({required this.message});

}

class SalesOutletDetailLoadingState extends SalesState{}

class SalesOutletDetailSuccessState extends SalesState{

  final SalesOutletDetailModel items;

  SalesOutletDetailSuccessState({required this.items});

}

class SalesOutletDetailErrorState extends SalesState{

  final String message;

  SalesOutletDetailErrorState({required this.message});

}

class SalesOutletProductDetailLoadingState extends SalesState{}

class SalesOutletProductDetailSuccessState extends SalesState{

  final SalesOutletProductDetailModel items;

  SalesOutletProductDetailSuccessState({required this.items});

}

class SalesOutletProductDetailErrorState extends SalesState{

  final String message;

  SalesOutletProductDetailErrorState({required this.message});

}

class SalesProductLoadingState extends SalesState{}

class SalesProductSuccessState extends SalesState{

  final SalesFilterModel items;

  SalesProductSuccessState({required this.items});

}

class SalesProductErrorState extends SalesState{

  final String message;

  SalesProductErrorState({required this.message});

}

class StocksSalesFilteredProductFetchState extends SalesState{}

class StocksSalesFilteredProductLoadingState extends SalesState{}

class StocksSalesFilteredProductSuccessState extends SalesState{

  final StocksSalesModel items;

  StocksSalesFilteredProductSuccessState({required this.items});

}

class StocksSalesFilteredProductErrorState extends SalesState{

  final String message;

  StocksSalesFilteredProductErrorState({required this.message});

}

class StocksSalesOutletDetailLoadingState extends SalesState{}

class StocksSalesOutletDetailSuccessState extends SalesState{

  final StocksSalesModel items;

  StocksSalesOutletDetailSuccessState({required this.items});

}

class StocksSalesOutletDetailErrorState extends SalesState{

  final String message;

  StocksSalesOutletDetailErrorState({required this.message});

}

class StocksSalesOutletProductDetailLoadingState extends SalesState{}

class StocksSalesOutletProductDetailSuccessState extends SalesState{

  final SalesOutletProductDetailModel items;

  StocksSalesOutletProductDetailSuccessState({required this.items});

}

class StocksSalesOutletProductDetailErrorState extends SalesState{

  final String message;

  StocksSalesOutletProductDetailErrorState({required this.message});

}

class StocksSalesProductLoadingState extends SalesState{}

class StocksSalesProductSuccessState extends SalesState{

  final StocksSalesModel items;

  StocksSalesProductSuccessState({required this.items});

}

class StocksSalesProductErrorState extends SalesState{

  final String message;

  StocksSalesProductErrorState({required this.message});

}