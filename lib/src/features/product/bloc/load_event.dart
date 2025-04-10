import 'package:ae_indent/src/models/api_models/products_data_model.dart';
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

class AddLoadSelectedProductEvent extends LoadEvent{

  final int index;
  final Data products;

  AddLoadSelectedProductEvent({required this.index, required this.products});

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
  final int totalProductPrice;

  UpdateSalesLoadProductsValue({required this.itemId, required this.newQuantity, required this.totalProductPrice});

}

class SaleProductsInitialFetchEvent extends LoadEvent{

  final String outlet;

  SaleProductsInitialFetchEvent({required this.outlet});

}

class LoadBillingProductsFetchEvent extends LoadEvent{

  final String shift;
  final String? outlet;
  final String empId;
  final String date;

  LoadBillingProductsFetchEvent({required this.date,required this.shift, this.outlet, required this.empId});

}

class SearchBillingProductsEvent extends LoadEvent{

  final String shift;
  final String? outlet;
  final String empId;
  final String date;
  final String keyword;

  SearchBillingProductsEvent({required this.date,required this.shift, this.outlet, required this.empId, required this.keyword});

}