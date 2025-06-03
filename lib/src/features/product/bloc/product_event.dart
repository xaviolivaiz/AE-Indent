import 'package:meta/meta.dart';

@immutable
abstract class ProductEvent{}

class ProductsInitialFetchEvent extends ProductEvent{}

class AddProductEvent extends ProductEvent{

  final Map<String,dynamic> data;

  AddProductEvent({required this.data});

}

class DeleteProductEvent extends ProductEvent{

  final String id;

  DeleteProductEvent({required this.id});

}

class SearchProductsEvent extends ProductEvent{

  final String keyword;

  SearchProductsEvent({required this.keyword});

}

class PickImageEvent extends ProductEvent{

  final String image;

  PickImageEvent({required this.image});

}

class SwitchedEvent extends ProductEvent{

  final String value;

  SwitchedEvent({required this.value});

}

class ChangeQuantityEvent extends ProductEvent{

  final String value;
  final int index;

  ChangeQuantityEvent({required this.value, required this.index});

}

class UpdateCounterLoadProductsValue extends ProductEvent {

  final int itemId;
  final int newQuantity;

  UpdateCounterLoadProductsValue({required this.itemId, required this.newQuantity});

}

class UpdateProductEvent extends ProductEvent{

  final Map<String,dynamic> data;

  UpdateProductEvent({required this.data});

}

class EmployeeStocksInitialFetchEvent extends ProductEvent{

  final String assignedEmail;

  EmployeeStocksInitialFetchEvent({required this.assignedEmail});

}

class SearchEmployeeStocksEvent extends ProductEvent{

  final String keyword;
  final String assignedEmail;

  SearchEmployeeStocksEvent({required this.keyword, required this.assignedEmail});

}

class UpdateLoadProductsValue extends ProductEvent {

  final int itemId;
  final int newQuantity;

  UpdateLoadProductsValue({required this.itemId, required this.newQuantity});

}