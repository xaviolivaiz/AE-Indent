import 'package:meta/meta.dart';

@immutable
abstract class LoadEvent{}

class AddLoadDatePickedEvent extends LoadEvent{

  final DateTime dateTime;

  AddLoadDatePickedEvent({required this.dateTime});

}

class AddLoadSelectedFormatEvent extends LoadEvent{

  final String format;

  AddLoadSelectedFormatEvent({required this.format});

}

class AddLoadSelectedCategoryEvent extends LoadEvent{

  final String category;

  AddLoadSelectedCategoryEvent({required this.category});

}

class AddLoadProductEvent extends LoadEvent{

  final Map<String,dynamic> data;

  AddLoadProductEvent({required this.data});

}

class LoadProductsFetchEvent extends LoadEvent{

  final String category;
  final String? outlet;
  final String empId;

  LoadProductsFetchEvent({required this.category, this.outlet, required this.empId});

}

class DeleteLoadProductEvent extends LoadEvent{

  final String id;

  DeleteLoadProductEvent({required this.id});

}

class UpdateSalesLoadProductsValue extends LoadEvent {

  final int itemId;
  final int newQuantity;
  final double totalProductPrice;

  UpdateSalesLoadProductsValue({required this.itemId, required this.newQuantity, required this.totalProductPrice});

}

class SaleProductsInitialFetchEvent extends LoadEvent{

  final String outlet;

  SaleProductsInitialFetchEvent({required this.outlet});

}

class LoadBillingProductsFetchEvent extends LoadEvent{

  final String shift;
  final String outlet;
  final String empId;
  final String date;
  final String ownerId;

  LoadBillingProductsFetchEvent({required this.date,required this.shift,required this.outlet, required this.empId, required this.ownerId});

}

class SearchBillingProductsEvent extends LoadEvent{

  final String shift;
  final String outlet;
  final String empId;
  final String date;
  final String keyword;
  final String ownerId;

  SearchBillingProductsEvent({required this.date,required this.shift, required this.outlet, required this.empId, required this.keyword, required this.ownerId});

}

class StocksBillingFetchEvent extends LoadEvent{

  final String outlet;
  final String empId;
  final String ownerId;

  StocksBillingFetchEvent({required this.outlet, required this.empId, required this.ownerId});

}

class SearchStocksBillingEvent extends LoadEvent{

  final String outlet;
  final String empId;
  final String keyword;
  final String ownerId;

  SearchStocksBillingEvent({required this.outlet, required this.empId, required this.keyword, required this.ownerId});

}

class AddStockEvent extends LoadEvent{

  final Map<String,dynamic> data;

  AddStockEvent({required this.data});

}

class UpdateSalesStocksProductsValue extends LoadEvent {

  final int itemId;
  final int newQuantity;
  final double totalProductPrice;

  UpdateSalesStocksProductsValue({required this.itemId, required this.newQuantity, required this.totalProductPrice});

}