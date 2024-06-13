import 'package:meta/meta.dart';

@immutable
abstract class OutletEvent{}

class OutletInitialFetchEvent extends OutletEvent{}

class SearchOutletEvent extends OutletEvent{

  final String text;

  SearchOutletEvent({required this.text});

}

class AddOutletEvent extends OutletEvent{

  final String docId;
  final Map<String,dynamic> data;

  AddOutletEvent({required this.data, required this.docId});

}

class OutletProductsInitialFetchEvent extends OutletEvent{

  final String outletId;

  OutletProductsInitialFetchEvent({required this.outletId});

}

class OutletStorePickedEvent extends OutletEvent{

  final String storeName;

  OutletStorePickedEvent({required this.storeName});

}

class AddOutletProductEvent extends OutletEvent{

  final String shopName;
  final Map<String,dynamic> data;

  AddOutletProductEvent({required this.data, required this.shopName});

}