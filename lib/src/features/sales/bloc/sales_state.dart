import 'package:ae_indent/src/models/api_models/sales_filter_model.dart';
import 'package:ae_indent/src/models/api_models/sales_outlet_detail_model.dart';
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

class SalesOutletDetailFetchState extends SalesState{}

class SalesOutletDetailLoadingState extends SalesState{}

class SalesOutletDetailSuccessState extends SalesState{

  final SalesOutletDetailModel items;

  SalesOutletDetailSuccessState({required this.items});

}

class SalesOutletDetailErrorState extends SalesState{

  final String message;

  SalesOutletDetailErrorState({required this.message});

}