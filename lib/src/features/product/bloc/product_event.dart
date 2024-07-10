import 'package:meta/meta.dart';

@immutable
abstract class ProductEvent{}

class ProductInitialFetchEvent extends ProductEvent{}

class AddProductEvent extends ProductEvent{

  final String docId;
  final Map<String,dynamic> data;

  AddProductEvent(this.docId, this.data);

}

class UpdateProductEvent extends ProductEvent{

  final String docId;
  final Map<String,dynamic> data;

  UpdateProductEvent(this.docId, this.data);

}

class DeleteProductEvent extends ProductEvent{

  final String docId;

  DeleteProductEvent(this.docId);

}

class SearchedOutletProductEvent extends ProductEvent{

  final String storeName;

  SearchedOutletProductEvent({required this.storeName});

}

class SearchProductEvent extends ProductEvent{

  final String text;

  SearchProductEvent({required this.text});

}