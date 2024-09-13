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

class CategoryInitialFetchEvent extends ProductEvent{}

class AddLoadProductEvent extends ProductEvent{

  final Map<String,dynamic> data;

  AddLoadProductEvent({required this.data});

}