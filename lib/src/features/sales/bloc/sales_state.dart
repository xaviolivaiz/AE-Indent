import 'package:ae_indent/src/models/api_models/sales_filter_model.dart';
import 'package:ae_indent/src/models/api_models/sales_outlet_detail_model.dart';
import 'package:ae_indent/src/models/api_models/sales_outlet_product_detail_model.dart';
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